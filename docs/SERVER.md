# NextCue API server

`server/` runs on the VPS at `https://api.nextcue.cc` (DNS-only A record in
Cloudflare → VPS, nginx + Let's Encrypt in front, Node on 127.0.0.1:8090).
nginx also serves the website `https://nextcue.cc` from `server/web/`
(the password-reset page) and proxies its `/auth/` calls to the same Node
process.

| Endpoint | What it does |
|---|---|
| `GET /tvdb/v4/<path>` | TheTVDB proxy. The server holds the key and the login token. Only the paths the app uses are allowed. |
| `GET /watch/offers?country=SK&type=SHOW&q=<title>` | Where to watch a title (`type`: `SHOW` or `MOVIE`), from JustWatch. JustWatch refuses browsers on other sites, so the app asks here. Only this query and the next are possible; clients never send GraphQL. |
| `GET /watch/services?country=SK` | The country's streaming services, from JustWatch. |
| `POST /auth/send-code` | Emails the signed-in user a 6-digit code (branded HTML email). |
| `POST /auth/confirm-code` | `{code}` → marks the Firebase account's email verified. |
| `POST /auth/reset-request` | `{email}` → emails a link to `nextcue.cc/reset#<uid>.<token>`. Same answer whether or not the account exists. |
| `POST /auth/reset-check` | `{uid, token}` → the account's email while the link is valid. |
| `POST /auth/reset-password` | `{uid, token, password}` → checks the app's password rules, sets the password, marks the email verified, signs out every device. |
| `POST /trakt/connect` | `{code, codeVerifier, redirectUri}` from the app's PKCE sign-in → stores the user's Trakt tokens, returns `{accessToken, expiresAt, username}`. |
| `POST /trakt/device/start`, `POST /trakt/device/poll` | Device-code sign-in (desktop); poll returns the same as connect, or `{state}` (`pending`, `slow_down`, `denied`, `expired`, `used`, `invalid`). |
| `GET /trakt/token` | A current access token for the signed-in user, refreshed first when under 24 h remain (one refresh at a time per user: Trakt refresh tokens are single-use). 404 when not connected. |
| `POST /trakt/disconnect` | Revokes at Trakt and deletes the stored tokens. |
| `GET /map/anilist/<id>` | AniList id → `{tvdbId, season, episodeOffset}` from the public [Fribb anime-lists](https://github.com/Fribb/anime-lists) dataset, refreshed weekly by the hourly upkeep. Public (read-only public data). |
| `GET /health` | Status and cache stats. |

The code endpoints take the caller's Firebase ID token (`Authorization:
Bearer`). Reset links carry a 256-bit token in the URL fragment (never sent
to a server log); only its hash is stored, it works once and expires in an
hour. Reset emails share the code limits (once a minute, 10 a day).

## Profile pictures

`POST /profile/avatar` decodes the upload, checks it, re-encodes it to a
256 px WebP without metadata and stores it. The check (`moderation.js`) is a
vision model on Cloudflare Workers AI, so no model runs on this server.

- **Rules**: refused are nudity and sexual content, gore, self-harm, hate and
  extremist symbols. Swimwear, horror posters and villains are fine. The
  user can ask for a manual review (`/admin/appeals`), except for pictures
  that show a minor in a sexual way: those are not kept at all.
- **Cost**: free up to 10,000 neurons a day, about 1,000 pictures. On the
  Workers Free plan more is refused, never billed; users then see "try again
  later". 20 uploads a day per person.
- **Privacy**: only the picture is sent. Workers AI doesn't keep it or train
  on it.
- **Down or not set up**: 503, and no unchecked picture is published.
- **Known gap**: rare emblems can pass (the Klan's blood drop cross did in
  testing; Nazi, SS, ISIS and Soviet ones were caught).

Setup: `CLOUDFLARE_ACCOUNT_ID` in `/etc/nextcue/api.env` and an API token with
only the *Workers AI* permission as `nextcue.cloudflare_ai_token` (below).

## Cache (SQLite, `/var/lib/nextcue/nextcue.db`)

- Every TVDB response is stored with an expiry: search 12 h, filters 6 h,
  artworks 7 days, everything else 1 day. Users are served from the
  database. TVDB is only called when an entry has expired.
- JustWatch answers are kept the same way: offers 1 day, services 7 days.
- If TVDB or JustWatch is down, an expired copy is served (`X-Cache: STALE`). Copies
  expired for over 30 days are purged.
- Each artwork URL found in a response is recorded. Every hour the server
  HEAD-checks up to 200 URLs not checked in 7 days. A 404/410 marks the file
  dead and deletes every cached response that links to it, so the next
  request fetches current artwork. Network errors never count as dead.
- Pending codes are stored hashed (sha256 of uid:code). They last 15
  minutes, allow 5 tries, and can be re-sent once a minute, 10 a day.

## Secrets

The secrets are systemd credentials in `/etc/credstore/` (root, 0400),
loaded with `ImportCredential=nextcue.*`. They are never in git or in the
app.

| File | Needed for |
|---|---|
| `nextcue.tvdb_api_key` | the TVDB proxy (required) |
| `nextcue.smtp_pass` | sending code emails (Spacemail login `info@nextcue.cc`; mail is sent from its alias `noreply@`) |
| `nextcue.firebase_service_account` | marking accounts verified (service account JSON) |
| `nextcue.trakt_token_key` | encrypting users' Trakt tokens at rest (AES-256-GCM; 32 random bytes, base64) |
| `nextcue.cloudflare_ai_token` | checking profile pictures (API token, *Workers AI* permission only) |
| `nextcue.trakt_client_secret` | optional; only if Trakt's device flow turns out to need it (PKCE doesn't) |

The code endpoints answer 503 until `smtp_pass` and `firebase_service_account` exist, and the app
then sends Firebase's link email instead. To add one:

```bash
sudo install -m 0400 /dev/stdin /etc/credstore/nextcue.smtp_pass <<< 'PASSWORD'
sudo systemctl restart nextcue-api
```

The service account file goes the same way: `scp` it to the VPS first, then
`sudo install -m 0400 key.json /etc/credstore/nextcue.firebase_service_account`.

Non-secret settings are in `/etc/nextcue/api.env` (from `server/deploy/api.env`).

## Trakt tokens

Users connect Trakt once and every device they sign in on uses it (plan:
[TRAKT_PLAN.md](TRAKT_PLAN.md)). The server keeps their tokens in the
`trakt_tokens` table, AES-256-GCM encrypted with `nextcue.trakt_token_key`.
Tokens are never logged, and they are deleted on disconnect. Devices call
api.trakt.tv themselves with the access token from `GET /trakt/token`.

Trakt stays off (`/trakt/*` answers 503, `/health` shows `"trakt":false`)
until `TRAKT_CLIENT_ID` is set in `/etc/nextcue/api.env` and the key exists.
To create the key once:

```bash
openssl rand -base64 32 | sudo install -m 0400 /dev/stdin /etc/credstore/nextcue.trakt_token_key
```

Losing the key disconnects everyone (their tokens can't be read), so don't
regenerate it.

## Deploy / update

```bash
tar czf - --exclude=node_modules server | ssh faraon 'sudo tar xzf - -C /opt/nextcue-api --no-same-owner && cd /opt/nextcue-api/server && sudo npm ci --omit=dev && sudo systemctl restart nextcue-api'
```

First install: copy `server/deploy/nextcue-api.service` to
`/etc/systemd/system/`, `api.env` to `/etc/nextcue/`, and
`nginx-api.nextcue.cc` and `nginx-nextcue.cc` to `/etc/nginx/sites-available/`
(as `api.nextcue.cc` and `nextcue.cc`, symlinked into `sites-enabled`). Then
run `certbot --nginx -d api.nextcue.cc -d nextcue.cc`.

Logs: `journalctl -u nextcue-api -f`. Tests: `npm test` in `server/`.
Local run: `TVDB_API_KEY=... DB_FILE=dev.db npm start`, then build the app
with `--dart-define=NEXTCUE_API=http://localhost:8090`.
