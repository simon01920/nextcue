import 'package:flutter_test/flutter_test.dart';
import 'package:showtrack/services/recommender.dart';

RecCandidate c(String key, Set<String> genres,
        {double trakt = 0, int seeds = 0, double pop = 0}) =>
    RecCandidate(key: key, genres: genres)
      ..trakt = trakt
      ..seedHits = seeds
      ..popularity = pop;

void main() {
  test('TVDB and Trakt genre names land in one vocabulary', () {
    expect(canonGenre('Science Fiction'), 'scifi');
    expect(canonGenre('science-fiction'), 'scifi');
    expect(canonGenre('Action & Adventure'), 'action');
    expect(canonGenre('Anime'), 'anime');
  });

  test('taste: quiz genres lead, loved titles add, disliked subtract', () {
    final t = TasteModel.build(
      quizGenres: ['Anime', 'Drama'],
      lovedTitleGenres: [
        {'anime', 'fantasy'}
      ],
      dislikedTitleGenres: [
        {'horror'}
      ],
    );
    expect(t.affinity({'anime'}), greaterThan(t.affinity({'drama'})));
    expect(t.affinity({'fantasy'}), greaterThan(0));
    expect(t.affinity({'horror'}), lessThan(0));
    expect(t.affinity({'western'}), 0);
  });

  test('a title both Trakt and the taste model like beats either alone', () {
    final taste = TasteModel.build(quizGenres: ['Anime']);
    final out = rank([
      c('trakt-only', {'reality'}, trakt: 1),
      c('taste-only', {'anime'}),
      c('both', {'anime'}, trakt: 0.8),
      c('neither', {'reality'}, pop: 0.5),
    ], taste);
    expect(out.map((e) => e.key).first, 'both');
    expect(out.map((e) => e.key).last, 'neither');
  });

  test('favourites agreeing on a title lift it; sources merge by key', () {
    final taste = TasteModel.build();
    final out = rank([
      c('x', {'drama'}, seeds: 1),
      c('x', {'crime'}, seeds: 1), // the same title from another favourite
      c('y', {'drama'}, pop: 1),
    ], taste);
    expect(out.first.key, 'x');
    expect(out.first.seedHits, 2);
    expect(out.first.genres, {'drama', 'crime'});
  });

  test('already tracked titles are never recommended', () {
    final out = rank([c('a', {}, trakt: 1), c('b', {})], TasteModel.build(),
        exclude: {'a'});
    expect(out.map((e) => e.key), ['b']);
  });
}
