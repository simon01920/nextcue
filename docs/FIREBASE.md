
## Verification emails (6-digit code)

New email/password accounts confirm their address with a code (`123-456`)
sent in a branded email. Two Cloud Functions in `functions/` do it:
`sendVerificationCode` and `confirmVerificationCode` (region `europe-west1`).
Codes are stored hashed in `emailCodes/{uid}` (clients have no access), last
15 minutes, allow 5 tries, and can be re-sent once a minute, 10 a day.
The email's button opens `<APP_URL>/#/verify-email?code=…`, which fills the
code in and confirms it.

Until the functions are deployed the app falls back to Firebase's own
link email automatically.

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
