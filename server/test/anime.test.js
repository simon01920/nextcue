const test = require('node:test');
const assert = require('node:assert/strict');
const { openStore } = require('../cache');
const { animeMap, parseList } = require('../anime');

// Real entries from the Fribb list (trimmed to the fields used).
const SAMPLE = [
  { type: 'TV', anilist_id: 154587, tvdb_id: 424536, season: { tvdb: 1, tmdb: 1 } },
  { type: 'TV', anilist_id: 21, tvdb_id: 81797 }, // One Piece: absolute order
  { type: 'TV', anilist_id: 145064, tvdb_id: 377543, season: { tvdb: 2 }, episode_offset: { tvdb: 0 } },
  { type: 'TV', anilist_id: 999, tvdb_id: 1, season: { tvdb: 3 }, episode_offset: { tvdb: 12, tmdb: 12 } },
  { type: 'MOVIE', anilist_id: 5 }, // no TVDB id: dropped
  { type: 'TV', mal_id: 1, tvdb_id: 2 }, // no AniList id: dropped
];

test('the list keeps AniList entries with a TVDB id, season and offset', () => {
  const rows = parseList(SAMPLE);
  assert.equal(rows.length, 4);
  assert.deepEqual(rows[0], { anilist: 154587, tvdb: 424536, season: 1, offset: 0, type: 'TV' });
  assert.equal(rows[1].season, null, 'absolute numbering has no season');
  assert.equal(rows[3].offset, 12);
});

test('lookup after a load; the weekly refresh skips a fresh list', async () => {
  const store = openStore(':memory:');
  let downloads = 0;
  const many = Array.from({ length: 1200 }, (_, i) => ({ anilist_id: 10_000 + i, tvdb_id: i + 1 }));
  const map = animeMap(store.db, async () => {
    downloads++;
    return { ok: true, json: async () => [...SAMPLE, ...many] };
  });
  const NOW = 1_800_000_000_000;
  assert.equal(await map.refresh({ now: NOW }), 1204);
  assert.deepEqual(map.lookup(154587), { tvdbId: 424536, season: 1, episodeOffset: 0, type: 'TV' });
  assert.deepEqual(map.lookup(999), { tvdbId: 1, season: 3, episodeOffset: 12, type: 'TV' });
  assert.equal(map.lookup(123456789), null);
  assert.equal(await map.refresh({ now: NOW + 60_000 }), 0);
  assert.equal(downloads, 1);
  await map.refresh({ now: NOW + 8 * 24 * 3600 * 1000 });
  assert.equal(downloads, 2);
});

test('a truncated download is refused and the old map is kept', async () => {
  const store = openStore(':memory:');
  const map = animeMap(store.db, async () => ({ ok: true, json: async () => SAMPLE }));
  map.load(parseList(SAMPLE), 0);
  await assert.rejects(map.refresh({ force: true }), /too small/);
  assert.equal(map.lookup(154587).tvdbId, 424536);
});
