import 'package:flutter_test/flutter_test.dart';
import 'package:showtrack/data/tvdb_repository.dart';

/// Real TVDB orderings where the anime that was typed came far down.
Map<String, dynamic> _hit(String eng, {String? slug, List<String>? aliases}) =>
    {'translations': {'eng': eng}, 'slug': slug, 'aliases': aliases};

List<String> _ranked(List<Map<String, dynamic>> rows, String q) => [
      for (final j in TvdbRepository.rankSearch(rows, q))
        (j['translations'] as Map)['eng'] as String
    ];

void main() {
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
