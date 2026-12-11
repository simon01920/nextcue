# Trakt: setup and testing

What was built is described in [TRAKT_PLAN.md](TRAKT_PLAN.md) (phases 0-9).
Everything is off until a Trakt client id exists: without `TRAKT_CLIENT_ID`
the app behaves as before (no Trakt calls, no Trakt rows in Settings).

## 1. Register the app (owner, once)

1. Sign in at trakt.tv, open **Settings → Your API Apps**
   (trakt.tv/oauth/applications) → **New application**.
2. Name: NextCue. Redirect URIs, one per line:
   ```
   nextcue://trakt
   https://nextcue.cc/trakt.html
   http://localhost:8080/trakt.html
   urn:ietf:wg:oauth:2.0:oob
   ```
   (the last one is the device-code sign-in used on desktop). Leave the
   JavaScript origins empty unless Trakt asks for them; then add
   `https://nextcue.cc` and `http://localhost:8080`.
3. Copy the **Client ID**. The client secret is not needed (sign-in uses
   PKCE); keep it private and don't put it in the app.
4. Read Trakt's API terms for apps with ads or a paid tier before turning
   `ADS` on (Phase 0 could not read them; see TRAKT_PLAN.md section 3).

## 2. Configure

App (`.env`, git-ignored):

```
TRAKT_CLIENT_ID=<client id>
```

Server (`/etc/nextcue/api.env`, then restart):

```bash
sudo sed -i 's/^TRAKT_CLIENT_ID=.*/TRAKT_CLIENT_ID=<client id>/' /etc/nextcue/api.env
openssl rand -base64 32 | sudo install -m 0400 /dev/stdin /etc/credstore/nextcue.trakt_token_key
```

Deploy the server (docs/SERVER.md, "Deploy / update"), install the updated
`server/deploy/nginx-api.nextcue.cc` (adds the `/trakt/` rate limit), then
`sudo nginx -t && sudo systemctl reload nginx`. Check
`curl https://api.nextcue.cc/health` shows `"trakt":true` and an `anime`
count above 7000 (the map loads a minute after start).

Web development runs on port 8080 so Trakt's redirect matches:
`flutter run -d chrome --web-port 8080 --dart-define-from-file=.env`.

## 3. Manual test checklist (real Trakt test account)

Use a separate Trakt account with a few watched episodes, a rating and a
watchlist item, and a NextCue online account with some tracked shows.
Tick each on phone (Android), web and desktop (Windows) where it applies.

Connect
- [ ] Settings → Trakt → Connect: phone and web open Trakt's sign-in and
      come back connected; desktop shows a code for trakt.tv/activate and
      connects after approving.
- [ ] A second device signed in to the same NextCue account shows Trakt
      connected without signing in to Trakt again.
- [ ] Disconnect on one device: the other shows Connect again after a restart.

First sync (merge both ways)
- [ ] Episodes watched only on Trakt appear in NextCue with their dates.
- [ ] Episodes watched only in NextCue appear in Trakt history.
- [ ] Trakt watchlist items appear as "Watch later"; NextCue "Watch later"
      items appear on the Trakt watchlist.
- [ ] Ratings: Trakt 7 shows as 3.5 stars; a NextCue rating different from
      Trakt's overwrites Trakt's.

Ongoing sync
- [ ] Mark an episode watched in NextCue: it shows on Trakt within ~10 s.
- [ ] Unwatch it: it disappears from Trakt history.
- [ ] Mark one watched on trakt.tv: it appears in NextCue after Sync now
      (or reopening the app).
- [ ] A watch made on device A and synced to device B through Firestore is
      not sent to Trakt a second time (one play on Trakt).
- [ ] Stopped show ↔ "dropped" on Trakt; un-stopping removes it.
- [ ] Favorites stay local until switched on in Settings.
- [ ] Free account: fill the watchlist past its limit; Settings shows the
      limit message and nothing retries in a loop.
- [ ] Airplane mode: watch two episodes, reconnect: both reach Trakt.

Community
- [ ] Comments on a show, a movie and an episode load (Popular / Newest).
- [ ] Spoiler comments are hidden until tapped; replies open in place.
- [ ] Not connected: writing asks to connect. Connected: under 5 words is
      refused; a real comment posts and shows first; a reply and a like work.
- [ ] Title pages show the Trakt rating; Explore shows Trakt trending and
      "Most anticipated shows".

Connected extras
- [ ] Upcoming lists the Trakt calendar with real air times.
- [ ] "Top shows for you" shows Trakt recommendations.
- [ ] Profile shows Trakt's minutes watched and follow counts; Following
      lists the Trakt accounts you follow.

Anime
- [ ] A show tracked from the AniList rail (e.g. Frieren) moves to its TVDB
      version after a restart, keeping watched episodes and rating, and
      then syncs to Trakt.
- [ ] One Piece (absolute numbering) stays as it was.

Account deletion
- [ ] Delete the NextCue account: the Trakt app is revoked (trakt.tv →
      Connected apps no longer lists NextCue) and the server holds no tokens.
