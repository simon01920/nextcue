// SQLite store for the API server: cached TVDB responses (with expiry), the
// artwork URLs they reference (checked periodically for dead files),
// pending email verification codes, and users' Trakt tokens (encrypted by
// trakt.js before they get here).
const { DatabaseSync } = require('node:sqlite');

const DAY = 24 * 60 * 60 * 1000;

/** How long each TVDB endpoint stays fresh (same classes as the app). */
function ttlFor(path) {
  if (path.startsWith('/search')) return 12 * 60 * 60 * 1000;
  if (path.includes('/filter')) return 6 * 60 * 60 * 1000;
  if (path.includes('/artworks')) return 7 * DAY;
  return DAY;
}

/** Artwork URLs in a TVDB response body (absolute or "/banners/..." paths). */
function imageUrls(body) {
  const urls = new Set();
  for (const m of body.matchAll(/"((?:https:\/\/artworks\.thetvdb\.com)?\/banners\/[^"\\]+)"/g)) {
    urls.add(m[1].startsWith('/') ? `https://artworks.thetvdb.com${m[1]}` : m[1]);
  }
  return [...urls];
}

function openStore(file) {
  const db = new DatabaseSync(file);
  db.exec(`
    PRAGMA journal_mode = WAL;
    CREATE TABLE IF NOT EXISTS responses (
      key TEXT PRIMARY KEY, body TEXT NOT NULL,
      fetched_at INTEGER NOT NULL, expires_at INTEGER NOT NULL);
    CREATE TABLE IF NOT EXISTS images (
      url TEXT PRIMARY KEY, status TEXT NOT NULL DEFAULT 'unknown',
      first_seen INTEGER NOT NULL, checked_at INTEGER NOT NULL DEFAULT 0);
    CREATE INDEX IF NOT EXISTS images_due ON images (status, checked_at);
    CREATE TABLE IF NOT EXISTS email_codes (uid TEXT PRIMARY KEY, data TEXT NOT NULL);
    CREATE TABLE IF NOT EXISTS trakt_tokens (
      uid TEXT PRIMARY KEY, tokens TEXT NOT NULL, expires_at INTEGER NOT NULL,
      username TEXT, updated_at INTEGER NOT NULL);
  `);
  const q = {
    get: db.prepare('SELECT body, expires_at FROM responses WHERE key = ?'),
    put: db.prepare(`INSERT INTO responses (key, body, fetched_at, expires_at) VALUES (?, ?, ?, ?)
      ON CONFLICT(key) DO UPDATE SET body = excluded.body, fetched_at = excluded.fetched_at,
      expires_at = excluded.expires_at`),
    seen: db.prepare('INSERT OR IGNORE INTO images (url, first_seen) VALUES (?, ?)'),
    due: db.prepare(`SELECT url FROM images WHERE status != 'dead' AND checked_at < ?
      ORDER BY checked_at LIMIT ?`),
    mark: db.prepare('UPDATE images SET status = ?, checked_at = ? WHERE url = ?'),
    dropFor: db.prepare("DELETE FROM responses WHERE instr(body, ?) > 0"),
    purge: db.prepare('DELETE FROM responses WHERE expires_at < ?'),
    getCode: db.prepare('SELECT data FROM email_codes WHERE uid = ?'),
    setCode: db.prepare(`INSERT INTO email_codes (uid, data) VALUES (?, ?)
      ON CONFLICT(uid) DO UPDATE SET data = excluded.data`),
    delCode: db.prepare('DELETE FROM email_codes WHERE uid = ?'),
    getTrakt: db.prepare('SELECT tokens, expires_at, username FROM trakt_tokens WHERE uid = ?'),
    setTrakt: db.prepare(`INSERT INTO trakt_tokens (uid, tokens, expires_at, username, updated_at)
      VALUES (?, ?, ?, ?, ?) ON CONFLICT(uid) DO UPDATE SET tokens = excluded.tokens,
      expires_at = excluded.expires_at, username = excluded.username, updated_at = excluded.updated_at`),
    delTrakt: db.prepare('DELETE FROM trakt_tokens WHERE uid = ?'),
    stats: db.prepare(`SELECT
      (SELECT count(*) FROM responses) AS responses,
      (SELECT count(*) FROM responses WHERE expires_at < ?) AS expired,
      (SELECT count(*) FROM images) AS images,
      (SELECT count(*) FROM images WHERE status = 'dead') AS dead_images`),
  };

  return {
    db,
    /** { body, fresh } or null. */
    get(key, now = Date.now()) {
      const r = q.get.get(key);
      return r ? { body: r.body, fresh: r.expires_at > now } : null;
    },
    put(key, body, ttlMs, now = Date.now()) {
      q.put.run(key, body, now, now + ttlMs);
      for (const url of imageUrls(body)) q.seen.run(url, now);
    },
    /** Image URLs not checked within [recheckMs], oldest first. */
    dueImages(now, recheckMs, limit) {
      return q.due.all(now - recheckMs, limit).map((r) => r.url);
    },
    /** Records a check; a dead file also drops every cached response that
     *  links it, so the next request refetches current artwork from TVDB. */
    markImage(url, status, now = Date.now()) {
      q.mark.run(status, now, url);
      return status === 'dead' ? Number(q.dropFor.run(url).changes) : 0;
    },
    /** Deletes responses expired longer than [keepStaleMs] (kept until
     *  then to answer while TVDB is down). */
    purge(now, keepStaleMs = 30 * DAY) {
      return Number(q.purge.run(now - keepStaleMs).changes);
    },
    getCode: (uid) => {
      const r = q.getCode.get(uid);
      return r ? JSON.parse(r.data) : undefined;
    },
    setCode: (uid, record) => q.setCode.run(uid, JSON.stringify(record)),
    deleteCode: (uid) => q.delCode.run(uid),
    /** { tokens (ciphertext), expiresAt, username } or null. */
    getTrakt: (uid) => {
      const r = q.getTrakt.get(uid);
      return r ? { tokens: r.tokens, expiresAt: r.expires_at, username: r.username } : null;
    },
    setTrakt: (uid, { tokens, expiresAt, username }, now = Date.now()) =>
      q.setTrakt.run(uid, tokens, expiresAt, username ?? null, now),
    deleteTrakt: (uid) => q.delTrakt.run(uid),
    stats: (now = Date.now()) => ({ ...q.stats.get(now) }),
  };
}

/**
 * Checks a batch of due image URLs with HEAD requests. Only 404/410 count
 * as dead; network errors and other statuses leave the URL for next time.
 */
async function checkImages(store, head, { now = Date.now(), recheckMs = 7 * DAY, limit = 200, concurrency = 4 } = {}) {
  const urls = store.dueImages(now, recheckMs, limit);
  let dead = 0;
  let dropped = 0;
  for (let i = 0; i < urls.length; i += concurrency) {
    await Promise.all(urls.slice(i, i + concurrency).map(async (url) => {
      let status;
      try {
        status = await head(url);
      } catch {
        return;
      }
      if (status === 404 || status === 410) {
        dead++;
        dropped += store.markImage(url, 'dead', now);
      } else if (status >= 200 && status < 400) {
        store.markImage(url, 'ok', now);
      }
    }));
  }
  return { checked: urls.length, dead, dropped };
}

module.exports = { ttlFor, imageUrls, openStore, checkImages, DAY };
