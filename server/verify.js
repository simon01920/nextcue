// Pure rules for email verification codes (no Firebase imports, so they are
// unit-tested with plain `node --test`).
const crypto = require('node:crypto');

const CODE_LENGTH = 6;
const CODE_TTL_MS = 15 * 60 * 1000;
const RESEND_WAIT_MS = 60 * 1000;
const MAX_ATTEMPTS = 5;
const MAX_SENDS_PER_DAY = 10;

/** 6 random digits from a CSPRNG, leading zeros kept. */
function generateCode() {
  return String(crypto.randomInt(0, 10 ** CODE_LENGTH)).padStart(CODE_LENGTH, '0');
}

/** "123456" -> "123-456" (how it is shown and typed). */
function formatCode(code) {
  return `${code.slice(0, 3)}-${code.slice(3)}`;
}

/** Digits only, so "123-456", "123 456" and "123456" are the same. */
function normalizeCode(input) {
  return String(input ?? '').replace(/\D/g, '');
}

/** Stored instead of the code itself; bound to the account. */
function hashCode(uid, code) {
  return crypto.createHash('sha256').update(`${uid}:${code}`).digest('hex');
}

/**
 * May a new code be sent? `record` is the stored doc (or undefined).
 * Returns null when allowed, else a message for the user.
 */
function sendBlocked(record, now) {
  if (!record) return null;
  if (now - record.sentAt < RESEND_WAIT_MS) {
    const s = Math.ceil((RESEND_WAIT_MS - (now - record.sentAt)) / 1000);
    return `Wait ${s} seconds before asking for another code.`;
  }
  const sameDay = now - (record.dayStart ?? 0) < 24 * 60 * 60 * 1000;
  if (sameDay && (record.sendsToday ?? 0) >= MAX_SENDS_PER_DAY) {
    return 'Too many codes requested today. Try again tomorrow.';
  }
  return null;
}

/** The doc to store for a freshly sent code. */
function newRecord(uid, code, previous, now) {
  const sameDay = previous && now - (previous.dayStart ?? 0) < 24 * 60 * 60 * 1000;
  return {
    hash: hashCode(uid, code),
    sentAt: now,
    expiresAt: now + CODE_TTL_MS,
    attempts: 0,
    dayStart: sameDay ? previous.dayStart : now,
    sendsToday: sameDay ? (previous.sendsToday ?? 0) + 1 : 1,
  };
}

/**
 * Judges one attempt. Returns { ok: true } or { ok: false, message, burn }
 * where `burn` means the attempt counts against the limit.
 */
function checkCode(uid, record, input, now) {
  const code = normalizeCode(input);
  if (!record || !record.hash) {
    return { ok: false, message: 'Ask for a new code first.', burn: false };
  }
  if (now > record.expiresAt) {
    return { ok: false, message: 'That code has expired. Ask for a new one.', burn: false };
  }
  if (record.attempts >= MAX_ATTEMPTS) {
    return { ok: false, message: 'Too many wrong tries. Ask for a new code.', burn: false };
  }
  if (code.length !== CODE_LENGTH) {
    return { ok: false, message: `Enter all ${CODE_LENGTH} digits.`, burn: false };
  }
  const a = Buffer.from(hashCode(uid, code));
  const b = Buffer.from(record.hash);
  if (a.length !== b.length || !crypto.timingSafeEqual(a, b)) {
    const left = MAX_ATTEMPTS - record.attempts - 1;
    return {
      ok: false,
      burn: true,
      message: left > 0
        ? `That code isn't right. ${left} ${left === 1 ? 'try' : 'tries'} left.`
        : 'Too many wrong tries. Ask for a new code.',
    };
  }
  return { ok: true };
}

// --- password reset links ---------------------------------------------------
// The link carries a 256-bit random token (too long to guess, so no attempt
// counter); only its hash is stored. Sends share the code limits above.

const RESET_TTL_MS = 60 * 60 * 1000;

const newResetToken = () => crypto.randomBytes(32).toString('base64url');

/** The record for a freshly sent reset link (valid for an hour). */
function newResetRecord(uid, token, previous, now) {
  return { ...newRecord(uid, token, previous, now), expiresAt: now + RESET_TTL_MS };
}

/** null when [token] is the live link for [uid], else a message. */
function resetProblem(uid, record, token, now) {
  const dead = 'This link is no longer valid. Ask for a new one in the app.';
  if (!record?.hash || typeof token !== 'string' || !token) return dead;
  if (now > record.expiresAt) return 'This link has expired. Ask for a new one in the app.';
  const a = Buffer.from(hashCode(uid, token));
  const b = Buffer.from(record.hash);
  return a.length === b.length && crypto.timingSafeEqual(a, b) ? null : dead;
}

module.exports = {
  CODE_LENGTH, CODE_TTL_MS, RESEND_WAIT_MS, MAX_ATTEMPTS, MAX_SENDS_PER_DAY, RESET_TTL_MS,
  generateCode, formatCode, normalizeCode, hashCode, sendBlocked, newRecord, checkCode,
  newResetToken, newResetRecord, resetProblem,
};
