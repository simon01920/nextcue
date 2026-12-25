// NextCue API on the VPS (see docs/SERVER.md).
//
//   GET  /tvdb/v4/<path>?...   TheTVDB proxy: the API key stays on the
//                              server; responses come from the SQLite cache
//                              until they expire (stale copy if TVDB is down)
//   GET  /watch/offers         ?country&type&q: where to watch (JustWatch)
//   GET  /watch/services       ?country: that country's streaming services
//   POST /auth/send-code       emails the signed-in user a 6-digit code
//   POST /auth/confirm-code    {code} -> marks the Firebase account verified
//   POST /auth/reset-request   {email} -> emails a password-reset link to
//                              <APP_URL>/reset#<uid>.<token> (web/reset.html)
//   POST /auth/reset-check     {uid, token} -> {email, name} while valid
//   POST /auth/reset-password  {uid, token, password} -> sets the password
//   POST /trakt/connect        {code, codeVerifier, redirectUri} (PKCE)
//   POST /trakt/device/start   device-code sign-in (desktop)
//   POST /trakt/device/poll    {deviceCode} -> connected or {state}
//   GET  /trakt/token          a current Trakt access token for this user
//   POST /trakt/disconnect     revoke + forget (docs/TRAKT_PLAN.md section 7)
//   GET  /map/anilist/<id>     AniList id -> {tvdbId, season, episodeOffset}
//   GET  /health               status + cache stats
//
// The code and /trakt/ endpoints take the caller's Firebase ID token as `Authorization:
// Bearer ...`; the reset endpoints are anonymous and prove themselves with
// the emailed token. Secrets come from systemd credentials (ImportCredential=
// nextcue.*), or from environment variables when run locally.
const fs = require('node:fs');
const http = require('node:http');
const path = require('node:path');

const admin = require('firebase-admin');
const nodemailer = require('nodemailer');

const { openStore, checkImages, ttlFor } = require('./cache');
const { tvdbClient, ALLOWED } = require('./tvdb');
const { watchRequest, askJustWatch } = require('./justwatch');
const v = require('./verify');
const { verificationEmail, resetEmail } = require('./email');
const { traktBroker, TraktError, parseKey } = require('./trakt');
const { animeMap } = require('./anime');
const { passwordProblems } = require('./web/password-rules');
const { cleanProfile, profileStore, uploadLimiter } = require('./profile');
const { appealStore } = require('./appeals');
const { reviewer } = require('./moderation');

/** A secret by name: systemd credential file, else env var (dev). */
function secret(name) {
  const dir = process.env.CREDENTIALS_DIRECTORY;
  if (dir) {
    try {
      return fs.readFileSync(path.join(dir, `nextcue.${name}`), 'utf8').trim();
    } catch { /* not provided */ }
  }
  return process.env[name.toUpperCase()]?.trim() || undefined;
}

const PORT = Number(process.env.PORT || 8090);
const DB_FILE = process.env.DB_FILE || path.join(process.env.STATE_DIRECTORY || '.', 'nextcue.db');
const APP_URL = process.env.APP_URL || 'https://nextcue.cc';

const tvdbKey = secret('tvdb_api_key');
if (!tvdbKey) {
  console.error('missing secret tvdb_api_key');
  process.exit(78); // configuration error: restarting won't help
}
const tvdb = tvdbClient(tvdbKey);
const store = openStore(DB_FILE);
const anime = animeMap(store.db);
const profiles = profileStore(store.db,
  path.join(process.env.STATE_DIRECTORY || '.', 'avatars'));
const avatarUploads = uploadLimiter();
const appeals = appealStore(store.db, path.join(process.env.STATE_DIRECTORY || '.', 'appeals'));
// From /etc/nextcue/api.env (Firebase uids, comma-separated): who reviews
// appealed pictures, and test accounts that skip the upload limit (admins
// do too).
const uids = (v) => new Set(String(v || '').split(',').map((u) => u.trim()).filter(Boolean));
const ADMIN_UIDS = uids(process.env.ADMIN_UIDS);
const TESTER_UIDS = uids(process.env.TESTER_UIDS);
const isAdmin = (t) => ADMIN_UIDS.has(t.uid);
const isTester = (t) => isAdmin(t) || TESTER_UIDS.has(t.uid);

