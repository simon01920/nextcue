// NextCue API on the VPS (see docs/SERVER.md).
//
//   GET  /tvdb/v4/<path>?...   TheTVDB proxy: the API key stays on the
//                              server; responses come from the SQLite cache
//                              until they expire (stale copy if TVDB is down)
//   POST /auth/send-code       emails the signed-in user a 6-digit code
//   POST /auth/confirm-code    {code} -> marks the Firebase account verified
//   GET  /health               status + cache stats
//
// Auth endpoints take the caller's Firebase ID token as `Authorization:
// Bearer ...`. Secrets come from systemd credentials (ImportCredential=
// nextcue.*), or from environment variables when run locally.
const fs = require('node:fs');
const http = require('node:http');
const path = require('node:path');

const admin = require('firebase-admin');
const nodemailer = require('nodemailer');

const { openStore, checkImages, ttlFor } = require('./cache');
const { tvdbClient, ALLOWED } = require('./tvdb');
const v = require('./verify');
const { verificationEmail } = require('./email');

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

// --- TVDB proxy -----------------------------------------------------------

const inFlight = new Map();

async function tvdbRoute(url, res) {
  const tvdbPath = url.pathname.slice('/tvdb/v4'.length);
  if (!ALLOWED.test(tvdbPath)) return send(res, 404, { error: 'Unknown endpoint.' });
  url.searchParams.sort(); // one cache entry regardless of parameter order
  const key = tvdbPath + (url.search || '');
  const cached = store.get(key);
  if (cached?.fresh) return send(res, 200, cached.body, { 'X-Cache': 'HIT', 'Cache-Control': 'public, max-age=300' });

  let job = inFlight.get(key);
  if (!job) {
    job = tvdb.get(key).finally(() => inFlight.delete(key));
    inFlight.set(key, job);
  }
  try {
    const r = await job;
    if (r.status === 200) {
      store.put(key, r.body, ttlFor(tvdbPath));
      return send(res, 200, r.body, { 'X-Cache': 'MISS', 'Cache-Control': 'public, max-age=300' });
    }
    if (r.status === 404) return send(res, 404, r.body);
    throw new Error(`TVDB HTTP ${r.status}`);
  } catch (e) {
    if (cached) return send(res, 200, cached.body, { 'X-Cache': 'STALE' });
    console.error('tvdb', key, e.message);
    return send(res, 502, { error: 'TheTVDB is not reachable right now.' });
  }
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
    await mailer.sendMail({
      from: process.env.MAIL_FROM,
      to: user.email,
      subject: mail.subject,
      text: mail.text,
      html: mail.html,
      attachments: [{ filename: 'nextcue.png', path: path.join(__dirname, 'assets', 'logo.png'), cid: 'logo' }],
    });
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

// --- server ---------------------------------------------------------------

const server = http.createServer(async (req, res) => {
  const url = new URL(req.url, 'http://localhost');
  try {
    if (req.method === 'OPTIONS') {
      return send(res, 204, '', {
        'Access-Control-Allow-Methods': 'GET, POST',
        'Access-Control-Allow-Headers': 'Authorization, Content-Type',
        'Access-Control-Max-Age': '86400',
      });
    }
    if (req.method === 'GET' && url.pathname.startsWith('/tvdb/v4/')) return await tvdbRoute(url, res);
    if (req.method === 'POST' && url.pathname === '/auth/send-code') return await sendCode(req, res);
    if (req.method === 'POST' && url.pathname === '/auth/confirm-code') return await confirmCode(req, res);
    if (req.method === 'GET' && url.pathname === '/health') {
      return send(res, 200, { ok: true, codes: codesReady, ...store.stats() });
    }
    send(res, 404, { error: 'Not found.' });
  } catch (e) {
    if (!(e instanceof HttpError)) console.error(e);
    send(res, e.status || 500, { error: e instanceof HttpError ? e.message : 'Server error.' });
  }
});

// Hourly upkeep: check artwork for dead files, drop long-expired responses.
async function upkeep() {
  try {
    const r = await checkImages(store, async (u) =>
      (await fetch(u, { method: 'HEAD', signal: AbortSignal.timeout(10_000) })).status);
    const purged = store.purge(Date.now());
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

