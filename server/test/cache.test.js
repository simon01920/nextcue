const test = require('node:test');
const assert = require('node:assert/strict');
const { openStore, checkImages, imageUrls, ttlFor, DAY } = require('../cache');
const { ALLOWED } = require('../tvdb');

const NOW = 1_800_000_000_000;
const body = (img) => JSON.stringify({ data: { image: img, artworks: [{ image: '/banners/v4/series/1/posters/a.jpg' }] } });

test('responses expire, and stay available as a stale copy', () => {
  const s = openStore(':memory:');
  s.put('/series/1/extended', '{"a":1}', DAY, NOW);
  assert.deepEqual(s.get('/series/1/extended', NOW + 1000), { body: '{"a":1}', fresh: true });
  assert.equal(s.get('/series/1/extended', NOW + DAY + 1).fresh, false);
  assert.equal(s.get('/nope', NOW), null);
  assert.equal(s.purge(NOW + DAY + 1), 0, 'kept for 30 days as a fallback');
  assert.equal(s.purge(NOW + 32 * DAY), 1);
});

test('artwork URLs are recorded, absolute and relative', () => {
  const urls = imageUrls(body('https://artworks.thetvdb.com/banners/posters/81189-1.jpg'));
  assert.deepEqual(urls.sort(), [
    'https://artworks.thetvdb.com/banners/posters/81189-1.jpg',
    'https://artworks.thetvdb.com/banners/v4/series/1/posters/a.jpg',
  ]);
});

test('a dead image is marked and the responses linking it are dropped', async () => {
  const s = openStore(':memory:');
  const dead = 'https://artworks.thetvdb.com/banners/posters/dead.jpg';
  s.put('/series/1/extended', body(dead), DAY, NOW);
  s.put('/series/2/extended', body('https://artworks.thetvdb.com/banners/posters/ok.jpg'), DAY, NOW);
  const head = async (u) => (u === dead ? 404 : u.includes('flaky') ? Promise.reject(new Error('net')) : 200);
  const r = await checkImages(s, head, { now: NOW });
  assert.deepEqual(r, { checked: 3, dead: 1, dropped: 1 });
  assert.equal(s.get('/series/1/extended', NOW), null, 'refetched from TVDB next time');
  assert.ok(s.get('/series/2/extended', NOW));
  assert.deepEqual(s.stats(NOW).dead_images, 1);
  assert.deepEqual(s.dueImages(NOW + 1, 7 * DAY, 10), [], 'checked ones wait a week');
  assert.equal(s.dueImages(NOW + 8 * DAY, 7 * DAY, 10).length, 2, 'dead ones are not rechecked');
});

test('network errors never mark an image dead', async () => {
  const s = openStore(':memory:');
  s.put('/x', body('https://artworks.thetvdb.com/banners/flaky.jpg'), DAY, NOW);
  await checkImages(s, async () => { throw new Error('timeout'); }, { now: NOW });
  assert.equal(s.stats(NOW).dead_images, 0);
});

test('only the TVDB endpoints the app uses are proxied', () => {
  for (const p of ['/search', '/series/81189/extended', '/series/1/episodes/default', '/movies/filter', '/series/1/artworks'])
    assert.ok(ALLOWED.test(p), p);
  for (const p of ['/login', '/user', '/series/../login', '/favorites', '/series/1?x'])
    assert.ok(!ALLOWED.test(p), p);
  assert.equal(ttlFor('/series/1/artworks'), 30 * DAY);
  assert.equal(ttlFor('/search/remoteid/tt1'), 90 * DAY, 'id mappings never change');
});

test('codes are stored per account', () => {
  const s = openStore(':memory:');
  s.setCode('u1', { hash: 'h', attempts: 0 });
  assert.deepEqual(s.getCode('u1'), { hash: 'h', attempts: 0 });
  s.deleteCode('u1');
  assert.equal(s.getCode('u1'), undefined);
});