// Firebase: verifying ID tokens needs only the project id; marking an
// email verified needs the project's service account.
const serviceAccount = secret('firebase_service_account');
admin.initializeApp({
  projectId: process.env.FIREBASE_PROJECT_ID || 'nextcue-5085d',
  ...(serviceAccount ? { credential: admin.credential.cert(JSON.parse(serviceAccount)) } : {}),
});

const smtpPass = secret('smtp_pass');
const mailer = smtpPass && process.env.SMTP_HOST
  ? nodemailer.createTransport({
    host: process.env.SMTP_HOST,
    port: Number(process.env.SMTP_PORT || 465),
    secure: Number(process.env.SMTP_PORT || 465) === 465,
    auth: { user: process.env.SMTP_USER, pass: smtpPass },
  })
  : null;
const codesReady = Boolean(mailer && serviceAccount);

// Profile pictures are checked by Cloudflare Workers AI (moderation.js);
// without the token no new picture is accepted.
const aiToken = secret('cloudflare_ai_token');
const reviewPicture = process.env.CLOUDFLARE_ACCOUNT_ID && aiToken
  ? reviewer({ accountId: process.env.CLOUDFLARE_ACCOUNT_ID, token: aiToken })
  : null;

// Trakt: the client id is public (the app ships it too); the token key
// encrypts users' tokens at rest. PKCE needs no client secret.
const traktKey = secret('trakt_token_key');
const trakt = process.env.TRAKT_CLIENT_ID && traktKey
  ? traktBroker({
    store,
    clientId: process.env.TRAKT_CLIENT_ID,
    clientSecret: secret('trakt_client_secret'),
    key: parseKey(traktKey),
  })
  : null;

// --- helpers --------------------------------------------------------------

function send(res, status, body, headers = {}) {
  const json = typeof body === 'string' ? body : JSON.stringify(body);
  res.writeHead(status, {
    'Content-Type': 'application/json; charset=utf-8',
    'Access-Control-Allow-Origin': '*', // no cookies anywhere; auth is a bearer token
    ...headers,
  });
  res.end(json);
}

class HttpError extends Error {
  constructor(status, message) { super(message); this.status = status; }
}

async function readJson(req) {
  let raw = '';
  for await (const chunk of req) {
    raw += chunk;
    if (raw.length > 2048) throw new HttpError(413, 'Request too large.');
  }
  try { return raw ? JSON.parse(raw) : {}; } catch { throw new HttpError(400, 'Invalid JSON.'); }
}

async function caller(req) {
  const m = /^Bearer (.+)$/.exec(req.headers.authorization || '');
  if (!m) throw new HttpError(401, 'Sign in first.');
  try {
    return await admin.auth().verifyIdToken(m[1]);
  } catch {
    throw new HttpError(401, 'Your session has expired. Sign in again.');
  }
}

// --- cached upstreams (TVDB, JustWatch) ------------------------------------

const inFlight = new Map();

/** Answers from the cache; [fetchIt] ({ status, body }) runs once per key
 *  however many clients are waiting. [source] is named in the error. */
async function serveCached(res, key, ttlMs, source, fetchIt) {
  const cached = store.get(key);
  if (cached?.fresh) return send(res, 200, cached.body, { 'X-Cache': 'HIT', 'Cache-Control': 'public, max-age=300' });

  let job = inFlight.get(key);
  if (!job) {
    job = fetchIt().finally(() => inFlight.delete(key));
    inFlight.set(key, job);
  }
  if (cached) {
    // Expired copy: answer now, refresh behind it (stale-while-revalidate).
    job.then((r) => { if (r.status === 200) store.put(key, r.body, ttlMs); })
      .catch((e) => console.error(source, 'refresh', key, e.message));
    return send(res, 200, cached.body, { 'X-Cache': 'STALE', 'Cache-Control': 'public, max-age=60' });
  }
  try {
    const r = await job;
    if (r.status === 200) {
      store.put(key, r.body, ttlMs);
      return send(res, 200, r.body, { 'X-Cache': 'MISS', 'Cache-Control': 'public, max-age=300' });
    }
    if (r.status === 404) return send(res, 404, r.body);
    throw new Error(`${source} HTTP ${r.status}`);
  } catch (e) {
    console.error(source, key, e.message);
    return send(res, 502, { error: `${source} is not reachable right now.` });
  }
}

