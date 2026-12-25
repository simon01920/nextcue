import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showtrack/services/rate_limiter.dart';
import 'package:showtrack/services/trakt_api.dart';
import 'package:showtrack/services/trakt_ids.dart';
import 'package:showtrack/services/trakt_sync.dart';
import 'package:showtrack/services/tvdb_api.dart';
import 'package:showtrack/state/app_state.dart';

import 'cloud_sync_test.dart' show FakeCloud;

/// A fake Trakt account: what it holds, and every write it receives.
class FakeTrakt {
  String activity = 'a1';
  List<Map<String, dynamic>> watchedShows = [];
  List<Map<String, dynamic>> ratings = [];
  List<Map<String, dynamic>> watchlist = [];
  String? limitPath; // writes to this path answer 420
  /// /shows/1/seasons?extended=episodes: Trakt's numbering for show 1.
  List<Map<String, dynamic>> seasons = [];
  /// Writes wait for this (to test edits made while a send is in flight).
  Future<void>? hold;
  Future<void>? watchlistGate; // holds the watchlist answer until completed
  final writes = <(String, Map<String, dynamic>)>[];

  http.Client get client => MockClient((req) async {
        final p = req.url.path;
        if (req.method == 'POST') {
          if (p == limitPath) return http.Response('', 420);
          writes.add((p, jsonDecode(req.body) as Map<String, dynamic>));
          await hold;
          return http.Response('{}', 201);
        }
        if (p == '/sync/watchlist') await watchlistGate;
        final Object body = switch (p) {
          '/sync/last_activities' => {'all': activity},
          '/sync/watched/shows' => watchedShows,
          '/sync/ratings' => ratings,
          '/sync/watchlist' => watchlist,
          '/shows/1/seasons' => seasons,
          _ => <Object>[],
        };
        return http.Response(jsonEncode(body), 200);
      });
}

