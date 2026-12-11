import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showtrack/data/tvdb_repository.dart';
import 'package:showtrack/services/anilist_api.dart';
import 'package:showtrack/services/tvdb_api.dart';
import 'package:showtrack/state/app_state.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('keys move with season and offset; answers keep their question', () {
    String? m(String k) => AppState.movedKey(k, 'series-al-9', 'series-1', 3, 12);
    expect(m('series-al-9'), 'series-1');
    expect(m('series-al-9:1:1'), 'series-1:3:13');
    expect(m('series-al-9#mood'), 'series-1#mood');
    expect(m('series-al-90:1:1'), isNull, reason: 'a different title');
    expect(m('series-2'), isNull);
  });

  test('renameTitles moves everything; existing TVDB data wins', () async {
    SharedPreferences.setMockInitialValues({});
    final s = AppState();
    await s.bind('u');
    s.setManyWatched(['series-al-9:1:1', 'series-al-9:1:2'], true);
    s.setStatus('series-al-9', TrackStatus.watching);
    s.rate('series-al-9', 8);
    s.rate('series-al-9:1:2', 6);
    s.toggleFavorite('series-al-9');
    s.setAnswer('series-al-9', 'mood', 'Cozy');
    s.rate('series-1:1:2', 10); // already rated under the TVDB id

    s.renameTitles({'series-al-9': ('series-1', 1, 0)});

    expect(s.isWatched('series-1:1:1'), isTrue);
    expect(s.isWatched('series-al-9:1:1'), isFalse);
    expect(s.watchedCountFor('series-1'), 2);
    expect(s.watchedCountFor('series-al-9'), 0);
    expect(s.statusOf('series-1'), TrackStatus.watching);
    expect(s.ratingOf('series-1'), 8);
    expect(s.ratingOf('series-1:1:2'), 10, reason: 'TVDB rating kept');
    expect(s.isFavorite('series-1'), isTrue);
    expect(s.answerOf('series-1', 'mood'), 'Cozy');
    expect(s.trackedIds, isNot(contains('series-al-9')));
  });

  group('repository', () {
    Future<(TvdbRepository, AppState)> build() async {
      SharedPreferences.setMockInitialValues({});
      final client = MockClient((req) async {
        final p = req.url.path;
        if (p.startsWith('/map/anilist/')) {
          final Object? body = switch (p.split('/').last) {
            '154587' => {'tvdbId': 424536, 'season': 1, 'episodeOffset': 0},
            '145064' => {'tvdbId': 377543, 'season': 2, 'episodeOffset': 0},
            '21' => {'tvdbId': 81797, 'season': null, 'episodeOffset': 0},
            '777' => {'tvdbId': 5, 'season': 0, 'episodeOffset': 1},
            _ => null,
          };
          return body == null
              ? http.Response('{"error":"No TVDB match."}', 404)
              : http.Response(jsonEncode(body), 200);
        }
        if (p.contains('/episodes/')) {
          return http.Response(
              jsonEncode({
                'data': {
                  'episodes': [
                    {'id': 1, 'seasonNumber': 1, 'number': 1, 'name': 'E1'}
                  ]
                }
              }),
              200);
        }
        if (p.endsWith('/extended')) {
          return http.Response(
              jsonEncode({
                'data': {'name': 'Frieren: Beyond Journey\'s End'}
              }),
              200);
        }
        return http.Response('{"data":{}}', 200);
      });
      final s = AppState();
      await s.bind('u');
      return (
        TvdbRepository(
            tvdb: TvdbApi(client: client),
            anilist: AniListApi(client: client),
            appState: s),
        s
      );
    }

    test('moves mappable anime; absolute-order and specials stay', () async {
      final (repo, s) = await build();
      s.setWatched('series-al-154587:1:3', true); // Frieren
      s.setWatched('series-al-145064:1:2', true); // JJK season 2
      s.setStatus('series-al-21', TrackStatus.watching); // One Piece
      s.setStatus('series-al-777', TrackStatus.planToWatch); // a special
      s.setStatus('series-al-404', TrackStatus.planToWatch); // unknown
      await repo.moveAniListTitles();
      expect(s.isWatched('series-424536:1:3'), isTrue);
      expect(s.isWatched('series-377543:2:2'), isTrue);
      expect(s.statusOf('series-al-21'), TrackStatus.watching);
      expect(s.statusOf('series-al-777'), TrackStatus.planToWatch);
      expect(s.statusOf('series-al-404'), TrackStatus.planToWatch);
    });

    test('opening a mapped AniList title shows its TVDB show', () async {
      final (repo, _) = await build();
      final t = await repo.titleById('series-al-154587');
      expect(t.id, 'series-424536');
    });
  });
}