function tvdbRoute(url, res) {
  const tvdbPath = url.pathname.slice('/tvdb/v4'.length);
  if (!ALLOWED.test(tvdbPath)) return send(res, 404, { error: 'Unknown endpoint.' });
  url.searchParams.sort(); // one cache entry regardless of parameter order
  const key = tvdbPath + (url.search || '');
  return serveCached(res, key, ttlFor(tvdbPath), 'TheTVDB', () => tvdb.get(key));
}

function watchRoute(url, res) {
  const r = watchRequest(url);
  if (!r) return send(res, 400, { error: 'Invalid request.' });
  return serveCached(res, r.key, r.ttl, 'JustWatch', () => askJustWatch(r.payload));
}

// --- emails -------------------------------------------------------------------

function sendMail(to, mail) {
  return mailer.sendMail({
    from: process.env.MAIL_FROM,
    to,
    subject: mail.subject,
    text: mail.text,
    html: mail.html,
    attachments: [{ filename: 'nextcue.png', path: path.join(__dirname, 'assets', 'logo.png'), cid: 'logo' }],
  });
}

// --- verification codes ----------------------------------------------------

async function sendCode(req, res) {
  if (!codesReady) throw new HttpError(503, 'Verification codes are not set up.');
  const user = await caller(req);
  if (!user.email) throw new HttpError(400, 'This account has no email address.');
  if (user.email_verified) return send(res, 200, { alreadyVerified: true });

  const now = Date.now();
  const previous = store.getCode(user.uid);
  const blocked = v.sendBlocked(previous, now);
  if (blocked) throw new HttpError(429, blocked);
  const code = v.generateCode();
  store.setCode(user.uid, v.newRecord(user.uid, code, previous, now));

  const mail = verificationEmail({ name: user.name, code, appUrl: APP_URL, minutes: v.CODE_TTL_MS / 60000 });
  try {
    await sendMail(user.email, mail);
  } catch (e) {
    console.error('verification email failed', e.message);
    store.deleteCode(user.uid); // don't make the user wait out a code that never arrived
    throw new HttpError(502, "We couldn't send the email. Try again in a moment.");
  }
  send(res, 200, { sent: true, expiresInMinutes: v.CODE_TTL_MS / 60000 });
}

async function confirmCode(req, res) {
  if (!codesReady) throw new HttpError(503, 'Verification codes are not set up.');
  const user = await caller(req);
  const { code } = await readJson(req);
  const record = store.getCode(user.uid);
  const r = v.checkCode(user.uid, record, code, Date.now());
  if (!r.ok) {
    if (r.burn) store.setCode(user.uid, { ...record, attempts: record.attempts + 1 });
    throw new HttpError(400, r.message);
  }
  await admin.auth().updateUser(user.uid, { emailVerified: true });
  store.deleteCode(user.uid);
  send(res, 200, { verified: true });
}

// --- password reset ---------------------------------------------------------

const resetKey = (uid) => `reset:${uid}`;

async function resetRequest(req, res) {
  if (!codesReady) throw new HttpError(503, 'Password reset is not set up.');
  const { email } = await readJson(req);
  if (typeof email !== 'string' || !/^[^@\s]+@[^@\s]+$/.test(email.trim())) {
    throw new HttpError(400, 'Enter a valid email address.');
  }
  // Same answer whether or not the account exists, so the endpoint can't be
  // used to find out who has one.
  const done = () => send(res, 200, { sent: true });
  let user;
  try {
    user = await admin.auth().getUserByEmail(email.trim());
  } catch {
    return done();
  }
  if (user.disabled || !user.providerData.some((p) => p.providerId === 'password')) return done();

  const now = Date.now();
  const previous = store.getCode(resetKey(user.uid));
  if (v.sendBlocked(previous, now)) return done();
  const token = v.newResetToken();
  store.setCode(resetKey(user.uid), v.newResetRecord(user.uid, token, previous, now));
  const link = `${APP_URL.replace(/\/$/, '')}/reset#${user.uid}.${token}`;
  try {
    await sendMail(user.email, resetEmail({ name: user.displayName, link, minutes: v.RESET_TTL_MS / 60000 }));
  } catch (e) {
    console.error('reset email failed', e.message);
    store.deleteCode(resetKey(user.uid));
    throw new HttpError(502, "We couldn't send the email. Try again in a moment.");
  }
  done();
}

