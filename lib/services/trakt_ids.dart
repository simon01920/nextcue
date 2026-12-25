import 'rate_limiter.dart';
import 'trakt_api.dart';
import 'tvdb_api.dart';

/// TVDB ↔ Trakt id bridge (docs/TRAKT_PLAN.md section 6). TVDB ids stay
/// canonical in NextCue (`series-<tvdb>`, `movie-<tvdb>`); Trakt ids are
/// looked up when needed and cached.
///
/// Trakt syncs episodes by their TVDB episode id and shows by the TVDB show
/// id, so most writes need no lookup at all ([showIds], [episodeIds]); the
/// lookups here are for reads that need Trakt's own id (comments, ratings
/// pages) and for movies, which Trakt knows by IMDb more reliably than TVDB.
class TraktIds {
  TraktIds(this.trakt, this.tvdb);
  final TraktApi trakt;
  final TvdbApi tvdb;

  // shortcut: a miss is cached as long as a hit, so a title Trakt adds
  // later stays unknown until the cache is cleared; add a short TTL for
  // empty answers if that shows up in practice.
  static const Duration _forever = Duration(days: 3650);

  /// The `ids` object Trakt sync bodies take for a NextCue show.
  static Map<String, Object> showIds(int tvdbId) => {'tvdb': tvdbId};

  /// The `ids` object for an episode, or null when it has no TVDB id (then
  /// the show + season/number form is used instead).
  static Map<String, Object>? episodeIds(int? tvdbEpisodeId) =>
      tvdbEpisodeId == null ? null : {'tvdb': tvdbEpisodeId};

  /// The `ids` object for a movie: IMDb when known, else TVDB.
  static Map<String, Object> movieIds({required int tvdbId, String? imdbId}) =>
      imdbId != null && imdbId.isNotEmpty ? {'imdb': imdbId} : {'tvdb': tvdbId};

  Future<int?> _traktId(String path, String type) async {
    final rows = await trakt.get(path,
        query: {'type': type}, cacheFor: _forever) as List? ?? const [];
    for (final r in rows.cast<Map<String, dynamic>>()) {
      final ids = (r[type] as Map<String, dynamic>?)?['ids'] as Map?;
      final id = ids?['trakt'];
      if (id is int) return id;
    }
    return null;
  }

  /// Trakt's id for a TVDB show.
  Future<int?> traktShowId(int tvdbId) => _traktId('/search/tvdb/$tvdbId', 'show');

  /// Trakt's id for a TVDB episode.
  Future<int?> traktEpisodeId(int tvdbEpisodeId) =>
      _traktId('/search/tvdb/$tvdbEpisodeId', 'episode');

  /// Trakt's season and number for a TVDB episode. Trakt numbers episodes
  /// from TMDB, which differs from TVDB's default order for many anime and
  /// some other shows, so Trakt paths must never reuse TVDB's numbers.
  Future<(int, int)?> traktEpisodeNumbers(int tvdbEpisodeId) async {
    final rows = await trakt.get('/search/tvdb/$tvdbEpisodeId',
        query: {'type': 'episode'}, cacheFor: _forever) as List? ?? const [];
    for (final r in rows.cast<Map<String, dynamic>>()) {
      final e = r['episode'] as Map<String, dynamic>?;
      final s = e?['season'], n = e?['number'];
      if (s is int && n is int) return (s, n);
    }
    return null;
  }

  /// A show's Trakt numbering: `"season:number"` -> TVDB episode id.
  /// Cached for a week (new episodes appear; old ones rarely move).
  Future<Map<String, int>> traktNumbering(int traktShowId) async {
    final seasons = await trakt.get('/shows/$traktShowId/seasons',
        query: {'extended': 'episodes'},
        cacheFor: const Duration(days: 7)) as List? ?? const [];
    return {
      for (final s in seasons.cast<Map<String, dynamic>>())
        for (final e in (s['episodes'] as List? ?? const []).cast<Map<String, dynamic>>())
          if ((e['ids'] as Map?)?['tvdb'] is int)
            '${s['number']}:${e['number']}': (e['ids'] as Map)['tvdb'] as int,
    };
  }

  /// Trakt's id for a movie: by IMDb first (Trakt's TVDB movie ids are
  /// sparse), then by TVDB.
  Future<int?> traktMovieId({required int tvdbId, String? imdbId}) async {
    if (imdbId != null && imdbId.isNotEmpty) {
      final id = await _traktId('/search/imdb/$imdbId', 'movie');
      if (id != null) return id;
    }
    return _traktId('/search/tvdb/$tvdbId', 'movie');
  }

  /// The NextCue title id for a Trakt show or movie object (`{ids: {...}}`),
  /// or null when TVDB doesn't know it. Shows carry `ids.tvdb`; movies often
  /// don't, so their IMDb id is looked up at TVDB.
  /// IMDb -> TVDB lookup that waits out the shared TVDB budget instead of
  /// failing: a sync with hundreds of movies needs hundreds of lookups, and
  /// one rate-limit error used to abort the whole sync.
  Future<List<Map<String, dynamic>>> _remote(String imdb) async {
    for (var attempt = 0;; attempt++) {
      try {
        return await tvdb.searchRemoteId(imdb);
      } on RateLimitedException catch (e) {
        if (attempt >= 20) rethrow;
        await Future<void>.delayed(e.retryIn);
      }
    }
  }

  Future<String?> nextcueId(Map<String, dynamic> item,
      {required bool movie}) async {
    final ids = item['ids'] as Map<String, dynamic>? ?? const {};
    final tvdbId = ids['tvdb'];
    if (tvdbId is int) return '${movie ? 'movie' : 'series'}-$tvdbId';
    final imdb = ids['imdb'];
    if (imdb is! String || imdb.isEmpty) return null;
    for (final row in await _remote(imdb)) {
      final hit = row[movie ? 'movie' : 'series'] as Map<String, dynamic>?;
      final id = hit?['id'];
      if (id is int) return '${movie ? 'movie' : 'series'}-$id';
    }
    return null;
  }
}
