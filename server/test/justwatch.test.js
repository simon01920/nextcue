const test = require('node:test');
const assert = require('node:assert/strict');
const { watchRequest, askJustWatch } = require('../justwatch');

const ask = (pathAndQuery) => watchRequest(new URL(pathAndQuery, 'http://localhost'));
const reply = (body, status = 200) => async () => new Response(JSON.stringify(body), { status });

test('the two known queries go out with the values as variables', () => {
  const offers = ask('/watch/offers?country=SK&type=SHOW&q=Dexter%3A+New+Blood');
  assert.match(offers.payload.query, /popularTitles/);
  assert.deepEqual(offers.payload.variables, {
    f: { searchQuery: 'Dexter: New Blood', objectTypes: ['SHOW'] }, country: 'SK', language: 'en',
  });
  const services = ask('/watch/services?country=US');
  assert.match(services.payload.query, /packages/);
  assert.deepEqual(services.payload.variables, { country: 'US' });
});

test('each title, type and country has its own cache entry', () => {
  const keys = ['country=SK&type=SHOW&q=Fargo', 'country=SK&type=MOVIE&q=Fargo',
    'country=CZ&type=SHOW&q=Fargo', 'country=SK&type=SHOW&q=Dark']
    .map((q) => ask(`/watch/offers?${q}`).key);
  assert.equal(new Set([...keys, ask('/watch/services?country=SK').key]).size, 5);
});

test('anything else is refused; a client query is ignored', () => {
  for (const bad of [
    '/watch/other?country=SK',
    '/watch/services',
    '/watch/services?country=sk',
    '/watch/services?country=SK)%7Bx%7D',
    '/watch/offers?country=SK&type=SHOW',
    '/watch/offers?country=SK&type=SHOW&q=+',
    '/watch/offers?country=SK&type=PERSON&q=Dexter',
    `/watch/offers?country=SK&type=SHOW&q=${'a'.repeat(301)}`,
  ]) assert.equal(ask(bad), null, bad);
  assert.deepEqual(ask('/watch/services?country=SK&query=%7Bme%7D'), ask('/watch/services?country=SK'));
});

test('only real answers come back; errors throw, so they are never cached', async () => {
  const good = { data: { packages: [] } };
  assert.deepEqual(await askJustWatch({}, reply(good)), { status: 200, body: JSON.stringify(good) });
  await assert.rejects(askJustWatch({}, reply({}, 429)), /HTTP 429/);
  await assert.rejects(askJustWatch({}, reply({ data: null, errors: [{ message: 'timeout' }] })), /timeout/);
  // A country JustWatch doesn't cover.
  const uncovered = { data: null, errors: [{ message: 'locale', extensions: { code: 'BAD_REQUEST' } }] };
  assert.equal((await askJustWatch({}, reply(uncovered))).status, 200);
});