/** The account a reset link is for; throws a 400 when the link is dead. */
async function resetUser(body) {
  const { uid, token } = body;
  if (typeof uid !== 'string' || !/^[A-Za-z0-9]{1,128}$/.test(uid)) {
    throw new HttpError(400, 'This link is no longer valid. Ask for a new one in the app.');
  }
  const problem = v.resetProblem(uid, store.getCode(resetKey(uid)), token, Date.now());
  if (problem) throw new HttpError(400, problem);
  return admin.auth().getUser(uid);
}

async function resetCheck(req, res) {
  if (!codesReady) throw new HttpError(503, 'Password reset is not set up.');
  const user = await resetUser(await readJson(req));
  send(res, 200, { email: user.email, name: user.displayName ?? '' });
}

async function resetPassword(req, res) {
  if (!codesReady) throw new HttpError(503, 'Password reset is not set up.');
  const body = await readJson(req);
  const user = await resetUser(body);
  const password = typeof body.password === 'string' ? body.password : '';
  const problems = passwordProblems(password, user.email, user.displayName);
  if (problems.length) {
    throw new HttpError(400, `Password needs: ${problems.join(', ').toLowerCase()}.`);
  }
  // Opening the emailed link also proves the address.
  await admin.auth().updateUser(user.uid, { password, emailVerified: true });
  await admin.auth().revokeRefreshTokens(user.uid); // sign out every device
  store.deleteCode(resetKey(user.uid));
  send(res, 200, { changed: true, email: user.email });
}

// --- Trakt -----------------------------------------------------------------

const DEMO_EMAIL = 'demo@nextcue.app';

// --- profiles -------------------------------------------------------------

async function readBytes(req, max) {
  const parts = [];
  let size = 0;
  for await (const chunk of req) {
    size += chunk.length;
    if (size > max) throw new HttpError(413, 'That picture is too large.');
    parts.push(chunk);
  }
  return Buffer.concat(parts);
}

