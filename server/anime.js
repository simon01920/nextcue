// AniList -> TVDB id mapping (docs/TRAKT_PLAN.md phase 9), from the public
// Fribb anime-lists dataset. Trakt doesn't know AniList ids, so anime the
// app found through AniList is moved to TVDB ids where a mapping exists.
const LIST_URL = 'https://raw.githubusercontent.com/Fribb/anime-lists/master/anime-list-full.json';
const REFRESH_MS = 7 * 24 * 60 * 60 * 1000;

/** Rows worth keeping: an AniList id with a TVDB id. */
function parseList(entries) {
  const rows = [];
  for (const e of entries) {
    if (!Number.isInteger(e.anilist_id) || !Number.isInteger(e.tvdb_id)) continue;
    rows.push({
      anilist: e.anilist_id,
      tvdb: e.tvdb_id,
      // No season = the entry uses absolute numbering (One Piece): episode
      // numbers can't be placed in TVDB seasons.
      season: Number.isInteger(e.season?.tvdb) ? e.season.tvdb : null,
      // Like season, the offset is per database: { tvdb: n }.
      offset: Number.isInteger(e.episode_offset?.tvdb) ? e.episode_offset.tvdb : 0,
      type: typeof e.type === 'string' ? e.type : null,
    });
  }
  return rows;
}

function animeMap(db, fetchImpl = fetch) {
  db.exec(`
    CREATE TABLE IF NOT EXISTS anime_map (
      anilist INTEGER PRIMARY KEY, tvdb INTEGER NOT NULL, season INTEGER,
      offset INTEGER NOT NULL DEFAULT 0, type TEXT);
    CREATE TABLE IF NOT EXISTS meta (key TEXT PRIMARY KEY, value TEXT NOT NULL);
  `);
  const q = {
    get: db.prepare('SELECT tvdb, season, offset, type FROM anime_map WHERE anilist = ?'),
    put: db.prepare(`INSERT INTO anime_map (anilist, tvdb, season, offset, type) VALUES (?, ?, ?, ?, ?)
      ON CONFLICT(anilist) DO UPDATE SET tvdb = excluded.tvdb, season = excluded.season,
      offset = excluded.offset, type = excluded.type`),
    count: db.prepare('SELECT count(*) AS n FROM anime_map'),
    getMeta: db.prepare('SELECT value FROM meta WHERE key = ?'),
    setMeta: db.prepare(`INSERT INTO meta (key, value) VALUES (?, ?)
      ON CONFLICT(key) DO UPDATE SET value = excluded.value`),
  };

  /** Loads [rows] in one transaction. */
  function load(rows, now = Date.now()) {
    db.exec('BEGIN');
    try {
      for (const r of rows) q.put.run(r.anilist, r.tvdb, r.season, r.offset, r.type);
      q.setMeta.run('anime_map_updated', String(now));
      db.exec('COMMIT');
    } catch (e) {
      db.exec('ROLLBACK');
      throw e;
    }
    return rows.length;
  }

  /** Downloads the list when it is older than a week (or [force]). */
  async function refresh({ now = Date.now(), force = false } = {}) {
    const last = Number(q.getMeta.get('anime_map_updated')?.value ?? 0);
    if (!force && now - last < REFRESH_MS) return 0;
    const res = await fetchImpl(LIST_URL, { signal: AbortSignal.timeout(60_000) });
    if (!res.ok) throw new Error(`anime list HTTP ${res.status}`);
    const rows = parseList(await res.json());
    if (rows.length < 1000) throw new Error(`anime list too small (${rows.length})`);
    return load(rows, now);
  }

  /** { tvdbId, season, episodeOffset, type } or null. */
  function lookup(anilistId) {
    const r = q.get.get(anilistId);
    return r ? { tvdbId: r.tvdb, season: r.season, episodeOffset: r.offset, type: r.type } : null;
  }

  return { refresh, lookup, load, size: () => q.count.get().n };
}

module.exports = { animeMap, parseList, LIST_URL };
