const test = require('node:test');
const assert = require('node:assert/strict');
const crypto = require('node:crypto');
const { openStore } = require('../cache');
const { traktBroker, encrypt, decrypt, parseKey, REFRESH_BEFORE_MS } = require('../trakt');

const KEY = crypto.randomBytes(32);
const NOW = 1_800_000_000_000;
const DAY = 24 * 60 * 60 * 1000;

/** A fake api.trakt.tv: records calls, answers from [routes]. */
function fakeTrakt(routes) {
  const calls = [];
  const fetchImpl = async (url, init) => {
    const path = new URL(url).pathname;
    const body = init.body ? JSON.parse(init.body) : undefined;
    calls.push({ path, body, headers: init.headers });
    const [status, json] = await (routes[path] ?? (() => [404, null]))(body, init);
    return { status, text: async () => (json == null ? '' : JSON.stringify(json)) };
  };
  return { calls, fetchImpl };
}

const tokenReply = (n, expiresIn = 7 * 24 * 3600) => [200, {
  access_token: `access-${n}`, refresh_token: `refresh-${n}`,
  expires_in: expiresIn, created_at: NOW / 1000,
}];
const settings = () => [200, { user: { username: 'jane' } }];

function broker(routes, extra = {}) {
  const store = openStore(':memory:');
  const t = fakeTrakt(routes);
  let clock = NOW;
  const b = traktBroker({
    store, clientId: 'cid', key: KEY, fetchImpl: t.fetchImpl, now: () => clock, ...extra,
  });
  return { b, store, calls: t.calls, setClock: (ms) => { clock = ms; } };
}

test('tokens are encrypted at rest and round-trip', () => {
  const packed = encrypt(KEY, 'secret-token');
  assert.ok(!packed.includes('secret-token'));
  assert.equal(decrypt(KEY, packed), 'secret-token');
  assert.notEqual(encrypt(KEY, 'secret-token'), packed, 'fresh IV each time');
  assert.throws(() => decrypt(crypto.randomBytes(32), packed), 'wrong key fails');
  assert.equal(parseKey(KEY.toString('base64')).length, 32);
  assert.equal(parseKey(KEY.toString('hex')).length, 32);
  assert.throws(() => parseKey('short'));
});

