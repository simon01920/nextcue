// Trakt token broker (docs/TRAKT_PLAN.md section 7). The server owns each
// user's Trakt tokens so one connection serves every device: it exchanges
// the sign-in code, refreshes (Trakt refresh tokens are single-use, so only
// one place may refresh, and only once at a time per user), and hands
// devices a current access token. Devices then call api.trakt.tv directly.
//
// Tokens are AES-256-GCM encrypted at rest and never logged.
const crypto = require('node:crypto');

const TRAKT = 'https://api.trakt.tv';
// Trakt's Cloudflare answers Node's default user agent with a 403 HTML page.
const USER_AGENT = 'NextCue/1.0 (+https://nextcue.cc)';
const REFRESH_BEFORE_MS = 24 * 60 * 60 * 1000; // refresh when < 24 h left
const DEVICE_REDIRECT = 'urn:ietf:wg:oauth:2.0:oob'; // what device-flow tokens refresh with

class TraktError extends Error {
  /** [status] is what our endpoint answers; [state] names device-flow states. */
  constructor(status, message, state) { super(message); this.status = status; this.state = state; }
}

/** [key]: 32-byte Buffer. Output: base64url(iv | tag | ciphertext). */
function encrypt(key, plain) {
  const iv = crypto.randomBytes(12);
  const c = crypto.createCipheriv('aes-256-gcm', key, iv);
  const body = Buffer.concat([c.update(plain, 'utf8'), c.final()]);
  return Buffer.concat([iv, c.getAuthTag(), body]).toString('base64url');
}

function decrypt(key, packed) {
  const raw = Buffer.from(packed, 'base64url');
  const d = crypto.createDecipheriv('aes-256-gcm', key, raw.subarray(0, 12));
  d.setAuthTag(raw.subarray(12, 28));
  return Buffer.concat([d.update(raw.subarray(28)), d.final()]).toString('utf8');
}

/** The 32-byte key from the credential text (base64 or hex). */
function parseKey(text) {
  const t = String(text ?? '').trim();
  const key = /^[0-9a-f]{64}$/i.test(t) ? Buffer.from(t, 'hex') : Buffer.from(t, 'base64');
  if (key.length !== 32) throw new Error('trakt_token_key must be 32 bytes (base64 or hex)');
  return key;
}

// Device-flow poll answers (Trakt docs).
const DEVICE_STATES = {
  400: 'pending', 404: 'invalid', 409: 'used', 410: 'expired', 418: 'denied', 429: 'slow_down',
  420: 'app_limit', // free Trakt account at its connected-app limit
};

