const test = require('node:test');
const assert = require('node:assert');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const { DatabaseSync } = require('node:sqlite');

const { cleanProfile, profileStore, uploadLimiter } = require('../profile');
const { verdict, CLIP_LABELS } = require('../moderation');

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

function clipWith(scores) {
  const clip = Object.fromEntries(CLIP_LABELS.map(([l]) => [l, 0]));
  const rest = 1 - Object.values(scores).reduce((a, b) => a + b, 0);
  clip[CLIP_LABELS[0][0]] = rest;
  return { ...clip, ...scores };
}

test('verdict: ordinary pictures pass, explicit, gory and extremist ones do not', () => {
  const label = (cat) => CLIP_LABELS.find(([, c]) => c === cat)[0];
  const lv = (neutral, low, medium, high) => ({ neutral, low, medium, high });
  const safe = lv(0.97, 0.02, 0.01, 0);
  assert.ok(verdict({ nsfw: safe, clip: clipWith({}) }).ok);
  // The calibration pair: cleavage passes, a large underboob does not.
  assert.ok(verdict({ nsfw: lv(0.46, 0, 0.52, 0.01), clip: clipWith({}) }).ok);
  assert.strictEqual(verdict({ nsfw: lv(0, 0, 0.99, 0), clip: clipWith({}) }).reason, 'sexual');
  assert.ok(verdict({ nsfw: lv(0.2, 0.7, 0.1, 0), clip: clipWith({}) }).ok); // swimwear
  assert.strictEqual(verdict({ nsfw: lv(0, 0, 0.3, 0.7), clip: clipWith({}) }).reason, 'sexual');
  assert.strictEqual(verdict({ nsfw: safe, clip: clipWith({ [label('gore')]: 0.7 }) }).reason, 'gore');
  assert.ok(verdict({ nsfw: safe, clip: clipWith({ [label('gore')]: 0.5 }) }).ok); // a dark poster
  assert.strictEqual(verdict({ nsfw: safe, clip: clipWith({ [label('hate')]: 0.7 }) }).reason, 'hate');
  assert.strictEqual(verdict({ nsfw: safe, clip: clipWith({ 'a hammer and sickle': 0.6 }) }).reason, 'hate');
  assert.strictEqual(verdict({ nsfw: safe, clip: clipWith({ [label('self_harm')]: 0.5 }) }).reason, 'self_harm');
});
