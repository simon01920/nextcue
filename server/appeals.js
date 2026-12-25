// Appeals: a profile picture the automatic check refused, which its owner
// asked a person to look at. A refused picture is held in memory for an
// hour (so the user can appeal without uploading it again); an appealed one
// is stored until it's decided, and deleted after KEEP_MS at the latest.
const crypto = require('node:crypto');
const fs = require('node:fs');
const path = require('node:path');

const HOLD_MS = 60 * 60_000;
const KEEP_MS = 30 * 24 * 3600_000;

function appealStore(db, dir) {
  db.exec(`CREATE TABLE IF NOT EXISTS appeals (
    id TEXT PRIMARY KEY, uid TEXT NOT NULL, email TEXT, created INTEGER NOT NULL,
    reason TEXT, scores TEXT, status TEXT NOT NULL, decided INTEGER)`);
  fs.mkdirSync(dir, { recursive: true });
  const file = (id) => path.join(dir, `${id.replace(/[^a-f0-9]/g, '')}.webp`);
  const held = new Map(); // token -> { uid, email, reason, scores, webp, at }

  /** Keeps a refused picture for an hour; returns the token to appeal with. */
  function hold(uid, email, reason, scores, webp, now = Date.now()) {
    for (const [t, h] of held) if (h.uid === uid || now - h.at > HOLD_MS) held.delete(t);
    const token = crypto.randomBytes(16).toString('hex');
    held.set(token, { uid, email, reason, scores, webp, at: now });
    return token;
  }

  /** Files the held picture for review; one open appeal per user. */
  function appeal(uid, token, now = Date.now()) {
    const h = held.get(token);
    if (!h || h.uid !== uid || now - h.at > HOLD_MS) return null;
    held.delete(token);
    for (const old of db.prepare("SELECT id FROM appeals WHERE uid = ? AND status = 'pending'").all(uid)) {
      fs.rmSync(file(old.id), { force: true });
      db.prepare("UPDATE appeals SET status = 'replaced', decided = ? WHERE id = ?").run(now, old.id);
    }
    const id = crypto.randomBytes(12).toString('hex');
    fs.writeFileSync(file(id), h.webp);
    db.prepare(`INSERT INTO appeals (id, uid, email, created, reason, scores, status)
      VALUES (?, ?, ?, ?, ?, ?, 'pending')`).run(id, uid, h.email ?? null, now, h.reason, JSON.stringify(h.scores));
    return id;
  }

  /** The user's latest appeal outcome: 'pending' | 'approved' | 'rejected' | null. */
  function statusFor(uid) {
    const r = db.prepare(`SELECT status FROM appeals WHERE uid = ? AND status != 'replaced'
      ORDER BY created DESC LIMIT 1`).get(uid);
    return r?.status ?? null;
  }

  /** Open appeals, oldest first, with their pictures (base64 WebP). */
  function pending() {
    return db.prepare("SELECT * FROM appeals WHERE status = 'pending' ORDER BY created").all()
      .map((r) => ({
        id: r.id, uid: r.uid, email: r.email, created: r.created, reason: r.reason,
        scores: JSON.parse(r.scores || '{}'),
        image: fs.existsSync(file(r.id)) ? fs.readFileSync(file(r.id)).toString('base64') : null,
      }));
  }

  /** Approves or rejects; returns { uid, webp } (webp only when approved). */
  function decide(id, approve, now = Date.now()) {
    const r = db.prepare("SELECT uid FROM appeals WHERE id = ? AND status = 'pending'").get(id);
    if (!r) return null;
    const webp = approve && fs.existsSync(file(id)) ? fs.readFileSync(file(id)) : null;
    fs.rmSync(file(id), { force: true });
    db.prepare('UPDATE appeals SET status = ?, decided = ? WHERE id = ?')
      .run(approve ? 'approved' : 'rejected', now, id);
    return { uid: r.uid, webp };
  }

  /** Deletes pictures nobody decided on within KEEP_MS. */
  function purge(now = Date.now()) {
    const old = db.prepare("SELECT id FROM appeals WHERE status = 'pending' AND created < ?").all(now - KEEP_MS);
    for (const r of old) {
      fs.rmSync(file(r.id), { force: true });
      db.prepare("UPDATE appeals SET status = 'expired', decided = ? WHERE id = ?").run(now, r.id);
    }
    return old.length;
  }

  /** Account deletion: everything of [uid]. */
  function erase(uid) {
    for (const r of db.prepare('SELECT id FROM appeals WHERE uid = ?').all(uid)) fs.rmSync(file(r.id), { force: true });
    db.prepare('DELETE FROM appeals WHERE uid = ?').run(uid);
    for (const [t, h] of held) if (h.uid === uid) held.delete(t);
  }

  return { hold, appeal, statusFor, pending, decide, purge, erase };
}

module.exports = { appealStore, HOLD_MS, KEEP_MS };
