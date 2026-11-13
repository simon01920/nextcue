
## Email links (verify address, reset password)

Firebase's emails embed the project's original browser API key. That key
was revoked when the keys were rotated, so Firebase's own link page
(`<project>.firebaseapp.com/__/auth/action`) answers every link with
"expired or already used". The app therefore completes links itself:
`AuthController.handleEmailLink` reads `?mode=...&oobCode=...` at startup,
confirms the address (or opens the new-password screen) with the app's own
key.

One-time console step, or the emails keep pointing at Firebase's page:

1. Firebase console -> Authentication -> Templates -> Email address
   verification -> edit (pencil) -> "Customize action URL".
2. Enter the address the web app runs at. For local testing
   `http://localhost:8099` (run with `--web-port 8099`); later the live
   site, e.g. `https://nextcue.cc`. The setting is shared by all templates.
3. The domain must be listed under Authentication -> Settings -> Authorized
   domains (localhost already is).

## Backup: verification emails with a 6-digit code

Off by default. Build with `--dart-define=EMAIL_CODES=true` (or
`EMAIL_CODES=true` in `.env`) after deploying the functions below.


New email/password accounts confirm their address with a code (`123-456`)
sent in a branded email. Two Cloud Functions in `functions/` do it:
`sendVerificationCode` and `confirmVerificationCode` (region `europe-west1`).
Codes are stored hashed in `emailCodes/{uid}` (clients have no access), last
15 minutes, allow 5 tries, and can be re-sent once a minute, 10 a day.
The email's button opens `<APP_URL>/#/verify-email?code=…`, which fills the
code in and confirms it.


One-time setup:

1. Cloud Functions need the Blaze (pay-as-you-go) plan: Firebase console →
   Upgrade. The free allowance covers this use many times over.
2. Pick any email provider with SMTP (Brevo, Resend, Mailgun, or Gmail with
   an app password) and copy `functions/.env.example` to `functions/.env`
   with its host, port, login and the From address.
3. Store the SMTP password as a secret, then deploy:

```bash
npx -y firebase-tools@latest functions:secrets:set SMTP_PASS --project nextcue-5085d
```

```bash
npx -y firebase-tools@latest deploy --only functions --project nextcue-5085d
```

Tests: `npm test` in `functions/`. Email preview: see `functions/email.js`.