async function profileRoute(req, res, url) {
  const token = await caller(req);
  const { uid, email } = token;
  const route = `${req.method} ${url.pathname}`;
  const profile = () => ({ ...profiles.get(uid), appeal: appeals.statusFor(uid), admin: isAdmin(token) });
  if (route === 'GET /profile') return send(res, 200, profile(), { 'Cache-Control': 'no-store' });
  if (route === 'DELETE /profile') {
    profiles.erase(uid);
    appeals.erase(uid);
    return send(res, 200, { erased: true });
  }
  // The shared demo account is for looking around, not for publishing.
  if (String(email || '').toLowerCase() === DEMO_EMAIL) {
    throw new HttpError(403, 'The demo profile can’t be edited.');
  }
  if (route === 'PUT /profile') {
    let fields;
    try { fields = cleanProfile(await readJson(req)); } catch (e) {
      if (e.status) throw new HttpError(e.status, e.message);
      throw e;
    }
    profiles.update(uid, fields);
    return send(res, 200, profile());
  }
  if (route === 'DELETE /profile/avatar') {
    profiles.setAvatar(uid, null);
    return send(res, 200, profile());
  }
  if (route === 'POST /profile/avatar/appeal') {
    const { token: held } = await readJson(req);
    if (!appeals.appeal(uid, String(held || ''))) {
      throw new HttpError(410, 'That picture is no longer available. Upload it again to appeal.');
    }
    console.log('avatar appealed');
    return send(res, 200, profile());
  }
  if (route === 'POST /profile/avatar') {
    if (!reviewPicture) throw new HttpError(503, 'Picture review is unavailable right now. Try again later.');
    if (!isTester(token) && !avatarUploads(uid)) {
      throw new HttpError(429, 'Too many new pictures. Try again tomorrow.');
    }
    const raw = await readBytes(req, 1_000_000);
    const sharp = require('sharp');
    let png;
    try {
      // Decode (any common format), honour EXIF rotation, cap the size.
      png = await sharp(raw, { limitInputPixels: 40_000_000 })
        .rotate().resize(512, 512, { fit: 'inside', withoutEnlargement: true })
        .flatten({ background: '#000' }).png().toBuffer();
    } catch {
      throw new HttpError(400, 'That file isn’t a picture we can read.');
    }
    let result;
    try {
      result = await reviewPicture(await sharp(png).jpeg({ quality: 80 }).toBuffer());
    } catch (e) {
      console.error('moderation', e.message);
      throw new HttpError(503, 'Picture review is unavailable right now. Try again later.');
    }
    if (!result.ok) {
      console.log('avatar rejected', result.reason);
      // Kept for an hour, so the user can ask for a manual review.
      const appealToken = result.appeal
        ? appeals.hold(uid, email, result.reason, result.scores,
          await sharp(png).webp({ quality: 85 }).toBuffer())
        : undefined;
      return send(res, 422, { error: result.message, reason: result.reason, appealToken });
    }
    // Re-encoded here too: strips metadata (GPS, camera) whatever the app sent.
    const webp = await sharp(png).resize(256, 256, { fit: 'cover' })
      .webp({ quality: 80, effort: 5 }).toBuffer();
    profiles.setAvatar(uid, webp);
    return send(res, 200, profile());
  }
  throw new HttpError(404, 'Not found.');
}

/** The picture-review dashboard (admins only). */
async function adminRoute(req, res, url) {
  const token = await caller(req);
  if (!isAdmin(token)) throw new HttpError(403, 'Not allowed.');
  if (req.method === 'GET' && url.pathname === '/admin/appeals') {
    return send(res, 200, { appeals: appeals.pending() }, { 'Cache-Control': 'no-store' });
  }
  const m = /^\/admin\/appeals\/([a-f0-9]{24})$/.exec(url.pathname);
  if (req.method === 'POST' && m) {
    const { approve } = await readJson(req);
    const d = appeals.decide(m[1], approve === true);
    if (!d) throw new HttpError(404, 'Already decided.');
    if (d.webp) {
      const sharp = require('sharp');
      profiles.setAvatar(d.uid, await sharp(d.webp).resize(256, 256, { fit: 'cover' })
        .webp({ quality: 80, effort: 5 }).toBuffer());
    }
    console.log('appeal decided', approve === true ? 'approved' : 'rejected');
    return send(res, 200, { appeals: appeals.pending() });
  }
  throw new HttpError(404, 'Not found.');
}

function avatarRoute(res, uid) {
  const file = profiles.avatarFile(uid);
  if (!file) return send(res, 404, { error: 'No picture.' });
  res.writeHead(200, {
    'Content-Type': 'image/webp',
    'Access-Control-Allow-Origin': '*',
    // URLs carry ?v=<upload time>, so a copy never goes stale.
    'Cache-Control': 'public, max-age=31536000, immutable',
  });
  fs.createReadStream(file).pipe(res);
}

async function traktRoute(req, res, url) {
  if (!trakt) throw new HttpError(503, 'Trakt is not set up on the server.');
  const { uid, email } = await caller(req);
  // The shared demo account is for looking around; it never links a real
  // Trakt account (anyone with the published password could use it).
  if (String(email || '').toLowerCase() === DEMO_EMAIL) {
    throw new HttpError(403, 'Trakt is not available on the demo account.');
  }
  const route = `${req.method} ${url.pathname}`;
  if (route === 'POST /trakt/connect') return send(res, 200, await trakt.connect(uid, await readJson(req)));
  if (route === 'POST /trakt/device/start') return send(res, 200, await trakt.deviceStart());
  if (route === 'POST /trakt/device/poll') {
    return send(res, 200, await trakt.devicePoll(uid, (await readJson(req)).deviceCode));
  }
  if (route === 'GET /trakt/token') return send(res, 200, await trakt.token(uid), { 'Cache-Control': 'no-store' });
  if (route === 'POST /trakt/disconnect') {
    await trakt.disconnect(uid);
    return send(res, 200, { disconnected: true });
  }
  throw new HttpError(404, 'Not found.');
}

