/// NextCue's recommender: blends Trakt's own suggestions with our taste
/// model so either works alone and both together beat each one.
///
/// Pure scoring, no I/O: the repository gathers [RecCandidate]s from Trakt
/// (personal recommendations, "related" lists of the user's favourites,
/// trending) and [TasteModel] from the user's quiz answers and ratings, then
/// asks [rank] for the order. Only the winners get posters fetched.
library;

/// Genres in one vocabulary: TVDB says "Science Fiction", Trakt says
/// "science-fiction"; both become "scifi".
String canonGenre(String g) {
  final k = g.toLowerCase().replaceAll(RegExp('[^a-z]'), '');
  return const {
        'sciencefiction': 'scifi',
        'scififantasy': 'scifi',
        'actionadventure': 'action',
        'suspense': 'thriller',
        'superhero': 'action',
        'kids': 'family',
        'children': 'family',
        'realitytv': 'reality',
        'talkshow': 'talk',
        'documentaries': 'documentary',
      }[k] ??
      k;
}

/// One title that could be recommended, with the evidence for it.
class RecCandidate {
  RecCandidate({
    required this.key,
    required this.genres,
    this.title,
  });

  /// Stable identity, e.g. "show:tvdb:81189" or "movie:imdb:tt1375666".
  final String key;
  final String? title;
  final Set<String> genres;

  /// 0..1, Trakt's personal recommendation strength (rank-based).
  double trakt = 0;

  /// How many of the user's favourites list this as related.
  int seedHits = 0;

  /// 0..1, general popularity (trending rank).
  double popularity = 0;

  /// Merges evidence when several sources found the same title.
  void absorb(RecCandidate other) {
    if (other.trakt > trakt) trakt = other.trakt;
    if (other.popularity > popularity) popularity = other.popularity;
    seedHits += other.seedHits;
    genres.addAll(other.genres);
  }
}

/// What the user likes, as genre weights (positive likes, negative dislikes).
class TasteModel {
  TasteModel(this.weights);

  final Map<String, double> weights;

  /// Quiz genres count fully; each favourite or highly-rated title adds its
  /// genres a little; low ratings subtract.
  factory TasteModel.build({
    Iterable<String> quizGenres = const [],
    Iterable<Set<String>> lovedTitleGenres = const [],
    Iterable<Set<String>> dislikedTitleGenres = const [],
  }) {
    final w = <String, double>{};
    void add(Iterable<String> gs, double by) {
      for (final g in gs) {
        final c = canonGenre(g);
        w[c] = (w[c] ?? 0) + by;
      }
    }

    add(quizGenres, 1.0);
    for (final gs in lovedTitleGenres) {
      add(gs, 0.35);
    }
    for (final gs in dislikedTitleGenres) {
      add(gs, -0.3);
    }
    return TasteModel(w);
  }

  bool get isEmpty => weights.values.every((v) => v <= 0);

  /// -1..1: how well [genres] match. Averages over the title's genres so a
  /// title tagged with ten genres can't win by volume.
  double affinity(Set<String> genres) {
    if (genres.isEmpty || isEmpty) return 0;
    final top = weights.values.fold<double>(0, (a, b) => b > a ? b : a);
    if (top <= 0) return 0;
    var sum = 0.0;
    for (final g in genres) {
      sum += (weights[canonGenre(g)] ?? 0) / top;
    }
    return (sum / genres.length).clamp(-1.0, 1.0);
  }
}

/// Weights of each signal. Trakt's personal model sees the whole community,
/// so it leads when present; our taste model and the user's favourites keep
/// the list personal when it isn't (and filter Trakt's misses when it is).
class RecWeights {
  const RecWeights({
    this.trakt = 0.35,
    this.taste = 0.30,
    this.seeds = 0.25,
    this.popularity = 0.10,
  });
  final double trakt, taste, seeds, popularity;
}

/// Blended score for one candidate (higher is better).
double scoreOf(RecCandidate c, TasteModel taste,
    {RecWeights w = const RecWeights()}) {
  final seed = (c.seedHits / 2).clamp(0.0, 1.0); // two favourites agree = max
  return w.trakt * c.trakt +
      w.taste * taste.affinity(c.genres) +
      w.seeds * seed +
      w.popularity * c.popularity;
}

/// Candidates merged by key, minus [exclude] (already tracked or picked),
/// best first.
List<RecCandidate> rank(
  Iterable<RecCandidate> candidates,
  TasteModel taste, {
  Set<String> exclude = const {},
  RecWeights weights = const RecWeights(),
  int limit = 15,
}) {
  final byKey = <String, RecCandidate>{};
  for (final c in candidates) {
    if (exclude.contains(c.key)) continue;
    final had = byKey[c.key];
    if (had == null) {
      byKey[c.key] = c;
    } else {
      had.absorb(c);
    }
  }
  final scored = byKey.values.toList()
    ..sort((a, b) => scoreOf(b, taste, w: weights)
        .compareTo(scoreOf(a, taste, w: weights)));
  return scored.take(limit).toList();
}

/// Rank-based strength for position [i] of [n] (first = 1).
double rankStrength(int i, int n) => n <= 1 ? 1 : 1 - i / n;

/// How sure the taste quiz is about someone's taste, 0..1 (1 = enough: the
/// quiz stops offering more titles). Each pick counts 1, each distinct
/// genre among the picks 0.5 (a varied profile is useful sooner), and
/// having chosen genres on the first page 1.
double tasteConfidence(
        {required int picks, required int genresCovered, required bool hasQuizGenres}) =>
    ((picks + genresCovered * 0.5 + (hasQuizGenres ? 1 : 0)) / 10)
        .clamp(0.0, 1.0)
        .toDouble();
