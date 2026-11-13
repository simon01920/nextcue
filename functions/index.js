// Email verification by code (see docs/FIREBASE.md "Verification emails").
//
//   sendVerificationCode()            emails the signed-in user a 6-digit code
//   confirmVerificationCode({code})   marks the account's email verified
//
// Codes live hashed in Firestore at emailCodes/{uid}; firestore.rules deny
// clients any access to that collection.
const path = require('node:path');
const { onCall, HttpsError } = require('firebase-functions/v2/https');
const { defineSecret, defineString } = require('firebase-functions/params');
const admin = require('firebase-admin');
const nodemailer = require('nodemailer');

const v = require('./verify');
const { verificationEmail } = require('./email');

admin.initializeApp();

// Any SMTP provider works (Brevo, Resend, Mailgun, Gmail with an app
// password...). Set with `firebase functions:secrets:set SMTP_PASS` and
// functions/.env (see functions/.env.example).
const SMTP_PASS = defineSecret('SMTP_PASS');
const SMTP_HOST = defineString('SMTP_HOST');
const SMTP_PORT = defineString('SMTP_PORT', { default: '587' });
const SMTP_USER = defineString('SMTP_USER');
const MAIL_FROM = defineString('MAIL_FROM'); // e.g. NextCue <hello@your-domain>
const APP_URL = defineString('APP_URL', { default: 'https://nextcue-5085d.web.app' });

const REGION = 'europe-west1';
const codes = () => admin.firestore().collection('emailCodes');

function requireUser(request) {
  if (!request.auth) throw new HttpsError('unauthenticated', 'Sign in first.');
  return request.auth.uid;
}

exports.sendVerificationCode = onCall(
  { region: REGION, secrets: [SMTP_PASS], maxInstances: 5 },
  async (request) => {
    const uid = requireUser(request);
    const user = await admin.auth().getUser(uid);
    if (!user.email) throw new HttpsError('failed-precondition', 'This account has no email address.');
    if (user.emailVerified) return { alreadyVerified: true };

    const now = Date.now();
    const ref = codes().doc(uid);
    const code = v.generateCode();
    // Transaction: two quick taps must not both pass the resend check.
    await admin.firestore().runTransaction(async (tx) => {
      const previous = (await tx.get(ref)).data();
      const blocked = v.sendBlocked(previous, now);
      if (blocked) throw new HttpsError('resource-exhausted', blocked);
      tx.set(ref, v.newRecord(uid, code, previous, now));
    });

    const mail = verificationEmail({
      name: user.displayName,
      code,
      appUrl: APP_URL.value(),
      minutes: v.CODE_TTL_MS / 60000,
    });
    const port = Number(SMTP_PORT.value());
    try {
      await nodemailer
        .createTransport({
          host: SMTP_HOST.value(),
          port,
          secure: port === 465,
          auth: { user: SMTP_USER.value(), pass: SMTP_PASS.value() },
        })
        .sendMail({
          from: MAIL_FROM.value(),
          to: user.email,
          subject: mail.subject,
          text: mail.text,
          html: mail.html,
          attachments: [{
            filename: 'nextcue.png',
            path: path.join(__dirname, 'assets', 'logo.png'),
            cid: 'logo',
          }],
        });
    } catch (e) {
      console.error('verification email failed', e);
      await ref.delete(); // don't make the user wait out a code that never arrived
      throw new HttpsError('unavailable', "We couldn't send the email. Try again in a moment.");
    }
    return { sent: true, expiresInMinutes: v.CODE_TTL_MS / 60000 };
  },
);

exports.confirmVerificationCode = onCall(
  { region: REGION, maxInstances: 5 },
  async (request) => {
    const uid = requireUser(request);
    const ref = codes().doc(uid);
    const now = Date.now();
    const result = await admin.firestore().runTransaction(async (tx) => {
      const record = (await tx.get(ref)).data();
      const r = v.checkCode(uid, record, request.data?.code, now);
      if (r.ok) tx.delete(ref);
      else if (r.burn) tx.update(ref, { attempts: admin.firestore.FieldValue.increment(1) });
      return r;
    });
    if (!result.ok) throw new HttpsError('invalid-argument', result.message);
    await admin.auth().updateUser(uid, { emailVerified: true });
    return { verified: true };
  },
);