Map<String, dynamic> _watchedShow(int tvdb, List<(int, int, String)> eps) => {
      'show': {
        'ids': {'trakt': 1, 'tvdb': tvdb}
      },
      'seasons': [
        for (final s in {for (final e in eps) e.$1})
          {
            'number': s,
            'episodes': [
              for (final e in eps.where((e) => e.$1 == s))
                {'number': e.$2, 'last_watched_at': e.$3}
            ]
          }
      ],
    };

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeTrakt trakt;
  late AppState state;
  late TraktSync sync;

  Future<void> setUpSync(
      {bool connected = true,
      Map<String, int>? tvdbEpisodes,
      Future<Map<int, String>> Function(String)? episodeKeys}) async {
    SharedPreferences.setMockInitialValues({});
    trakt = FakeTrakt();
    state = AppState();
    await state.bind('u');
    final api = TraktApi(
      clientId: 'cid',
      client: trakt.client,
      token: ({bool refresh = false}) async => 'tok',
      writes: RateLimiter(maxRequests: 100, per: const Duration(seconds: 1)),
    );
    sync = TraktSync(
      api: api,
      ids: TraktIds(api, TvdbApi(client: trakt.client)),
      state: state,
      isConnected: () => connected,
      episodeTvdbId: (id) async => tvdbEpisodes?[id],
      movieImdbId: (id) async => id == 'movie-113' ? 'tt1375666' : null,
      episodeKeys: episodeKeys,
      flushDelay: const Duration(days: 1), // tests flush by hand
    );
    sync.bind('u', await SharedPreferences.getInstance());
    state.sink = sync;
  }

  test('outbox coalesces: add+remove cancel, ratings keep the last value',
      () async {
    await setUpSync();
    state.setWatched('series-1:1:1', true);
    state.setWatched('series-1:1:1', false);
    expect(sync.pending, 0);
    state.rate('series-1', 6);
    state.rate('series-1', 8);
    expect(sync.pending, 1);
    state.setStatus('series-2', TrackStatus.planToWatch);
    state.setStatus('series-2', null);
    expect(sync.pending, 1, reason: 'watchlist add + remove cancelled');
    await sync.flush();
    expect(trakt.writes.single.$1, '/sync/ratings');
    expect(trakt.writes.single.$2['shows'], [
      {'ids': {'tvdb': 1}, 'rating': 8}
    ]);
  });

  test('not connected: edits are not queued', () async {
    await setUpSync(connected: false);
    state.setWatched('series-1:1:1', true);
    expect(sync.pending, 0);
  });

  test('bodies: TVDB episode ids, season/number fallback, movies by IMDb',
      () async {
    await setUpSync(tvdbEpisodes: {'series-5:1:1': 9001});
    state.setManyWatched(['series-5:1:1', 'series-5:1:2', 'series-5:2:1'], true);
    state.setStatus('movie-113', TrackStatus.completed);
    await sync.flush();
    final body = trakt.writes.single.$2;
    expect(trakt.writes.single.$1, '/sync/history');
    expect((body['episodes'] as List).single['ids'], {'tvdb': 9001});
    final show = (body['shows'] as List).single as Map;
    expect(show['ids'], {'tvdb': 5});
    expect([
      for (final s in show['seasons'] as List)
        for (final e in s['episodes'] as List) '${s['number']}x${e['number']}'
    ], ['1x2', '2x1']);
    expect((body['movies'] as List).single['ids'], {'imdb': 'tt1375666'});
    expect((body['episodes'] as List).single['watched_at'], isA<String>());
  });

  test('first connect merges both ways; pulled items never enter the outbox',
      () async {
    await setUpSync();
    state.applyRemote(() => state.setWatched('series-1:1:1', true)); // already local
    trakt.watchedShows = [
      _watchedShow(2, [(1, 1, '2026-01-02T03:04:05.000Z')])
    ];
    trakt.watchlist = [
      {
        'type': 'show',
        'show': {
          'ids': {'tvdb': 3}
        }
      }
    ];
    await sync.pull();
    expect(state.isWatched('series-2:1:1'), isTrue, reason: 'Trakt -> NextCue');
    expect(state.watchedAt('series-2:1:1'), DateTime.utc(2026, 1, 2, 3, 4, 5).toLocal());
    expect(state.statusOf('series-2'), TrackStatus.watching);
    expect(state.statusOf('series-3'), TrackStatus.planToWatch);
    final history = trakt.writes.where((w) => w.$1 == '/sync/history').single.$2;
    expect(jsonEncode(history), contains('"tvdb":1'), reason: 'NextCue -> Trakt');
    expect(jsonEncode(history), isNot(contains('"tvdb":2')),
        reason: 'what came from Trakt is not sent back');
    expect(trakt.writes.where((w) => w.$1 == '/sync/watchlist'), isEmpty);
    expect(sync.pending, 0);
  });

  test('switching accounts mid-pull: the old Trakt lists stay out of the new one',
      () async {
    await setUpSync();
    trakt.watchlist = [
      {
        'type': 'show',
        'show': {
          'ids': {'tvdb': 3}
        }
      }
    ];
    final gate = Completer<void>();
    trakt.watchlistGate = gate.future;
    final pulling = sync.pull();
    await Future<void>.delayed(Duration.zero);
    // Log out of 'u' and register 'new' while Trakt is still answering.
    sync.unbind();
    await state.bind('new');
    sync.bind('new', await SharedPreferences.getInstance());
    gate.complete();
    await pulling;
    expect(state.statusOf('series-3'), isNull);
    expect(state.idsWithStatus(TrackStatus.planToWatch), isEmpty);
  });

  test('later pulls: what was removed on Trakt is removed here', () async {
    await setUpSync();
    trakt.watchedShows = [
      _watchedShow(2, [(1, 1, '2026-01-01T00:00:00.000Z'), (1, 2, '2026-01-01T00:00:00.000Z')])
    ];
    await sync.pull();
    expect(state.isWatched('series-2:1:2'), isTrue);
    trakt.watchedShows = [
      _watchedShow(2, [(1, 1, '2026-01-01T00:00:00.000Z')])
    ];
    trakt.activity = 'a2';
    await sync.pull();
    expect(state.isWatched('series-2:1:1'), isTrue);
    expect(state.isWatched('series-2:1:2'), isFalse);
    expect(trakt.writes.where((w) => w.$1.contains('/remove')), isEmpty,
        reason: 'applying a Trakt removal sends nothing back');
  });

  test('unchanged last_activities: nothing is fetched', () async {
    await setUpSync();
    await sync.pull();
    trakt.watchedShows = [
      _watchedShow(4, [(1, 1, '2026-01-01T00:00:00.000Z')])
    ];
    await sync.pull(); // activity still 'a1'
    expect(state.isWatched('series-4:1:1'), isFalse);
    await sync.pull(force: true);
    expect(state.isWatched('series-4:1:1'), isTrue);
  });

  test("pulled history is placed by TVDB episode id, not Trakt's numbers",
      () async {
    // Trakt numbers show 2's 13th episode as S2E1 and has a special
    // (S0E1); TVDB has it as S1E13 and no special in NextCue's seasons.
    await setUpSync(
        episodeKeys: (show) async =>
            show == 'series-2' ? {7013: 'series-2:1:13', 7001: 'series-2:1:1'} : {});
    trakt.seasons = [
      {
        'number': 1,
        'episodes': [
          {'number': 1, 'ids': {'tvdb': 7001}}
        ]
      },
      {
        'number': 2,
        'episodes': [
          {'number': 1, 'ids': {'tvdb': 7013}}
        ]
      },
    ];
    trakt.watchedShows = [
      _watchedShow(2, [
        (1, 1, '2026-01-01T00:00:00.000Z'),
        (2, 1, '2026-01-02T00:00:00.000Z'),
        (0, 1, '2026-01-03T00:00:00.000Z'),
      ])
    ];
    await sync.pull();
    expect(state.isWatched('series-2:1:13'), isTrue);
    expect(state.isWatched('series-2:2:1'), isFalse, reason: 'not the wrong episode');
    expect(state.isWatched('series-2:0:1'), isFalse, reason: 'specials are not in NextCue');
    expect(trakt.writes.where((w) => w.$1 == '/sync/history'), isEmpty,
        reason: 'nothing re-sent as a duplicate play');
  });

  test('specials are skipped even without a numbering map', () async {
    await setUpSync();
    trakt.watchedShows = [
      _watchedShow(4, [(0, 1, '2026-01-01T00:00:00.000Z'), (1, 1, '2026-01-01T00:00:00.000Z')])
    ];
    await sync.pull();
    expect(state.isWatched('series-4:0:1'), isFalse);
    expect(state.isWatched('series-4:1:1'), isTrue);
  });

  test('un-watching while the watch is being sent still reaches Trakt',
      () async {
    await setUpSync();
    final gate = Completer<void>();
    trakt.hold = gate.future;
    state.setWatched('series-1:1:1', true);
    final sending = sync.flush();
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);
    state.setWatched('series-1:1:1', false); // while the add is in flight
    gate.complete();
    await sending;
    expect(sync.pending, 1, reason: 'the removal is still queued');
    trakt.hold = null;
    await sync.flush();
    expect(trakt.writes.map((w) => w.$1), ['/sync/history', '/sync/history/remove']);
  });

  test('after reset and a new connection, edits flush on their own again',
      () async {
    SharedPreferences.setMockInitialValues({});
    trakt = FakeTrakt();
    state = AppState();
    await state.bind('u');
    final api = TraktApi(
      clientId: 'cid',
      client: trakt.client,
      token: ({bool refresh = false}) async => 'tok',
      writes: RateLimiter(maxRequests: 100, per: const Duration(seconds: 1)),
    );
    sync = TraktSync(
      api: api,
      ids: TraktIds(api, TvdbApi(client: trakt.client)),
      state: state,
      isConnected: () => true,
      flushDelay: const Duration(milliseconds: 20),
    )..bind('u', await SharedPreferences.getInstance());
    state.sink = sync;
    state.setWatched('series-1:1:1', true); // starts the timer
    await sync.reset(); // disconnect cancels it
    state.setWatched('series-1:1:2', true);
    await Future<void>.delayed(const Duration(milliseconds: 80));
    expect(trakt.writes, isNotEmpty, reason: 'the flush timer was re-armed');
    expect(sync.pending, 0);
  });

  test('a pending local edit survives a pull that lacks it', () async {
    SharedPreferences.setMockInitialValues({});
    final st = AppState();
    await st.bind('u');
    // Trakt reads work, writes fail (503): the edit stays queued.
    final api = TraktApi(
        clientId: 'cid',
        client: MockClient((req) async => req.method == 'POST'
            ? http.Response('', 503)
            : http.Response(
                jsonEncode(req.url.path == '/sync/last_activities'
                    ? {'all': 'a9'}
                    : []),
                200)),
        token: ({bool refresh = false}) async => 'tok');
    final offline = TraktSync(
      api: api,
      ids: TraktIds(api, TvdbApi()),
      state: st,
      isConnected: () => true,
      flushDelay: const Duration(days: 1),
    )..bind('u', await SharedPreferences.getInstance());
    st.sink = offline;
    await offline.pull(); // first sync: empty both sides
    st.setWatched('series-7:1:1', true);
    expect(offline.pending, 1);
    await offline.pull(force: true);
    expect(st.isWatched('series-7:1:1'), isTrue);
    expect(offline.pending, 1, reason: 'kept for the next try');
    expect(offline.lastError, isNotNull);
  });

  test('420: the limit is shown and the items are not retried', () async {
    await setUpSync();
    trakt.limitPath = '/sync/watchlist';
    state.setStatus('series-9', TrackStatus.planToWatch);
    await sync.flush();
    expect(sync.limits[TraktCategory.watchlist], contains('limit'));
    expect(sync.pending, 0);
  });

  test('switches: favorites are off by default; switching off drops queued',
      () async {
    await setUpSync();
    expect(sync.enabled(TraktCategory.favorites), isFalse);
    state.toggleFavorite('series-1');
    expect(sync.pending, 0);
    state.rate('series-1', 7);
    sync.setEnabled(TraktCategory.ratings, false);
    expect(sync.pending, 0);
  });

  test('changes merged from Firestore never reach the sink (no double plays)',
      () async {
    SharedPreferences.setMockInitialValues({});
    final cloud = FakeCloud();
    final phone = AppState(cloud: cloud, cloudDebounce: Duration.zero);
    await phone.bind('u');
    phone.setWatched('series-1:1:1', true);
    await phone.syncNow();

    final laptop = AppState(cloud: cloud, cloudDebounce: Duration.zero);
    final seen = <String>[];
    laptop.sink = _Recorder(seen);
    await laptop.bind('u');
    for (var i = 0; i < 5; i++) {
      await Future<void>.delayed(Duration.zero);
    }
    expect(laptop.isWatched('series-1:1:1'), isTrue);
    expect(seen, isEmpty);
  });
  test('auto-sync off: edits wait until Sync now, which sends them', () async {
    await setUpSync();
    await sync.setAutoSync(false);
    state.setWatched('series-1:1:1', true);
    expect(sync.pending, 1);
    await sync.flush(); // what the app does on pause
    await sync.pull(); // what the 15-minute timer does
    expect(trakt.writes, isEmpty);
    await sync.pull(force: true); // Sync now
    expect(trakt.writes.map((w) => w.$1), contains('/sync/history'));
    expect(sync.pending, 0);
  });
}

class _Recorder implements UserEditSink {
  _Recorder(this.seen);
  final List<String> seen;
  @override
  void watched(String id, bool w, DateTime? at) => seen.add('watched $id');
  @override
  void rated(String id, int? v) => seen.add('rated $id');
  @override
  void status(String id, TrackStatus? f, TrackStatus? t) => seen.add('status $id');
  @override
  void favorite(String id, bool on) => seen.add('fav $id');
}
