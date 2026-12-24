const test = require('node:test');
const assert = require('node:assert');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const { DatabaseSync } = require('node:sqlite');
const { appealStore, HOLD_MS, KEEP_MS } = require('../appeals');

function fresh() {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'appeals-'));
  return { a: appealStore(new DatabaseSync(':memory:'), dir), dir };
}
const pic = Buffer.from('webp-bytes');

test('a refused picture can be appealed once, by its owner, within the hour', () => {
  const { a } = fresh();
  const t = a.hold('u1', 'u1@x.test', 'sexual', { nsfw: {} }, pic, 1000);
  assert.strictEqual(a.appeal('u2', t, 2000), null, 'not by someone else');
  assert.strictEqual(a.appeal('u1', 'nope', 2000), null);
  const id = a.appeal('u1', t, 2000);
  assert.ok(id);
  assert.strictEqual(a.appeal('u1', t, 3000), null, 'the token is used up');
  assert.strictEqual(a.statusFor('u1'), 'pending');
  const [p] = a.pending();
  assert.strictEqual(p.email, 'u1@x.test');
  assert.strictEqual(Buffer.from(p.image, 'base64').toString(), 'webp-bytes');
  const late = a.hold('u1', null, 'gore', {}, pic, 0);
  assert.strictEqual(a.appeal('u1', late, HOLD_MS + 1), null, 'held an hour only');
});

test('one open appeal per user; decisions; expiry; account deletion', () => {
  const { a, dir } = fresh();
  a.appeal('u1', a.hold('u1', null, 'sexual', {}, pic, 0), 0);
  const second = a.appeal('u1', a.hold('u1', null, 'hate', {}, pic, 10), 10);
  assert.deepStrictEqual(a.pending().map((p) => p.id), [second], 'the new one replaces the old');
  assert.strictEqual(fs.readdirSync(dir).length, 1);
  assert.deepStrictEqual(a.decide(second, true, 20), { uid: 'u1', webp: pic });
  assert.strictEqual(a.decide(second, false, 30), null, 'already decided');
  assert.strictEqual(a.statusFor('u1'), 'approved');
  assert.strictEqual(fs.readdirSync(dir).length, 0, 'the picture is not kept');

  const r = a.appeal('u2', a.hold('u2', null, 'gore', {}, pic, 0), 0);
  assert.deepStrictEqual(a.decide(r, false, 5), { uid: 'u2', webp: null });
  assert.strictEqual(a.statusFor('u2'), 'rejected');

  a.appeal('u3', a.hold('u3', null, 'gore', {}, pic, 0), 0);
  assert.strictEqual(a.purge(KEEP_MS + 1), 1);
  assert.strictEqual(a.pending().length, 0);

  a.appeal('u4', a.hold('u4', null, 'gore', {}, pic, 0), 0);
  a.erase('u4');
  assert.strictEqual(a.statusFor('u4'), null);
  assert.strictEqual(fs.readdirSync(dir).length, 0);
});
