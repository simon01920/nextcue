import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showtrack/data/tvdb_repository.dart';
import 'package:showtrack/services/anilist_api.dart';
import 'package:showtrack/services/tvdb_api.dart';
import 'package:showtrack/state/app_state.dart';

/// Real TVDB orderings where the anime that was typed came far down.
Map<String, dynamic> _hit(String eng, {String? slug, List<String>? aliases}) =>
    {'translations': {'eng': eng}, 'slug': slug, 'aliases': aliases};

List<String> _ranked(List<Map<String, dynamic>> rows, String q) => [
      for (final j in TvdbRepository.rankSearch(rows, q))
        (j['translations'] as Map)['eng'] as String
    ];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  repositorySearchTests();
  test('a title starting with the query beats loose spellings', () {
    final rows = [
      _hit('Labyrinth of Peace'),
      _hit('Pros and Cons', slug: 'der-vergiftete-frieden'),
      _hit("Frieren: Beyond Journey's End"),
    ];
    expect(_ranked(rows, 'frieren').first, "Frieren: Beyond Journey's End");
  });

  test('an exact title beats titles that only contain it', () {
    final rows = [
      _hit('ONE PIECE (2023)'),
      _hit('LEGO ONE PIECE'),
      _hit('One Piece'),
    ];
    expect(_ranked(rows, 'one piece'),
        ['One Piece', 'ONE PIECE (2023)', 'LEGO ONE PIECE']);
  });

  test('spacing and punctuation are ignored; aliases count', () {
    final rows = [
      _hit('Ase He Kanyadan'),
      _hit('DAN DA DAN'),
      _hit('Shingeki', aliases: ['Attack on Titan']),
    ];
    expect(_ranked(rows, 'dandadan').first, 'DAN DA DAN');
    expect(_ranked(rows, 'attack on titan').first, 'Shingeki');
  });

  test('TVDB order is kept among equal matches and non-Latin queries', () {
    final rows = [_hit('B Show'), _hit('A Show')];
    expect(_ranked(rows, 'show'), ['B Show', 'A Show']);
    expect(_ranked(rows, '呪術'), ['B Show', 'A Show']);
  });
}

/// The repository search, against mocked TVDB + AniList responses shaped
/// like the real ones for "frieren".
void repositorySearchTests() {
  test('search asks TVDB per type, merges AniList, best match first',
      () async {
    SharedPreferences.setMockInitialValues({});
    final tvdbTypes = <String?>[];
    final client = MockClient((req) async {
      if (req.url.host == 'graphql.anilist.co') {
        return http.Response(
            jsonEncode({
              'data': {
                'Page': {
                  'media': [
                    _ani(154587, "Frieren: Beyond Journey's End"),
                    _ani(999, 'Sousou no Frieren Mini'),
                  ]
                }
              }
            }),
            200);
      }
      final type = req.url.queryParameters['type'];
      tvdbTypes.add(type);
      final data = type == 'series'
          ? [
              {'objectID': 'series-1', 'translations': {'eng': 'Labyrinth of Peace'}},
              {'objectID': 'series-424536', 'translations': {'eng': "Frieren: Beyond Journey's End"}},
            ]
          : [
              {'objectID': 'movie-2', 'translations': {'eng': 'Peppermint-Peace'}},
            ];
      return http.Response(jsonEncode({'data': data}), 200);
    });
    final state = AppState();
    await state.bind('u1');
    final repo = TvdbRepository(
        tvdb: TvdbApi(client: client),
        anilist: AniListApi(client: client),
        appState: state);

    final results = await repo.search('Frieren', null);

    expect(tvdbTypes..sort(), ['movie', 'series'], reason: 'no untyped search');
    expect(results.first.id, 'series-424536');
    expect(results.where((t) => t.name.startsWith('Frieren')).length, 1,
        reason: 'the AniList copy of a TVDB show is dropped');
    expect(results.map((t) => t.id), contains('series-al-999'));
  });
}

Map<String, dynamic> _ani(int id, String english) => {
      'id': id,
      'title': {'english': english, 'romaji': english},
      'coverImage': {'large': null, 'extraLarge': null},
      'format': 'TV',
      'genres': <String>[],
    };