test('connect exchanges the PKCE code and stores encrypted tokens', async () => {
  const { b, store, calls } = broker({
    '/oauth/token': () => tokenReply(1),
    '/users/settings': settings,
  });
  const r = await b.connect('u1', { code: 'c', codeVerifier: 'v', redirectUri: 'nextcue://trakt' });
  assert.deepEqual(r, { accessToken: 'access-1', expiresAt: NOW + 7 * DAY, username: 'jane' });
  const sent = calls.find((c) => c.path === '/oauth/token').body;
  assert.equal(sent.code_verifier, 'v');
  assert.equal(sent.grant_type, 'authorization_code');
  // Without a real User-Agent Trakt's Cloudflare returns a 403 HTML page.
  assert.match(calls.find((c) => c.path === '/oauth/token').headers['User-Agent'], /^NextCue\//);
  assert.equal(sent.client_secret, undefined, 'PKCE needs no secret');
  const row = store.getTrakt('u1');
  assert.ok(!row.tokens.includes('access-1') && !row.tokens.includes('refresh-1'));
  await assert.rejects(b.connect('u1', { code: 'c' }), /Missing codeVerifier/);
});

test('a fresh token is handed out without calling Trakt', async () => {
  const { b, calls } = broker({ '/oauth/token': () => tokenReply(1), '/users/settings': settings });
  await b.connect('u1', { code: 'c', codeVerifier: 'v', redirectUri: 'nextcue://trakt' });
  const before = calls.length;
  assert.equal((await b.token('u1')).accessToken, 'access-1');
  assert.equal(calls.length, before);
  await assert.rejects(b.token('nobody'), (e) => e.status === 404);
});

test('near expiry, parallel requests share one refresh', async () => {
  let n = 0;
  let release;
  const gate = new Promise((r) => { release = r; });
  const { b, calls, setClock } = broker({
    '/oauth/token': async (body) => {
      if (body.grant_type === 'authorization_code') return tokenReply(++n);
      await gate; // hold the refresh so the others pile up
      return tokenReply(++n);
    },
    '/users/settings': settings,
  });
  await b.connect('u1', { code: 'c', codeVerifier: 'v', redirectUri: 'https://nextcue.cc/trakt.html' });
  setClock(NOW + 7 * DAY - REFRESH_BEFORE_MS + 1000); // inside the refresh window
  const jobs = [b.token('u1'), b.token('u1'), b.token('u1')];
  release();
  const out = await Promise.all(jobs);
  assert.deepEqual(out.map((o) => o.accessToken), ['access-2', 'access-2', 'access-2']);
  const refreshes = calls.filter((c) => c.body?.grant_type === 'refresh_token');
  assert.equal(refreshes.length, 1, 'single-use refresh token spent once');
  assert.equal(refreshes[0].body.refresh_token, 'refresh-1');
  assert.equal(refreshes[0].body.redirect_uri, 'https://nextcue.cc/trakt.html');
  assert.equal(out[0].username, 'jane', 'username kept without another lookup');
  assert.equal(calls.filter((c) => c.path === '/users/settings').length, 1);
});

test('Trakt down during the refresh window: the still-valid token is handed out', async () => {
  let down = false;
  const { b, store, setClock } = broker({
    '/oauth/token': (body) => {
      if (body.grant_type === 'authorization_code') return tokenReply(1);
      if (down === 'throw') throw new Error('network');
      return down ? [503, null] : tokenReply(2);
    },
    '/users/settings': settings,
  });
  await b.connect('u1', { code: 'c', codeVerifier: 'v', redirectUri: 'nextcue://trakt' });
  setClock(NOW + 7 * DAY - REFRESH_BEFORE_MS + 1000); // inside the window, not expired
  for (down of [true, 'throw']) {
    const t = await b.token('u1');
    assert.equal(t.accessToken, 'access-1');
    assert.ok(store.getTrakt('u1'), 'connection kept');
  }
  setClock(NOW + 7 * DAY); // expired: now it is an error
  down = true;
  await assert.rejects(b.token('u1'), (e) => e.status === 502);
  down = false;
  assert.equal((await b.token('u1')).accessToken, 'access-2', 'recovers once Trakt is back');
});

test('a revoked refresh token disconnects instead of retrying', async () => {
  const { b, store, setClock } = broker({
    '/oauth/token': (body) => (body.grant_type === 'refresh_token' ? [401, null] : tokenReply(1)),
    '/users/settings': settings,
  });
  await b.connect('u1', { code: 'c', codeVerifier: 'v', redirectUri: 'nextcue://trakt' });
  setClock(NOW + 7 * DAY);
  await assert.rejects(b.token('u1'), (e) => e.status === 404);
  assert.equal(store.getTrakt('u1'), null);
});

test('the device flow reports each state, then connects', async () => {
  let answer = 400;
  const { b } = broker({
    '/oauth/device/code': () => [200, {
      device_code: 'dc', user_code: 'ABCD1234', verification_url: 'https://trakt.tv/activate',
      expires_in: 600, interval: 5,
    }],
    '/oauth/device/token': () => (answer === 200 ? tokenReply(1) : [answer, null]),
    '/users/settings': settings,
  }, { clientSecret: 'sec' });
  assert.deepEqual(await b.deviceStart(), {
    deviceCode: 'dc', userCode: 'ABCD1234', verificationUrl: 'https://trakt.tv/activate',
    interval: 5, expiresIn: 600,
  });
  for (const [status, state] of [[400, 'pending'], [429, 'slow_down'], [418, 'denied'], [410, 'expired'], [500, 'error']]) {
    answer = status;
    assert.deepEqual(await b.devicePoll('u1', 'dc'), { state });
  }
  answer = 200;
  assert.equal((await b.devicePoll('u1', 'dc')).accessToken, 'access-1');
});

test('disconnect revokes at Trakt and forgets the tokens, even if revoke fails', async () => {
  const { b, store, calls } = broker({
    '/oauth/token': () => tokenReply(1),
    '/users/settings': settings,
    '/oauth/revoke': () => { throw new Error('network down'); },
  });
  await b.connect('u1', { code: 'c', codeVerifier: 'v', redirectUri: 'nextcue://trakt' });
  await b.disconnect('u1');
  assert.equal(calls.at(-1).body.token, 'access-1');
  assert.equal(store.getTrakt('u1'), null);
  await b.disconnect('u1'); // not connected: no error
});

test('a Cloudflare block page is an outage, not a revoked token', async () => {
  const page = '<!DOCTYPE html><html>blocked</html>';
  let blocked = false;
  const store = openStore(':memory:');
  const b = traktBroker({
    store, clientId: 'cid', key: KEY, now: () => NOW + (blocked ? 7 * DAY : 0),
    fetchImpl: async (url, init) => {
      const path = new URL(url).pathname;
      if (blocked) return { status: 403, text: async () => page };
      const [status, json] = path === '/oauth/token' ? tokenReply(1) : settings();
      return { status, text: async () => JSON.stringify(json) };
    },
  });
  await b.connect('u1', { code: 'c', codeVerifier: 'v', redirectUri: 'nextcue://trakt' });
  blocked = true;
  await assert.rejects(b.token('u1'), (e) => e.status === 502);
  assert.ok(store.getTrakt('u1'), 'tokens kept');
});

test('a Trakt account at its connected-app limit gets the app_limit code', async () => {
  const { b } = broker({ '/oauth/token': () => [420, { error: 'account_limit' }] });
  await assert.rejects(
    b.connect('u1', { code: 'c', codeVerifier: 'v', redirectUri: 'nextcue://trakt' }),
    (e) => e.status === 420 && e.message === 'app_limit');
});
