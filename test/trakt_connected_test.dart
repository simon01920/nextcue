import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showtrack/data/tvdb_repository.dart';
import 'package:showtrack/services/anilist_api.dart';
import 'package:showtrack/services/trakt_api.dart';
import 'package:showtrack/services/tvdb_api.dart';
import 'package:showtrack/state/app_state.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late List<String> traktPaths;

  Future<TvdbRepository> build({required bool connected}) async {
    SharedPreferences.setMockInitialValues({});
    traktPaths = [];
    final tomorrow = DateTime.now().toUtc().add(const Duration(days: 1));
    final client = MockClient((req) async {
      final p = req.url.path;
      if (req.url.host == 'api.trakt.tv') {
        traktPaths.add(p);
        final Object body = switch (p) {
          _ when p.startsWith('/calendars/my/shows/') => [
              {
                'first_aired': tomorrow.toIso8601String(),
                'episode': {
                  'season': 5,
                  'number': 2,
                  'title': 'Next One',
                  'ids': {'tvdb': 555}
                },
                'show': {
                  'title': 'Breaking Bad',
                  'ids': {'tvdb': 81189}
                },
              }
            ],
          '/recommendations/shows' => [
              {
                'title': 'Better Call Saul',
                'ids': {'trakt': 2, 'tvdb': 273181}
              }
            ],
          '/users/me/following' => [
              {
                'user': {
                  'username': 'sean',
                  'name': 'Sean',
                  'ids': {'slug': 'sean'}
                }
              },
              {
                'user': {
                  'username': 'ann',
                  'name': '',
                  'ids': {'slug': 'ann'}
                }
              },
            ],
          '/users/me/followers' => [
              {
                'user': {
                  'username': 'sean',
                  'ids': {'slug': 'sean'}
                }
              }
            ],
          '/users/me/stats' => {
              'episodes': {'watched': 812, 'minutes': 37000, 'comments': 3},
              'movies': {'watched': 40, 'minutes': 5000, 'comments': 1},
              'shows': {'comments': 2},
              'network': {'friends': 1, 'followers': 7, 'following': 9},
            },
          _ => <Object>[],
        };
        return http.Response(jsonEncode(body), 200);
      }
      if (req.url.host == 'graphql.anilist.co') {
        return http.Response(
            jsonEncode({
              'data': {
                'Page': {
                  'media': [
                    {
                      'id': 21,
                      'title': {'english': 'ONE PIECE'},
                      'coverImage': {},
                      'format': 'TV',
                      'genres': <String>[]
                    }
                  ]
                }
              }
            }),
            200);
      }
      final id = p.split('/').last;
      return http.Response(
          jsonEncode({
            'data': {'id': int.tryParse(id) ?? 0, 'name': 'x', 'image': '/banners/$id.jpg'}
          }),
          200);
    });
    final state = AppState();
    await state.bind('u');
    return TvdbRepository(
      tvdb: TvdbApi(client: client),
      anilist: AniListApi(client: client),
      appState: state,
      trakt: TraktApi(
          clientId: 'cid',
          client: client,
          token: ({bool refresh = false}) async => 'tok'),
      traktConnected: () => connected,
    );
  }

  test('connected: Upcoming comes from the Trakt calendar', () async {
    final repo = await build(connected: true);
    final up = await repo.showUpcoming();
    expect(up.single.titleId, 'series-81189');
    expect(up.single.episode.id, 'series-81189:5:2');
    expect(up.single.episode.tvdbId, 555);
    expect(up.single.daysUntil, 1);
    expect(up.single.airTime, matches(RegExp(r'^\d\d:\d\d$')));
    expect(up.single.poster, contains('81189'));
  });

  test('connected: Top for you = Trakt recommendations', () async {
    final repo = await build(connected: true);
    final top = await repo.topForYou();
    expect(top.single.id, 'series-273181');
    expect(top.single.name, 'Better Call Saul');
  });

  test('connected: Following from Trakt, marking who follows back', () async {
    final repo = await build(connected: true);
    final people = await repo.following();
    expect(people.map((p) => (p.name, p.followsYou)),
        [('Sean', true), ('ann', false)]);
  });

  test('connected: profile stats are Trakt\'s real numbers', () async {
    final repo = await build(connected: true);
    final p = await repo.profile();
    expect((p.following, p.followers, p.comments), (9, 7, 6));
    expect({for (final c in p.stats) c.label: c.value}['episodeMinutes'], '37000');
  });

  test('not connected: no signed-in Trakt calls; AniList rail stays', () async {
    final repo = await build(connected: false);
    expect((await repo.topForYou()).single.name, 'ONE PIECE');
    expect(await repo.following(), isEmpty);
    expect((await repo.profile()).stats, isEmpty);
    await repo.showUpcoming();
    // Public lists (trending, related) may feed recommendations; nothing
    // that needs the user's Trakt account is called.
    expect(
        traktPaths.where((p) =>
            p.startsWith('/recommendations') ||
            p.startsWith('/users/') ||
            p.startsWith('/calendars/') ||
            p.startsWith('/sync/')),
        isEmpty);
  });

  test('for you: Trakt picks that match the quiz taste come first', () async {
    final repo = await build(connected: true);
    repo.appState.saveTaste(genres: ['Drama']);
    final top = await repo.topForYou();
    // Better Call Saul is Trakt's pick; the tracked list is empty, so it
    // isn't excluded and leads the rail.
    expect(top.first.id, 'series-273181');
  });
}
