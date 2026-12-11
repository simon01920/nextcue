const test = require('node:test');
const assert = require('node:assert/strict');
const v = require('../verify');
const { resetEmail } = require('../email');
const { passwordProblems } = require('../web/password-rules');

const NOW = 1_800_000_000_000;

test('a reset link works for its account until it expires', () => {
  const token = v.newResetToken();
  assert.match(token, /^[A-Za-z0-9_-]{43}$/);
  const rec = v.newResetRecord('u1', token, undefined, NOW);
  assert.ok(!JSON.stringify(rec).includes(token), 'token is not stored in clear');
  assert.equal(v.resetProblem('u1', rec, token, NOW + 59 * 60 * 1000), null);
  assert.match(v.resetProblem('u1', rec, token, NOW + 61 * 60 * 1000), /expired/);
  assert.match(v.resetProblem('u2', rec, token, NOW), /no longer valid/);
  assert.match(v.resetProblem('u1', rec, `${token}x`, NOW), /no longer valid/);
  assert.match(v.resetProblem('u1', undefined, token, NOW), /no longer valid/);
  assert.match(v.resetProblem('u1', rec, undefined, NOW), /no longer valid/);
});

test('reset sends share the resend limits', () => {
  const rec = v.newResetRecord('u1', 't', undefined, NOW);
  assert.ok(v.sendBlocked(rec, NOW + 10_000));
  assert.equal(v.sendBlocked(rec, NOW + 61_000), null);
});

test('password rules match the app', () => {
  assert.deepEqual(passwordProblems('Tape4Rewind', 'jane@b.co', 'Jane'), []);
  assert.deepEqual(passwordProblems('short', '', ''),
    ['At least 8 characters', 'An uppercase letter', 'A number']);
  assert.deepEqual(passwordProblems('Janet2024x', 'jane@b.co', ''), ['No part of your name or email']);
  assert.deepEqual(passwordProblems('Xsimonpol1', 'a@b.co', 'Simon Pol'), ['No part of your name or email']);
});

test('the reset email carries the link and escapes the name', () => {
  const link = 'https://nextcue.cc/reset#u1.abc';
  const m = resetEmail({ name: '<b>Jo</b>', link });
  assert.ok(m.html.includes(`href="${link}"`));
  assert.ok(m.text.includes(link));
  assert.ok(!m.html.includes('<b>Jo</b>'));
  assert.match(m.subject, /Reset your NextCue password/);
});
