import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showtrack/data/tvdb_repository.dart';
import 'package:showtrack/models/models.dart';
import 'package:showtrack/services/anilist_api.dart';
import 'package:showtrack/services/trakt_api.dart';
import 'package:showtrack/services/tvdb_api.dart';
import 'package:showtrack/state/app_state.dart';

Map<String, dynamic> _comment(int id, String text,
        {bool spoiler = false, int? rating, int replies = 0}) =>
    {
      'id': id,
      'comment': text,
      'spoiler': spoiler,
      'review': false,
      'likes': 3,
      'replies': replies,
      'created_at': '2026-12-01T10:00:00.000Z',
      'user_stats': {'rating': rating},
      'user': {'username': 'sean'},
    };

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Trakt comments: spoiler flag or [spoiler] tags hide it', () {
    final now = DateTime.utc(2026, 12, 3, 10);
    final a = TvdbRepository.commentFromTrakt(
        _comment(1, 'Great [spoiler]he dies[/spoiler] episode', rating: 9),
        now: now);
    expect(a.body, 'Great he dies episode');
    expect(a.spoiler, isTrue);
    expect(a.userRating, 9);
    expect(a.user, 'sean');
    expect(a.date, '2d');
    expect(TvdbRepository.commentFromTrakt(_comment(2, 'Fine'), now: now).spoiler,
        isFalse);
    expect(TvdbRepository.agoLabel(DateTime(2026, 1, 5), now: DateTime(2026, 3, 1)),
        '5. 1. 2026');
  });

  group('repository with Trakt', () {
    late List<Uri> trakt;
    late bool traktDown;

    Future<TvdbRepository> build({String clientId = 'cid'}) async {
      SharedPreferences.setMockInitialValues({});
      trakt = [];
      traktDown = false;
      final client = MockClient((req) async {
        final p = req.url.path;
        if (req.url.host == 'api.trakt.tv') {
          trakt.add(req.url);
          if (traktDown) return http.Response('', 503);
          Object body = switch (p) {
            '/search/tvdb/81189' => [
                {
                  'type': 'show',
                  'show': {
                    'ids': {'trakt': 1388}
                  }
                }
              ],
            '/search/imdb/tt1375666' => [
                {
                  'type': 'movie',
                  'movie': {
                    'ids': {'trakt': 16662}
                  }
                }
              ],
            '/shows/1388/comments/likes' => [_comment(1, 'Show comment')],
            '/shows/1388/seasons/2/episodes/3/comments/newest' => [
                _comment(2, 'Episode comment', replies: 1)
              ],
            '/movies/16662/comments/likes' => [_comment(3, 'Movie comment')],
            '/comments/2/replies' => [_comment(4, 'A reply')],
            '/shows/1388/ratings' => {'rating': 9.2, 'votes': 51234},
            '/shows/trending' => [
                {
                  'watchers': 90,
                  'show': {
                    'title': 'Breaking Bad',
                    'ids': {'trakt': 1388, 'tvdb': 81189}
                  }
                },
                {
                  'watchers': 5,
                  'show': {
                    'title': 'Unknown to TVDB',
                    'ids': {'trakt': 9}
                  }
                },
              ],
            _ => <Object>[],
          };
          return http.Response(jsonEncode(body), 200);
        }
        // TVDB through the NextCue proxy.
        if (p.endsWith('/movies/113/extended')) {
          return http.Response(
              jsonEncode({
                'data': {
                  'id': 113,
                  'name': 'Inception',
                  'remoteIds': [
                    {'id': 'tt1375666', 'sourceName': 'IMDB'}
                  ]
                }
              }),
              200);
        }
        if (p.endsWith('/series/81189')) {
          return http.Response(
              jsonEncode({
                'data': {
                  'id': 81189,
                  'name': 'ブレイキング・バッド',
                  'image': '/banners/posters/81189-1.jpg',
                  'firstAired': '2008-01-20'
                }
              }),
              200,
              headers: {'content-type': 'application/json; charset=utf-8'});
        }
        if (p.endsWith('/series/filter')) {
          return http.Response(
              jsonEncode({
                'data': [
                  {'id': 1, 'name': 'From TVDB'}
                ]
              }),
              200);
        }
        return http.Response('{"data":[]}', 200);
      });
      final state = AppState();
      await state.bind('u1');
      return TvdbRepository(
        tvdb: TvdbApi(client: client),
        anilist: AniListApi(client: client),
        appState: state,
        trakt: TraktApi(clientId: clientId, client: client),
      );
    }

    test('comments for shows, episodes (with replies) and movies', () async {
      final repo = await build();
      expect((await repo.comments('series-81189')).single.body, 'Show comment');
      final ep = await repo.comments('series-81189',
          episodeId: 'series-81189:2:3', newest: true);
      expect(ep.single.body, 'Episode comment');
      expect((await repo.replies(ep.single)).single.body, 'A reply');
      expect((await repo.comments('movie-113')).single.body, 'Movie comment');
      expect(await repo.comments('series-al-21'), isEmpty,
          reason: 'AniList titles have no Trakt id yet (phase 9)');
    });

    test('community rating', () async {
      final repo = await build();
      expect(await repo.communityRating('series-81189'), (9.2, 51234));
      expect(await repo.communityRating('series-404'), isNull);
    });

    test('trending: Trakt order and names, TVDB posters, unknowns skipped',
        () async {
      final repo = await build();
      final t = await repo.trending(MediaKind.show);
      expect(t.map((x) => x.id), ['series-81189']);
      expect(t.single.name, 'Breaking Bad', reason: "Trakt's English title");
      expect(t.single.poster, contains('81189-1.jpg'));
    });

    test('trending falls back to TVDB when Trakt fails', () async {
      final repo = await build();
      traktDown = true;
      expect((await repo.trending(MediaKind.show)).single.name, 'From TVDB');
    });

    test('without a Trakt client id nothing calls Trakt', () async {
      final repo = await build(clientId: '');
      expect(await repo.comments('series-81189'), isEmpty);
      expect(await repo.anticipated(MediaKind.show), isEmpty);
      expect((await repo.trending(MediaKind.show)).single.name, 'From TVDB');
      expect(trakt, isEmpty);
    });
  });
}
