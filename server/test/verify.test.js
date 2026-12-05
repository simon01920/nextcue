const test = require('node:test');
const assert = require('node:assert/strict');
const v = require('../verify');
const { verificationEmail } = require('../email');

const NOW = 1_800_000_000_000;

test('codes are 6 digits, shown as XXX-XXX, and typed loosely', () => {
  for (let i = 0; i < 200; i++) assert.match(v.generateCode(), /^\d{6}$/);
  assert.equal(v.formatCode('012345'), '012-345');
  assert.equal(v.normalizeCode(' 012-345 '), '012345');
  assert.equal(v.normalizeCode('012 345'), '012345');
});

test('the right code passes; it is bound to the account', () => {
  const rec = v.newRecord('u1', '123456', undefined, NOW);
  assert.deepEqual(v.checkCode('u1', rec, '123-456', NOW + 1000), { ok: true });
  assert.equal(v.checkCode('u2', rec, '123456', NOW + 1000).ok, false);
  assert.ok(!JSON.stringify(rec).includes('123456'), 'code is not stored in clear');
});

test('wrong, short, expired and exhausted attempts', () => {
  const rec = v.newRecord('u1', '123456', undefined, NOW);
  const wrong = v.checkCode('u1', rec, '000000', NOW);
  assert.equal(wrong.ok, false);
  assert.equal(wrong.burn, true);
  assert.match(wrong.message, /4 tries left/);
  assert.equal(v.checkCode('u1', rec, '123', NOW).burn, false);
  assert.match(v.checkCode('u1', rec, '123456', NOW + v.CODE_TTL_MS + 1).message, /expired/);
  const spent = { ...rec, attempts: v.MAX_ATTEMPTS };
  assert.equal(v.checkCode('u1', spent, '123456', NOW).ok, false); // even the right one
  assert.match(v.checkCode('u1', undefined, '123456', NOW).message, /new code/);
});

test('resend wait and daily cap', () => {
  const rec = v.newRecord('u1', '123456', undefined, NOW);
  assert.match(v.sendBlocked(rec, NOW + 10_000), /Wait 50 seconds/);
  assert.equal(v.sendBlocked(rec, NOW + v.RESEND_WAIT_MS), null);
  assert.equal(v.sendBlocked(undefined, NOW), null);
  let r = rec;
  for (let i = 1; i < v.MAX_SENDS_PER_DAY; i++) r = v.newRecord('u1', '1', r, NOW + i * 61_000);
  assert.equal(r.sendsToday, v.MAX_SENDS_PER_DAY);
  assert.match(v.sendBlocked(r, NOW + 3_600_000), /tomorrow/);
  assert.equal(v.sendBlocked(r, NOW + 25 * 3_600_000), null);
  assert.equal(v.newRecord('u1', '1', r, NOW + 25 * 3_600_000).sendsToday, 1);
});

test('the email shows the code, deep-links to the app, and escapes names', () => {
  const m = verificationEmail({ name: '<b>Eve</b>', code: '012345', appUrl: 'https://app.example/' });
  assert.equal(m.subject, '012-345 is your NextCue code');
  assert.ok(m.html.includes('012-345'));
  assert.ok(m.html.includes('https://app.example/#/verify-email?code=012345'));
  assert.ok(m.html.includes('cid:logo'));
  assert.ok(!m.html.includes('<b>Eve</b>'));
  assert.ok(m.text.includes('012-345'));
});
