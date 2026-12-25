// Public profile: birth year, gender, country, cover artwork and the
// profile picture. One row per Firebase uid in the API's SQLite file;
// pictures live as WebP files next to it.
const fs = require('node:fs');
const path = require('node:path');

const GENDERS = ['female', 'male', 'nonbinary', 'other'];
/** Covers must be TVDB artwork (the app only offers those). */
const COVER_URL = /^https:\/\/artworks\.thetvdb\.com\/[A-Za-z0-9/_.-]{1,200}$/;
const TITLE_ID = /^(series|movie)-\d{1,9}$/;

/**
 * Checks a PUT /profile body. Every field is optional; null clears it.
 * Returns the cleaned fields, or throws { status: 400, message }.
 */
function cleanProfile(body, now = new Date()) {
  const out = {};
  const bad = (m) => { throw Object.assign(new Error(m), { status: 400 }); };
  if ('birthYear' in body) {
    const y = body.birthYear;
    if (y === null) out.birthYear = null;
    else if (!Number.isInteger(y) || y < 1900 || y > now.getFullYear() - 13) bad('Birth year must be 1900 or later, and you must be 13 or older.');
    else out.birthYear = y;
  }
  if ('gender' in body) {
    const g = body.gender;
    if (g !== null && !GENDERS.includes(g)) bad('Unknown gender option.');
    out.gender = g;
  }
  if ('country' in body) {
    const c = body.country;
    if (c !== null && !/^[A-Z]{2}$/.test(c)) bad('Country must be a two-letter code.');
    out.country = c;
  }
  if ('cover' in body) {
    const c = body.cover;
    if (c === null) out.cover = null;
    else if (typeof c !== 'object' || !COVER_URL.test(c.url || '') || !TITLE_ID.test(c.titleId || '')) bad('Covers must be TVDB artwork.');
    else out.cover = { url: c.url, titleId: c.titleId };
  }
  return out;
}

function profileStore(db, dir) {
  db.exec(`CREATE TABLE IF NOT EXISTS profiles (
    uid TEXT PRIMARY KEY, data TEXT NOT NULL, avatar INTEGER, updated INTEGER NOT NULL)`);
  const getRow = db.prepare('SELECT data, avatar FROM profiles WHERE uid = ?');
  const put = db.prepare(`INSERT INTO profiles (uid, data, avatar, updated) VALUES (?, ?, ?, ?)
    ON CONFLICT(uid) DO UPDATE SET data = excluded.data, avatar = excluded.avatar, updated = excluded.updated`);
  const del = db.prepare('DELETE FROM profiles WHERE uid = ?');
  fs.mkdirSync(dir, { recursive: true });
  const file = (uid) => path.join(dir, `${uid.replace(/[^A-Za-z0-9_-]/g, '')}.webp`);

  function get(uid) {
    const r = getRow.get(uid);
    const data = r ? JSON.parse(r.data) : {};
    return { ...data, avatar: r?.avatar ? `/avatars/${encodeURIComponent(uid)}.webp?v=${r.avatar}` : null };
  }
  function update(uid, fields) {
    const r = getRow.get(uid);
    const data = { ...(r ? JSON.parse(r.data) : {}), ...fields };
    for (const k of Object.keys(data)) if (data[k] === null) delete data[k];
    put.run(uid, JSON.stringify(data), r?.avatar ?? null, Date.now());
    return get(uid);
  }
  function setAvatar(uid, webp) {
    if (webp) fs.writeFileSync(file(uid), webp);
    else fs.rmSync(file(uid), { force: true });
    const r = getRow.get(uid);
    put.run(uid, r?.data ?? '{}', webp ? Date.now() : null, Date.now());
    return get(uid);
  }
  function avatarFile(uid) {
    const f = file(uid);
    return fs.existsSync(f) ? f : null;
  }
  function erase(uid) {
    fs.rmSync(file(uid), { force: true });
    del.run(uid);
  }
  return { get, update, setAvatar, avatarFile, erase };
}

/** Uploads per uid per day: one person can't use up the free daily checks. */
function uploadLimiter(max = 20, windowMs = 24 * 3600_000) {
  const hits = new Map();
  return (uid, now = Date.now()) => {
    const recent = (hits.get(uid) || []).filter((t) => now - t < windowMs);
    if (recent.length >= max) return false;
    recent.push(now);
    hits.set(uid, recent);
    return true;
  };
}

module.exports = { cleanProfile, profileStore, uploadLimiter, GENDERS };