function traktBroker({ store, clientId, clientSecret, key, fetchImpl = fetch, now = Date.now }) {
  const refreshing = new Map(); // uid -> Promise (single-flight)

  async function call(path, body, token) {
    const res = await fetchImpl(TRAKT + path, {
      method: body === undefined ? 'GET' : 'POST',
      headers: {
        'Content-Type': 'application/json',
        'User-Agent': USER_AGENT,
        'trakt-api-version': '2',
        'trakt-api-key': clientId,
        ...(token ? { Authorization: `Bearer ${token}` } : {}),
      },
      body: body === undefined ? undefined : JSON.stringify(body),
      signal: AbortSignal.timeout(15_000),
    });
    const text = await res.text();
    let json = null;
    try { json = text ? JSON.parse(text) : null; } catch { /* empty or HTML */ }
    // An HTML page is a Cloudflare block or outage, never Trakt's own answer.
    return { status: res.status, json, html: /^\s*</.test(text) };
  }

  const withSecret = (body) => (clientSecret ? { ...body, client_secret: clientSecret } : body);

  /** Stores a Trakt token response for [uid]; returns what devices get.
   *  [redirect] is kept because a refresh must repeat it. */
  async function save(uid, t, redirect, knownUsername) {
    let username = knownUsername;
    if (username === undefined) {
      const me = await call('/users/settings', undefined, t.access_token);
      username = me.json?.user?.username ?? null;
    }
    // created_at is Trakt's issue time (seconds); fall back to our clock.
    const issued = t.created_at ? t.created_at * 1000 : now();
    const expiresAt = issued + t.expires_in * 1000;
    store.setTrakt(uid, {
      tokens: encrypt(key, JSON.stringify({ access: t.access_token, refresh: t.refresh_token, redirect })),
      expiresAt,
      username,
    }, now());
    return { accessToken: t.access_token, expiresAt, username };
  }

  function tokensOf(row) {
    return JSON.parse(decrypt(key, row.tokens));
  }

  async function connect(uid, { code, codeVerifier, redirectUri }) {
    for (const [name, v] of Object.entries({ code, codeVerifier, redirectUri })) {
      if (typeof v !== 'string' || !v || v.length > 512) throw new TraktError(400, `Missing ${name}.`);
    }
    const r = await call('/oauth/token', withSecret({
      code, code_verifier: codeVerifier, redirect_uri: redirectUri,
      client_id: clientId, grant_type: 'authorization_code',
    }));
    if (r.status !== 200 || !r.json?.access_token) {
      // Trakt's error code only (never the code or tokens), so failures are diagnosable.
      console.error('trakt connect failed', r.status, r.json?.error ?? 'non-JSON reply');
      // Free Trakt accounts can only connect a few apps (HTTP 420 "account
      // limit"); the app shows a dedicated explanation for this code.
      const why = `${r.json?.error ?? ''} ${r.json?.error_description ?? ''}`;
      if (r.status === 420 || /limit/i.test(why)) {
        throw new TraktError(420, 'app_limit');
      }
      if (r.status >= 500 || r.html) {
        throw new TraktError(502, 'Trakt is not reachable right now. Try again in a moment.');
      }
      throw new TraktError(400, 'Trakt did not accept the sign-in. Try connecting again.');
    }
    return save(uid, r.json, redirectUri);
  }

  async function deviceStart() {
    const r = await call('/oauth/device/code', { client_id: clientId });
    if (r.status !== 200 || !r.json?.device_code) {
      throw new TraktError(502, 'Trakt is not reachable right now. Try again in a moment.');
    }
    const j = r.json;
    return {
      deviceCode: j.device_code, userCode: j.user_code, verificationUrl: j.verification_url,
      interval: j.interval, expiresIn: j.expires_in,
    };
  }

  /** One poll. Connected: same as connect(); otherwise { state }. */
  async function devicePoll(uid, deviceCode) {
    if (typeof deviceCode !== 'string' || !deviceCode || deviceCode.length > 512) {
      throw new TraktError(400, 'Missing deviceCode.');
    }
    const r = await call('/oauth/device/token', withSecret({ code: deviceCode, client_id: clientId }));
    if (r.status === 200 && r.json?.access_token) return save(uid, r.json, DEVICE_REDIRECT);
    return { state: DEVICE_STATES[r.status] ?? 'error' };
  }

  async function refresh(uid, row) {
    const { refresh: refreshToken, redirect } = tokensOf(row);
    const r = await call('/oauth/token', withSecret({
      refresh_token: refreshToken, client_id: clientId,
      redirect_uri: redirect, grant_type: 'refresh_token',
    }));
    if (r.status === 200 && r.json?.access_token) return save(uid, r.json, redirect, row.username);
    console.error('trakt refresh failed', r.status, r.json?.error ?? 'non-JSON reply');
    if (!r.html && (r.status === 400 || r.status === 401)) {
      // Revoked at trakt.tv or already used: the connection is gone.
      store.deleteTrakt(uid);
      throw new TraktError(404, 'Trakt is not connected.');
    }
    throw new TraktError(502, 'Trakt is not reachable right now. Try again in a moment.');
  }

  /** A current access token for [uid], refreshed first when it is close to expiry. */
  async function token(uid) {
    const row = store.getTrakt(uid);
    if (!row) throw new TraktError(404, 'Trakt is not connected.');
    if (row.expiresAt - now() > REFRESH_BEFORE_MS) {
      return { accessToken: tokensOf(row).access, expiresAt: row.expiresAt, username: row.username };
    }
    let job = refreshing.get(uid);
    if (!job) {
      job = refresh(uid, row).finally(() => refreshing.delete(uid));
      refreshing.set(uid, job);
    }
    try {
      return await job;
    } catch (e) {
      // Trakt down or slow: the refresh window opens a day early, so the
      // current token usually still works. Only a revoked connection (404)
      // or an expired token is a real failure.
      if (e instanceof TraktError && e.status === 404) throw e;
      if (row.expiresAt - now() > 60_000) {
        return { accessToken: tokensOf(row).access, expiresAt: row.expiresAt, username: row.username };
      }
      throw e instanceof TraktError ? e : new TraktError(502, 'Trakt is not reachable right now. Try again in a moment.');
    }
  }

  /** Revokes at Trakt (best effort) and forgets the tokens. */
  async function disconnect(uid) {
    const row = store.getTrakt(uid);
    if (!row) return;
    try {
      await call('/oauth/revoke', withSecret({ token: tokensOf(row).access, client_id: clientId }));
    } catch { /* deleting our copy is what matters */ }
    store.deleteTrakt(uid);
  }

  return { connect, deviceStart, devicePoll, token, disconnect };
}

module.exports = { traktBroker, TraktError, encrypt, decrypt, parseKey, REFRESH_BEFORE_MS };
