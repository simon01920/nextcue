
## Email links (verify address)

Password reset no longer uses Firebase's email: the NextCue API server sends
its own (see [SERVER.md](SERVER.md)) with a link to `nextcue.cc/reset`.

Firebase's emails embed the project's original browser API key. That key
was revoked when the keys were rotated, so Firebase's own link page
(`<project>.firebaseapp.com/__/auth/action`) answers every link with
"expired or already used". The app therefore completes links itself:
`AuthController.handleEmailLink` reads `?mode=...&oobCode=...` at startup,
confirms the address with the app's own key.

One-time console step, or the emails keep pointing at Firebase's page:

1. Firebase console -> Authentication -> Templates -> Email address
   verification -> edit (pencil) -> "Customize action URL".
2. Enter the address the web app runs at. For local testing
   `http://localhost:8099` (run with `--web-port 8099`); later the live
   site, e.g. `https://nextcue.cc`. The setting is shared by all templates.
3. The domain must be listed under Authentication -> Settings -> Authorized
   domains (localhost already is).

## Verification emails with a 6-digit code

New email/password accounts confirm their address with a code (`123-456`)
in a branded email sent by the NextCue API server on the VPS, not Cloud
Functions, so the project stays on the free Spark plan. See
[SERVER.md](SERVER.md). Until the server has its SMTP password and service
account, it answers 503 and the app sends Firebase's link email instead.
