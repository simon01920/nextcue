const test = require('node:test');
const assert = require('node:assert');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const { DatabaseSync } = require('node:sqlite');

const { cleanProfile, profileStore, uploadLimiter } = require('../profile');
const { verdict, reviewer } = require('../moderation');

const now = new Date('2026-12-12');

test('cleanProfile accepts valid fields and nulls', () => {
  assert.deepStrictEqual(cleanProfile({
    birthYear: 2003, gender: 'male', country: 'SK',
    cover: { url: 'https://artworks.thetvdb.com/banners/graphical/1-g.jpg', titleId: 'series-1' },
  }, now), {
    birthYear: 2003, gender: 'male', country: 'SK',
    cover: { url: 'https://artworks.thetvdb.com/banners/graphical/1-g.jpg', titleId: 'series-1' },
  });
  assert.deepStrictEqual(cleanProfile({ gender: null, cover: null }, now), { gender: null, cover: null });
  assert.deepStrictEqual(cleanProfile({ unknown: 1 }, now), {});
});

test('cleanProfile rejects bad values', () => {
  for (const body of [
    { birthYear: 1800 }, { birthYear: 2020 }, { birthYear: '2000' },
    { gender: 'robot' }, { country: 'svk' },
    { cover: { url: 'https://evil.example/x.jpg', titleId: 'series-1' } },
    { cover: { url: 'https://artworks.thetvdb.com/a.jpg', titleId: 'x' } },
  ]) {
    assert.throws(() => cleanProfile(body, now), (e) => e.status === 400, JSON.stringify(body));
  }
});

test('profileStore merges fields, stores and erases the avatar', () => {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'nc-prof-'));
  const p = profileStore(new DatabaseSync(':memory:'), dir);
  assert.deepStrictEqual(p.get('u1'), { avatar: null });
  p.update('u1', { country: 'SK', gender: 'male' });
  assert.deepStrictEqual(p.update('u1', { gender: null }), { country: 'SK', avatar: null });
  const withPic = p.setAvatar('u1', Buffer.from('webp'));
  assert.match(withPic.avatar, /^\/avatars\/u1\.webp\?v=\d+$/);
  assert.strictEqual(withPic.country, 'SK');
  assert.ok(p.avatarFile('u1'));
  p.erase('u1');
  assert.strictEqual(p.avatarFile('u1'), null);
  assert.deepStrictEqual(p.get('u1'), { avatar: null });
});

test('uploadLimiter allows max per window per uid', () => {
  const allow = uploadLimiter(2, 1000);
  assert.ok(allow('a', 0));
  assert.ok(allow('a', 10));
  assert.ok(!allow('a', 20));
  assert.ok(allow('b', 20));
  assert.ok(allow('a', 1500));
});

const fine = { description: 'a cat', sexual: 0, minor: false, gore: 0, self_harm: 0, hate: 0 };

test('verdict: mild pictures pass, explicit, gory and extremist ones do not', () => {
  assert.ok(verdict(fine).ok);
  // Swimwear, a horror poster, a film about the war.
  assert.ok(verdict({ ...fine, sexual: 1, gore: 1, self_harm: 1, hate: 1 }).ok);
  for (const reason of ['sexual', 'gore', 'self_harm', 'hate']) {
    const v = verdict({ ...fine, [reason]: 2 });
    assert.strictEqual(v.reason, reason);
    assert.ok(v.appeal, 'a person can look again');
  }
  const child = verdict({ ...fine, minor: true });
  assert.strictEqual(child.reason, 'minor');
  assert.strictEqual(child.appeal, false, 'never stored or shown to a reviewer');
});

test('reviewer: sends only the picture, and anything but a full answer is refused', async () => {
  const answer = (body, status = 200) => reviewer({
    accountId: 'acc',
    token: 'tok',
    fetch: async (url, init) => {
      assert.match(url, /\/accounts\/acc\/ai\/run\/@cf\//);
      assert.strictEqual(init.headers.Authorization, 'Bearer tok');
      assert.ok(init.body.includes(Buffer.from('jpeg').toString('base64')));
      return new Response(JSON.stringify(body), { status });
    },
  })(Buffer.from('jpeg'));
  const says = (g) => ({ result: { choices: [{ message: { content: JSON.stringify(g) } }] } });

  assert.deepStrictEqual(await answer(says(fine)), { ok: true, scores: fine });
  assert.strictEqual((await answer(says({ ...fine, hate: 2 }))).reason, 'hate');
  await assert.rejects(answer(says({ ...fine, sexual: undefined })), /sexual/);
  await assert.rejects(answer(says({ ...fine, minor: 'no' })), /minor/);
  await assert.rejects(answer({ result: { response: 'Sure! It is safe.' } }));
  await assert.rejects(answer({ errors: [] }, 429), /429/); // the free quota is used up
});