// --- server ---------------------------------------------------------------

const server = http.createServer(async (req, res) => {
  const url = new URL(req.url, 'http://localhost');
  try {
    if (req.method === 'OPTIONS') {
      return send(res, 204, '', {
        'Access-Control-Allow-Methods': 'GET, POST, PUT, DELETE',
        'Access-Control-Allow-Headers': 'Authorization, Content-Type',
        'Access-Control-Max-Age': '86400',
      });
    }
    if (req.method === 'GET' && url.pathname.startsWith('/tvdb/v4/')) return await tvdbRoute(url, res);
    if (req.method === 'GET' && url.pathname.startsWith('/watch/')) return await watchRoute(url, res);
    if (req.method === 'POST' && url.pathname === '/auth/send-code') return await sendCode(req, res);
    if (req.method === 'POST' && url.pathname === '/auth/confirm-code') return await confirmCode(req, res);
    if (req.method === 'POST' && url.pathname === '/auth/reset-request') return await resetRequest(req, res);
    if (req.method === 'POST' && url.pathname === '/auth/reset-check') return await resetCheck(req, res);
    if (req.method === 'POST' && url.pathname === '/auth/reset-password') return await resetPassword(req, res);
    if (url.pathname.startsWith('/trakt/')) return await traktRoute(req, res, url);
    if (url.pathname === '/profile' || url.pathname.startsWith('/profile/')) return await profileRoute(req, res, url);
    if (url.pathname.startsWith('/admin/')) return await adminRoute(req, res, url);
    const avatar = /^\/avatars\/([A-Za-z0-9_-]{1,128})\.webp$/.exec(url.pathname);
    if (req.method === 'GET' && avatar) return avatarRoute(res, avatar[1]);
    const map = /^\/map\/anilist\/(\d{1,9})$/.exec(url.pathname);
    if (req.method === 'GET' && map) {
      // Public: read-only public data; on-device accounts track anime too.
      const m = anime.lookup(Number(map[1]));
      return m
        ? send(res, 200, m, { 'Cache-Control': 'public, max-age=86400' })
        : send(res, 404, { error: 'No TVDB match.' });
    }
    if (req.method === 'GET' && url.pathname === '/health') {
      return send(res, 200, {
        ok: true, codes: codesReady, trakt: Boolean(trakt), anime: anime.size(), ...store.stats(),
      });
    }
    send(res, 404, { error: 'Not found.' });
  } catch (e) {
    const known = e instanceof HttpError || e instanceof TraktError;
    if (!known) console.error(e); // never includes tokens: they aren't in errors
    send(res, known ? e.status : 500, { error: known ? e.message : 'Server error.' });
  }
});

// Hourly upkeep: check artwork for dead files, drop long-expired responses.
async function upkeep() {
  try {
    const r = await checkImages(store, async (u) =>
      (await fetch(u, { method: 'HEAD', signal: AbortSignal.timeout(10_000) })).status);
    const purged = store.purge(Date.now()) + appeals.purge();
    try {
      const n = await anime.refresh();
      if (n) console.log('anime map refreshed', n);
    } catch (e) {
      console.error('anime map refresh failed', e.message);
    }
    if (r.checked || purged) console.log('upkeep', { ...r, purged });
  } catch (e) {
    console.error('upkeep failed', e);
  }
}

server.listen(PORT, '127.0.0.1', () => {
  console.log(`nextcue-api on 127.0.0.1:${PORT}, codes ${codesReady ? 'on' : 'off'}`);
  setTimeout(upkeep, 60_000);
  setInterval(upkeep, 60 * 60 * 1000).unref();
});

