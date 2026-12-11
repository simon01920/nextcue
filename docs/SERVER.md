# NextCue API server

`server/` runs on the VPS at `https://api.nextcue.cc` (DNS-only A record in
Cloudflare → VPS, nginx + Let's Encrypt in front, Node on 127.0.0.1:8090).
nginx also serves the website `https://nextcue.cc` from `server/web/`
(the password-reset page) and proxies its `/auth/` calls to the same Node
process.

| Endpoint | What it does |
|---|---|
| `GET /tvdb/v4/<path>` | TheTVDB proxy. The server holds the key and the login token. Only the paths the app uses are allowed. |
| `POST /auth/send-code` | Emails the signed-in user a 6-digit code (branded HTML email). |
| `POST /auth/confirm-code` | `{code}` → marks the Firebase account's email verified. |
| `POST /auth/reset-request` | `{email}` → emails a link to `nextcue.cc/reset#<uid>.<token>`. Same answer whether or not the account exists. |
| `POST /auth/reset-check` | `{uid, token}` → the account's email while the link is valid. |
| `POST /auth/reset-password` | `{uid, token, password}` → checks the app's password rules, sets the password, marks the email verified, signs out every device. |
| `GET /health` | Status and cache stats. |

The code endpoints take the caller's Firebase ID token (`Authorization:
Bearer`). Reset links carry a 256-bit token in the URL fragment (never sent
to a server log); only its hash is stored, it works once and expires in an
hour. Reset emails share the code limits (once a minute, 10 a day).

## Cache (SQLite, `/var/lib/nextcue/nextcue.db`)

- Every TVDB response is stored with an expiry: search 12 h, filters 6 h,
  artworks 7 days, everything else 1 day. Users are served from the
  database. TVDB is only called when an entry has expired.
- If TVDB is down, an expired copy is served (`X-Cache: STALE`). Copies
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

The code endpoints answer 503 until both of the last two exist, and the app
then sends Firebase's link email instead. To add one:

```bash
sudo install -m 0400 /dev/stdin /etc/credstore/nextcue.smtp_pass <<< 'PASSWORD'
sudo systemctl restart nextcue-api
```

The service account file goes the same way: `scp` it to the VPS first, then
`sudo install -m 0400 key.json /etc/credstore/nextcue.firebase_service_account`.

Non-secret settings are in `/etc/nextcue/api.env` (from `server/deploy/api.env`).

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
