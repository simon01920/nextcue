# Trakt.tv integration: build plan

Status: **approved, ready to build** (decisions below were made by the owner on
2026-12-11). An implementing agent should read this whole file, then follow
the [build prompt](#12-build-prompt) at the end, phase by phase.

## 1. Goal

NextCue will not run its own community (posts, comments, reactions at scale)
or the infrastructure for it. Instead:

- **Community comes from Trakt.** Everyone can read Trakt comments and
  reviews on shows, movies and episodes. Writing comments, replies and likes
  requires a connected Trakt account.
- **Tracking can sync with Trakt.** A user who connects Trakt keeps their
  watch history, ratings and watchlist in step with Trakt, and with every
  other app that syncs to Trakt (Kodi, Plex scrobblers, Infuse, ...).
- **Nothing changes for users who don't connect.** The app keeps working
  exactly as today (TVDB catalogue, local-first state, Firestore sync).

TVDB (through `api.nextcue.cc`) stays the catalogue and artwork source.
AniList stays a discovery source for anime only. Trakt adds the community,
real trending lists and the user sync.

## 2. Decisions

| # | Question | Decision |
|---|---|---|
| 1 | How users connect | In-app sign-in page with **OAuth + PKCE** (one package, e.g. `flutter_web_auth_2`), return link `nextcue://trakt` on phones and `https://nextcue.cc/trakt.html` on web. **Device code** flow as the fallback on desktop. |
| 2 | Token scope | **Connect once for all devices.** The NextCue API server (`api.nextcue.cc`) holds the user's Trakt tokens, refreshes them, and hands a current access token to each signed-in device. |
| 3 | First connect when both sides have data | **Merge both ways.** |
| 4 | Ratings scale | **Half-stars** in the app (0.5 to 5), stored as 1 to 10, exactly Trakt's scale. Existing ratings are doubled once. |
| 5 | What syncs by default | **On:** watch history, ratings, watchlist; "Stopped" maps to Trakt "dropped" if the Phase 0 check passes. **Off:** favorites. Every category can be switched in Settings. |
| 6 | AniList titles | The **server maps AniList ids to TVDB** with a public anime mapping list; titles already tracked under AniList ids are converted once. |
| 7 | Community screens | Comments readable by everyone, writing only when connected. Emoji reactions stay private to NextCue. **Groups are hidden** (Trakt has none). **Following becomes the user's Trakt follows.** |
| 8 | Ads / paid tier | Not decided. Keep `ADS=false` until Phase 0 confirms Trakt's terms for ad-supported apps. |

## 3. Trakt API facts this plan relies on

Checked against Trakt's current API documentation (github.com/trakt/trakt-api)
in December 2026.

- Base URL `https://api.trakt.tv`; headers `trakt-api-version: 2`,
  `trakt-api-key: <client id>`, plus `Authorization: Bearer <token>` when
  signed in. Authorize page: `https://auth.trakt.tv/oauth/authorize`.
- **PKCE** is supported (S256 only) and recommended; the client secret is
  deprecated for user sign-in and "should only be used server to server".
  `POST /oauth/token` takes `code` + `code_verifier`.
- **Access tokens last 7 days. Refresh tokens are single-use**: every refresh
  returns a new refresh token, and the old one stops working. (This is why
  one place, the server, must own refreshing.)
- Device flow: `POST /oauth/device/code`, then poll `POST /oauth/device/token`
  at the given interval (400 pending, 404 invalid, 409 used, 410 expired,
  418 denied, 429 too fast).
- **Rate limits** (Standard apps): writes (POST/PUT/DELETE) 1 per second per
  user; reads 500 per 5 minutes per user when authenticated, or per
  client id + public IP when not. A 429 usually carries `Retry-After`.
- **Account limits**: free accounts have caps (for example watchlist size).
  Going over returns **HTTP 420** (body may be empty). Read the real limits
  from `GET /users/settings`; never hardcode them; don't auto-retry a 420.
- **External ids**: sync endpoints accept episodes by `ids.tvdb` (the TVDB
  *episode* id), shows by `ids.tvdb`, movies by `ids.imdb`/`ids.tmdb`.
  `GET /search/tvdb/:id?type=show|episode` looks an item up by TVDB id.
- **Comments**: public reads (`/shows/:id/comments/:sort`,
  `/shows/:id/seasons/:s/episodes/:e/comments/:sort`, `/movies/:id/comments/:sort`,
  `/comments/:id/replies`); `POST /comments`, `POST /comments/:id/replies`,
  `POST|DELETE /comments/:id/like` need OAuth. Rules the app must show and
  enforce: at least **5 words**, **English only**, mark **spoilers**,
  200+ words becomes a review automatically, and **no app-specific text**
  ("via NextCue", hashtags), or Trakt can blacklist the app from commenting.
- `GET /sync/last_activities` returns per-category timestamps; use it to
  decide what to pull.

**Phase 0 results (2026-12-11):**

- **CORS: passes.** Preflights to `/shows/trending`, `/oauth/token` and
  `/sync/history` from `Origin: https://nextcue.cc` answer 204 with
  `Access-Control-Allow-Origin: *`, allowed headers `content-type,
  authorization, trakt-api-key, trakt-api-version`, and methods
  GET/PUT/POST/DELETE/PATCH. `Retry-After` and `X-Ratelimit` are exposed.
- **Favorites and dropped: the routes exist.** `GET|POST /sync/favorites`
  and `GET|POST /users/hidden/dropped` reject a fake API key with 403, while
  an unknown path gives 404. Their exact behaviour and the free-account
  favorites cap still need a real client id to confirm (Phase 7).
- **Ads / paid-tier terms and attribution rules: not verified.** trakt.tv's
  terms and the API docs sit behind a bot check the agent must not bypass.
  Ads stay off (`ADS` unset) until the owner reads the terms.
- **App registration: pending (owner).** No `TRAKT_CLIENT_ID` yet in `.env`
  or `api.env`. Phases 1-6 can be built and unit-tested without it; nothing
  is verified against a real Trakt account until it exists.

## 4. Where things are in the codebase today

- `lib/state/app_state.dart`: local-first state. Persisted keys (also synced
  to Firestore via `lib/services/cloud_sync.dart`): `watched`, `watchedAt`,
  `lastWatched`, `favorites`, `ratings` (1 to 5, keyed by episode id *or*
  title id), `reactions` (also holds title survey answers as
  `<titleId>#<question>`), `devices`, `favChars`, `statuses`
  (`watching | planToWatch | stopped | completed`), `posters`, `banners`,
  `themeMode`. User mutators go through `_mutate`; Firestore merges go
  through `_pullCloud`.
- Ids: `series-<tvdbId>`, `movie-<tvdbId>`, episodes
  `series-<tvdbId>:<season>:<number>` (TVDB default order). AniList titles:
  `series-al-<n>` / `movie-al-<n>` (only from the "Top for you" rail and the
  demo account).
- `lib/models/models.dart`: `EpisodeRef` has **no TVDB episode id yet**;
  `MediaTitle` has `imdbId` (from TVDB `remoteIds`). `Comment`, `GroupInfo`,
  `Person`, `StatCard` exist for the placeholder screens.
- `lib/data/repository.dart` + `lib/data/tvdb_repository.dart`:
  `comments()`, `groups()`, `following()`, `profile()`, `statTable()` are
  stubs. `trending()` uses TVDB `/series/filter` sorted by score (not real
  trending). `topForYou()` is AniList trending.
- Screens that change: `comments_screen.dart`, `episode_detail_screen.dart`
  (comments section, star rating at ~line 409), `title_detail_screen.dart`
  (title rating at ~line 871), `following_screen.dart`, `profile_screen.dart`,
  `explore_screen.dart`, `shows_screen.dart` (Upcoming), `settings_screen.dart`.
- Shared helpers to reuse: `ApiCache` (TTL cache, stale fallback, in-flight
  merging), `RateLimiter` + `retryAfter()` (budgets, 429 cooldown),
  `AuthController` (Firebase account; `deleteAccount`).
- `server/`: Node 22, no framework, `node:sqlite` store (`cache.js`),
  Firebase ID token check (`caller()` in `server.js`), secrets as systemd
  credentials (`secret()`, docs/SERVER.md), nginx rate-limit zones in
  `server/deploy/nginx-api.nextcue.cc`.
- Many `lib/` files use CRLF line endings; keep whatever a file already uses.

## 5. Architecture

```
          Firestore (all NextCue fields, all devices)
               ▲
UI ──► AppState (device, source of truth)
               │ user actions ──► Trakt outbox ──► api.trakt.tv  (batched, ≤ 1 write/s)
               └◄── Trakt pull (last_activities → only changed categories)

api.nextcue.cc (VPS)
  /tvdb/v4/*        catalogue + artwork (exists)
  /trakt/*          token broker: connect, token, disconnect (new)
  /map/anilist/:id  AniList → TVDB id (new)
```

Rules that keep this correct:

1. **AppState stays the source of truth on each device.** Trakt is a mirror
   next to Firestore, not a replacement.
2. **TVDB ids stay canonical.** Trakt ids are a cached lookup, never stored as
   primary ids.
3. **Only user actions enter the Trakt outbox.** Changes that arrive from
   Firestore (another device) or from Trakt itself are applied locally and
   to Firestore, never pushed to Trakt. This prevents duplicate plays.
4. **Devices call Trakt directly** with the access token the server gives
   them. Proxying Trakt reads through our server would put every user into
   one IP-based budget; authenticated calls are budgeted per Trakt user
   anyway. The server only handles tokens and the AniList mapping.
5. Users who never connect Trakt still read comments (unauthenticated calls,
   each device in its own IP bucket).

## 6. Data mapping

| NextCue | Trakt | Direction | Notes |
|---|---|---|---|
| Watched episode + `watchedAt` | `sync/history` episodes by `ids.tvdb`, `watched_at` | both | Fallback to show `ids.tvdb` + season/number only when the episode has no TVDB id. |
| Movie watched (status `completed`) | `sync/history` movies by `ids.imdb` | both | TVDB movie → IMDb from `remoteIds`; Trakt movie → TVDB via TVDB `/search/remoteid/:imdb`. |
| `planToWatch` | watchlist | both | 420 → stop pushing watchlist, show the user's cap from `/users/settings`. |
| `watching`, `completed` (shows) | derived from progress | from Trakt | Pulled shows without a local status get one from their progress (same idea as auto-track). |
| `stopped` | dropped | both | Only if Phase 0 confirms the endpoint. |
| Rating (episode or title), 1 to 10 | `sync/ratings` 1 to 10 | both | Same scale after the half-star migration. |
| Favourites shelf | favorites | both, **off by default** | Only if Phase 0 confirms the endpoint. |
| Reactions, survey answers, device, favourite character, artwork overrides | none | NextCue only | Unchanged, Firestore-synced. |
| Comments, replies, likes | comments API | read for all, write when connected | Cache reads in `ApiCache` (~10 min); invalidate after posting. |
| Upcoming | `/calendars/my/shows/:start/:days` | from Trakt, when connected | Real air times; TVDB path stays for everyone else. |
| Trending rails | `/shows|movies/trending|popular|anticipated` | from Trakt, everyone | Items carry `ids.tvdb`, so `titleById('series-<tvdb>')` works directly. |
| Top for you | `/recommendations/shows` | from Trakt, when connected | AniList trending stays the fallback rail. |
| Profile stats | `/users/me/stats` | from Trakt, when connected | |
| Following | `/users/me/following`, followers | from Trakt, when connected | Groups screen hidden. |

**Ratings migration (decision 4):** the `ratings` map becomes 1 to 10. Add a
marker entry `"__scale": 10` inside the same map (no new Firestore key, so no
rules change). On load, a map without the marker is doubled once and the
marker added. UI: half-star control (0.5 steps) on episode and title pages.

**Removals:** an unwatch removes the episode from Trakt history
(`/sync/history/remove`). A pull that finds an item gone from Trakt removes it
locally unless a local change for that item is still in the outbox.

**Status of a show that is untracked:** remove from the watchlist; never
delete history.

## 7. Server additions (`server/`)

All new endpoints take the caller's Firebase ID token (`caller()`), like the
verification-code endpoints, and get their own nginx `limit_req` zone.

| Endpoint | Does |
|---|---|
| `POST /trakt/connect` `{code, codeVerifier, redirectUri}` | Exchanges the code at `POST /oauth/token` (PKCE), stores the tokens for this Firebase uid, returns `{accessToken, expiresAt, username}`. |
| `POST /trakt/device/start` | Starts the device flow, returns `{userCode, verificationUrl, interval, expiresIn, deviceCode}`. |
| `POST /trakt/device/poll` `{deviceCode}` | Polls once; on success stores tokens and returns the same as `/trakt/connect`; otherwise returns the pending/expired/denied state. |
| `GET /trakt/token` | Returns a valid access token for this uid, refreshing it first when it expires within 24 h. **Refreshes are single-flight per uid** (refresh tokens are single-use). 404 when not connected. |
| `POST /trakt/disconnect` | Revokes the token at Trakt (`/oauth/revoke`) and deletes the row. The app calls it before `deleteAccount`. |
| `GET /map/anilist/:id` | Returns `{tvdbId, season, episodeOffset}` or 404, from a public AniList→TVDB mapping list (e.g. the Fribb anime-lists dataset) cached in SQLite and refreshed weekly. |

Storage: a `trakt_tokens` table (`uid`, `access_token`, `refresh_token`,
`expires_at`, `username`, `updated_at`). Tokens are **encrypted at rest**
(AES-256-GCM with `node:crypto`, key from a new systemd credential
`nextcue.trakt_token_key`). Trakt client id goes in `api.env`
(`TRAKT_CLIENT_ID`); a client secret is not needed with PKCE (accept an
optional `nextcue.trakt_client_secret` credential only if Phase 0 shows the
device flow needs it). Never log tokens. Update `docs/SERVER.md`.

Tests in `server/test/` (node:test, like `cache.test.js`): encryption round
trip, single-flight refresh, connect/disconnect, mapping lookup.

## 8. App additions

Keep the existing layers; no new state framework.

- `lib/services/trakt_api.dart`: `TraktApi` (headers, `ApiCache` for public
  reads, `RateLimiter` for reads (~400 per 5 min) and writes (1 per second),
  401 → ask the server for a fresh token once, 420 → typed error,
  429 → `retryAfter()` cooldown). Client id from
  `--dart-define=TRAKT_CLIENT_ID` (`.env`, like the other keys).
- `lib/services/trakt_auth.dart`: PKCE sign-in via the new package, device
  flow on desktop, all token storage on the server (`/trakt/*`). Keeps the
  current access token in memory only.
- `lib/services/trakt_ids.dart`: TVDB ↔ Trakt lookups (shows, episodes,
  movies), cached permanently in `ApiCache`.
- `lib/services/trakt_sync.dart`: outbox (saved per uid in
  `SharedPreferences`; add and remove of the same item cancel out), flush
  every ~5 s as one POST per category, pull via `last_activities` + snapshots
  of changed categories, merge rules from section 6, per-category switches,
  last-sync time and last error for Settings.
- `AppState`: an optional sink (like `cloud`) that user-facing mutators call
  (`setWatched`, `setManyWatched`, `restoreWatched`, `rate`, `setStatus`,
  `toggleFavorite`), and an apply path for pulled Trakt data that marks
  Firestore dirty but never the outbox. `EpisodeRef` gains `tvdbId` (from the
  TVDB episodes payload `id`).
- `ContentRepository`: comments for title/episode, replies, post/reply/like,
  community rating, Trakt trending, recommendations, stats, following.
  `Comment` gains `id`, `spoiler`, `review`, `userRating`, `createdAt`.
- `web/trakt.html`: the web return page for the sign-in popup.
- Platform setup for `nextcue://trakt` (Android intent filter, iOS URL type).
- Settings → **Trakt** section: connect/disconnect, username, sync switches,
  last sync, "Sync now", 420 messages with the user's limits.
- Trakt attribution where Trakt data is shown (per Phase 0 findings).

## 9. Phases

Each phase ends with `flutter analyze` clean, tests green (except the known
golden/font failures listed in section 10), and one commit.

0. **Prerequisites and checks (S).** Owner registers the app at
   trakt.tv/oauth/applications with redirect URIs `nextcue://trakt`,
   `https://nextcue.cc/trakt.html`, `http://localhost:8080/trakt.html` (dev,
   run web with `--web-port 8080`) and the device-flow default, then puts
   `TRAKT_CLIENT_ID` in `.env` and `api.env`. Agent verifies: CORS from a
   browser origin, favorites endpoints, dropped endpoints, terms for ads/paid
   apps, attribution rules. **If a check fails, stop and report.**
1. **Server token broker (M).** Section 7 endpoints except the AniList map;
   tests; deploy notes.
2. **Trakt client + connect (M).** `TraktApi`, `TraktAuth`, Settings section,
   connect/disconnect on phone, web and desktop; account deletion calls
   `/trakt/disconnect` first.
3. **Id bridge (S).** `EpisodeRef.tvdbId`, `trakt_ids.dart`, tests for each
   direction including the IMDb fallback for movies.
4. **Read-only community (M).** Comments (Popular/Newest, replies) on
   episode, show and movie pages for everyone; spoilers blurred and revealed
   automatically once the user has watched that episode; Trakt community
   rating on title pages; Trakt trending/popular/anticipated rails replace
   the TVDB score list.
5. **Writing comments (M).** Composer with the 5-word check, spoiler switch,
   English-only notice, review hint at 200 words, no app text appended;
   replies; likes; "Connect Trakt to join" when not connected.
6. **Half-star ratings (S).** UI + `__scale` migration (section 6), tests.
7. **Two-way sync (L).** Outbox, pull, merge rules, first-connect import with
   progress (merge both ways), per-category switches with the defaults from
   decision 5, 420 handling.
8. **Connected extras (M).** Upcoming from the Trakt calendar, Top for you
   from recommendations, profile stats, Following from Trakt, Groups hidden.
9. **Anime mapping (S/M).** `/map/anilist/:id` on the server; the app maps
   AniList titles to TVDB when opened or tracked; one-time migration of all
   AppState maps from `series-al-<n>` ids to `series-<tvdb>` ids (episode ids
   shift by the mapping's season and episode offset); unmapped titles stay
   NextCue-only.
10. **Finish (M).** Remaining tests, a manual test checklist with a real Trakt
    test account (phone, web, desktop), docs.

## 10. Testing

- Dart tests with `http/testing.dart` `MockClient`, as in
  `test/tvdb_api_test.dart` and `test/perf_regressions_test.dart`: rating
  migration, outbox coalescing, "pulled changes never enter the outbox",
  duplicate-play protection across two `AppState` instances sharing a fake
  cloud (see `test/cloud_sync_test.dart`), id mapping, 401/420/429 handling,
  comment validation.
- Server tests with `node --test`.
- Known failures that are not regressions (newer Flutter than the goldens):
  `test/golden_test.dart`, `test/shelf/shelf_golden_test.dart` (2 tests),
  `test/shelf/title_fitter_test.dart`.

## 11. Risks and open items

- Ads / paid tier (decision 8) is open; ads stay off until Phase 0 answers it.
- Episodes without a TVDB id fall back to season/number, which can differ
  from Trakt's numbering for some anime.
- Free Trakt accounts hit the watchlist cap (420); the app must explain it,
  not loop.
- The server now holds user tokens: encryption at rest, no logging, delete on
  disconnect and account deletion, nginx rate limits on `/trakt/`.
- A device that goes offline with unsent changes keeps them in its own outbox
  until it is back online.
- First import of a large Trakt history is slow (one TVDB lookup per show,
  cached by the server); show progress.

## 12. Build prompt

```
Implement the Trakt.tv integration in NextCue exactly as described in
docs/TRAKT_PLAN.md (decisions in section 2 are final). Work phase by phase
(section 9), starting with Phase 0; if a Phase 0 check fails, stop and
report before building on it.

Rules:
- Start from origin/main on your designated branch; one commit per phase;
  push and keep one PR open. Commit author:
  "Simon Polakovič <85575435+simon01920@users.noreply.github.com>".
- Keep each file's existing line endings (many lib/ files are CRLF).
- Local-first: AppState stays the source of truth; TVDB ids stay canonical;
  Trakt ids are a cached mapping. Only user actions enter the Trakt outbox,
  never changes merged from Firestore or Trakt.
- The server (server/) owns Trakt tokens and refreshing (single-flight per
  user, encrypted at rest). Devices call api.trakt.tv directly with the
  access token the server gives them; never proxy Trakt reads through the
  server.
- Respect Trakt limits: 1 write/s, ~400 reads per 5 min per user; handle
  401, 420 and 429 as in section 3.
- Reuse ApiCache, RateLimiter/retryAfter, ContentRepository, AuthController
  and the server's caller()/secret()/node:sqlite patterns. Add no packages
  beyond the PKCE sign-in package.
- Users who don't connect Trakt get today's app unchanged, plus read-only
  comments and Trakt trending.
- Never commit tokens, keys or .env. TRAKT_CLIENT_ID comes from .env via
  --dart-define and from server/deploy/api.env on the server.
- Every phase: flutter analyze clean; flutter test green except the known
  failures in section 10; server: npm test green; new logic gets tests.
- At the end, list what was verified on a real Trakt test account and what
  was not.
```
