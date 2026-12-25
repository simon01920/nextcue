import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showtrack/data/tvdb_repository.dart';
import 'package:showtrack/services/anilist_api.dart';
import 'package:showtrack/services/api_cache.dart';
import 'package:showtrack/services/rate_limiter.dart';
import 'package:showtrack/services/trakt_api.dart';
import 'package:showtrack/services/trakt_ids.dart';
import 'package:showtrack/services/tvdb_api.dart';
import 'package:showtrack/state/app_state.dart';

/// Trakt search answers shaped like the real ones.
Map<String, dynamic> _hit(String type, int trakt) => {
      'type': type,
      'score': 1000,
      type: {
        'title': 'x',
        'ids': {'trakt': trakt, 'slug': 'x'}
      },
    };

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late List<Uri> traktCalls;
  late List<Uri> tvdbCalls;

  Future<TraktIds> build() async {
    SharedPreferences.setMockInitialValues({});
    traktCalls = [];
    tvdbCalls = [];
    final cache = ApiCache(await SharedPreferences.getInstance());
    final client = MockClient((req) async {
      final p = req.url.path;
      if (req.url.host == 'api.trakt.tv') {
        traktCalls.add(req.url);
        final type = req.url.queryParameters['type']!;
        final body = switch (p) {
          '/search/tvdb/81189' when type == 'show' => [_hit('show', 1388)],
          '/search/tvdb/349232' when type == 'episode' => [_hit('episode', 73482)],
          '/search/imdb/tt1375666' => [_hit('movie', 16662)],
          '/search/tvdb/113' => [_hit('movie', 16662)],
          _ => <Object>[],
        };
        return http.Response(jsonEncode(body), 200);
      }
      tvdbCalls.add(req.url);
      if (p.endsWith('/search/remoteid/tt1375666')) {
        return http.Response(
            jsonEncode({
              'data': [
                {
                  'movie': {'id': 113}
                }
              ]
            }),
            200);
      }
      return http.Response('{"data":[]}', 200);
    });
    return TraktIds(TraktApi(clientId: 'cid', client: client, cache: cache),
        TvdbApi(client: client, cache: cache));
  }

  test('sync bodies use TVDB ids directly; movies prefer IMDb', () {
    expect(TraktIds.showIds(81189), {'tvdb': 81189});
    expect(TraktIds.episodeIds(349232), {'tvdb': 349232});
    expect(TraktIds.episodeIds(null), isNull);
    expect(TraktIds.movieIds(tvdbId: 113, imdbId: 'tt1375666'), {'imdb': 'tt1375666'});
    expect(TraktIds.movieIds(tvdbId: 113), {'tvdb': 113});
  });

  test('TVDB -> Trakt for shows and episodes, cached', () async {
    final ids = await build();
    expect(await ids.traktShowId(81189), 1388);
    expect(await ids.traktShowId(81189), 1388);
    expect(traktCalls, hasLength(1), reason: 'second lookup comes from cache');
    expect(await ids.traktEpisodeId(349232), 73482);
    expect(await ids.traktShowId(999), isNull);
  });

  test('TVDB -> Trakt for movies: IMDb first, TVDB as fallback', () async {
    final ids = await build();
    expect(await ids.traktMovieId(tvdbId: 113, imdbId: 'tt1375666'), 16662);
    expect(traktCalls.single.path, '/search/imdb/tt1375666');
    expect(await ids.traktMovieId(tvdbId: 113), 16662);
    expect(traktCalls.last.path, '/search/tvdb/113');
  });

  test('Trakt -> NextCue: shows by ids.tvdb, movies via IMDb at TVDB', () async {
    final ids = await build();
    expect(
        await ids.nextcueId({
          'ids': {'trakt': 1388, 'tvdb': 81189}
        }, movie: false),
        'series-81189');
    expect(tvdbCalls, isEmpty);
    expect(
        await ids.nextcueId({
          'ids': {'trakt': 16662, 'imdb': 'tt1375666', 'tvdb': null}
        }, movie: true),
        'movie-113');
    expect(tvdbCalls.single.path, endsWith('/search/remoteid/tt1375666'));
    expect(
        await ids.nextcueId({
          'ids': {'trakt': 1}
        }, movie: true),
        isNull);
  });

  test('TVDB episodes keep their TVDB episode id', () async {
    SharedPreferences.setMockInitialValues({});
    final client = MockClient((req) async {
      if (req.url.path.contains('/episodes/')) {
        return http.Response(
            jsonEncode({
              'data': {
                'episodes': [
                  {'id': 349232, 'seasonNumber': 1, 'number': 1, 'name': 'Pilot'}
                ]
              }
            }),
            200);
      }
      return http.Response(
          jsonEncode({
            'data': {'name': 'Breaking Bad'}
          }),
          200);
    });
    final state = AppState();
    await state.bind('u1');
    final repo = TvdbRepository(
        tvdb: TvdbApi(client: client),
        anilist: AniListApi(client: client),
        appState: state);
    final t = await repo.titleById('series-81189');
    expect(t.seasons.single.episodes.single.tvdbId, 349232);
  });

  test('movie lookups wait out the TVDB budget instead of failing the sync',
      () async {
    // Regression: the 61st lookup in a minute threw RateLimitedException and
    // the whole Trakt sync failed with "Could not reach Trakt".
    final client = MockClient((req) async => http.Response(
        jsonEncode({
          'data': [
            {
              'movie': {'id': int.parse(req.url.pathSegments.last.substring(2))}
            }
          ]
        }),
        200));
    final ids = TraktIds(
      TraktApi(clientId: 'x', client: client),
      TvdbApi(
          client: client,
          limiter: RateLimiter(
              maxRequests: 2,
              per: const Duration(milliseconds: 300),
              maxWait: const Duration(milliseconds: 10))),
    );
    final out = await Future.wait([
      for (final n in [1, 2, 3, 4])
        ids.nextcueId({
          'ids': {'imdb': 'tt$n'}
        }, movie: true),
    ]);
    expect(out, ['movie-1', 'movie-2', 'movie-3', 'movie-4']);
  });
}
