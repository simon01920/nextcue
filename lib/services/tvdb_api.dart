import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_cache.dart';
import 'rate_limiter.dart';

/// Thin TheTVDB v4 client. Calls go through the NextCue API server
/// (server/, docs/SERVER.md), which holds the TVDB key, logs in, and caches
/// every response, so the app ships no key. Point it elsewhere with
/// --dart-define=NEXTCUE_API=http://localhost:8090 for local work.
///
/// Responses are served through [ApiCache] when one is supplied, so repeat
/// requests never re-spend the free-tier quota. Cache hits skip both the
/// network.
class TvdbApi {
  TvdbApi({http.Client? client, ApiCache? cache, RateLimiter? limiter})
    : _client = client ?? http.Client(),
      _cache = cache,
      limiter =
          limiter ??
          RateLimiter(
            maxRequests: 40,
            per: const Duration(seconds: 5),
            maxConcurrent: 8,
          );

  /// Requests go to the NextCue server, which caches TVDB for everyone;
  /// its nginx allows 10/s with a burst of 40 per address. 40 per 5 s stays
  /// inside that (a cold watch list of 100 shows loads in seconds, not the
  /// minutes a 60/min budget took, when titles past the 8 s wait limit
  /// failed and dropped out of the list). A 429 still pauses everything.
  final RateLimiter limiter;

  static const String server = String.fromEnvironment(
    'NEXTCUE_API',
    defaultValue: 'https://api.nextcue.cc',
  );
  static const String _base = '$server/tvdb/v4';

  /// A stalled connection must end in the error state, not an endless
  /// spinner.
  static const Duration requestTimeout = Duration(seconds: 15);

  final http.Client _client;
  final ApiCache? _cache;

  bool get isConfigured => server.isNotEmpty;

  /// How long each endpoint class stays fresh. Artwork and episode lists
  /// change rarely; trending shifts through the day.
  static Duration ttlFor(String path) {
    // An IMDb -> TVDB id mapping never changes.
    if (path.startsWith('/search/remoteid')) return const Duration(days: 90);
    if (path.startsWith('/search')) return const Duration(hours: 12);
    if (path.contains('/filter')) return const Duration(hours: 6);
    if (path.contains('/artworks')) return const Duration(days: 30);
    return const Duration(hours: 24);
  }

  /// How long past [ttlFor] an old answer still shows while it refreshes.
  /// Titles and artwork: always. Episode lists, search and trending: one
  /// more lifetime, then the caller waits, so a new episode isn't missed.
  static Duration _swrFor(String path) =>
      path.contains('/episodes') ||
              path.startsWith('/search') ||
              path.contains('/filter')
          ? ttlFor(path)
          : ApiCache.defaultMaxStale;

  Future<Map<String, dynamic>> _get(
    String path, [
    Map<String, String>? query,
  ]) async {
    final uri = Uri.parse('$_base$path').replace(queryParameters: query);
    final cache = _cache;
    if (cache == null) {
      return jsonDecode(await _fetchRaw(path, uri)) as Map<String, dynamic>;
    }
    final body = await cache.through(
      key: uri.toString(),
      ttl: ttlFor(path),
      staleWhileRevalidate: _swrFor(path),
      fetch: () => _fetchRaw(path, uri),
    );
    return jsonDecode(body) as Map<String, dynamic>;
  }

  /// Performs the actual request, honouring a single `Retry-After` backoff on HTTP 429. Returns the raw
  /// body so the cache can store it verbatim; only 200s ever get here.
  Future<String> _fetchRaw(String path, Uri uri) => limiter.run(() async {
    Future<http.Response> get() => _client.get(uri).timeout(requestTimeout);
    var res = await get();
    if (res.statusCode == 429) {
      final wait = retryAfterDelay(res.headers['retry-after']);
      // Pause every request, not just this one.
      limiter.cooldown(wait);
      await Future<void>.delayed(wait);
      res = await get();
      if (res.statusCode == 429) {
        limiter.cooldown(
          retryAfter(res.headers, fallback: const Duration(seconds: 60)),
        );
      }
    }
    if (res.statusCode != 200) {
      throw TvdbException('GET $path failed: HTTP ${res.statusCode}');
    }
    return res.body;
  });

  /// Parses a `Retry-After` header (seconds) and clamps it to a sane window
  /// so a hostile value can't stall the UI.
  static Duration retryAfterDelay(String? header) {
    final secs = int.tryParse(header?.trim() ?? '') ?? 1;
    return Duration(seconds: secs.clamp(1, 10));
  }

  /// The NextCue server's AniList -> TVDB mapping (server/anime.js):
  /// (tvdbId, TVDB season or null for absolute numbering, episode offset),
  /// or null when there is none. Cached for a week.
  Future<(int, int?, int)?> mapAniList(int anilistId) async {
    final uri = Uri.parse('$server/map/anilist/$anilistId');
    Future<String> fetch() async {
      final res = await _client.get(uri).timeout(requestTimeout);
      if (res.statusCode == 404) return 'null';
      if (res.statusCode != 200) {
        throw TvdbException('AniList map: HTTP ${res.statusCode}');
      }
      return res.body;
    }

    final cache = _cache;
    final body = cache == null
        ? await fetch()
        : await cache.through(
            key: uri.toString(), ttl: const Duration(days: 7), fetch: fetch);
    final j = jsonDecode(body);
    if (j is! Map<String, dynamic> || j['tvdbId'] is! int) return null;
    return (
      j['tvdbId'] as int,
      j['season'] as int?,
      j['episodeOffset'] as int? ?? 0,
    );
  }

  /// /series/{id} or /movies/{id}: the base record (name, poster, year),
  /// the same shape as a /filter row. Enough for a rail tile.
  Future<Map<String, dynamic>> baseRecord(int id, {required bool movie}) async {
    final body = await _get('/${movie ? 'movies' : 'series'}/$id');
    return (body['data'] as Map<String, dynamic>?) ?? const {};
  }

  /// /search/remoteid/{id}: TVDB series/movies known by an outside id
  /// (an IMDb `tt…`). Rows look like `{series: {...}}` or `{movie: {...}}`.
  Future<List<Map<String, dynamic>>> searchRemoteId(String remoteId) async {
    final body = await _get('/search/remoteid/${Uri.encodeComponent(remoteId)}');
    return (body['data'] as List? ?? const []).cast<Map<String, dynamic>>();
  }

  /// /search — type: 'series' | 'movie' | null (both).
  Future<List<Map<String, dynamic>>> search(
    String query, {
    String? type,
    int limit = 25,
  }) async {
    final body = await _get('/search', {
      'query': query,
      if (type != null) 'type': type,
      'limit': '$limit',
    });
    return (body['data'] as List? ?? const []).cast<Map<String, dynamic>>();
  }

  /// /series/filter sorted by score — the "trending" source.
  Future<List<Map<String, dynamic>>> trendingSeries() async {
    final body = await _get('/series/filter', {
      'country': 'usa',
      'lang': 'eng',
      'sort': 'score',
      'sortType': 'desc',
    });
    return (body['data'] as List? ?? const []).cast<Map<String, dynamic>>();
  }

  Future<List<Map<String, dynamic>>> trendingMovies() async {
    final body = await _get('/movies/filter', {
      'country': 'usa',
      'lang': 'eng',
      'sort': 'score',
      'sortType': 'desc',
    });
    return (body['data'] as List? ?? const []).cast<Map<String, dynamic>>();
  }

  /// /series/{id}/extended — series meta incl. characters, artworks and
  /// name/overview translations (meta=translations).
  Future<Map<String, dynamic>> seriesExtended(int id) async {
    final body = await _get('/series/$id/extended', {'meta': 'translations'});
    return (body['data'] as Map<String, dynamic>?) ?? const {};
  }

  /// /series/{id}/episodes/default/eng — episode list with English names.
  Future<List<Map<String, dynamic>>> seriesEpisodes(
    int id, {
    int page = 0,
  }) async {
    final body = await _get('/series/$id/episodes/default/eng', {
      'page': '$page',
    });
    final data = (body['data'] as Map<String, dynamic>?) ?? const {};
    return (data['episodes'] as List? ?? const []).cast<Map<String, dynamic>>();
  }

  /// /series/{id}/artworks — full artwork list (posters type 2,
  /// backgrounds/banners type 3, wide banners type 1).
  Future<List<Map<String, dynamic>>> seriesArtworks(int id) async {
    final body = await _get('/series/$id/artworks', {'lang': 'eng'});
    final data = (body['data'] as Map<String, dynamic>?) ?? const {};
    return (data['artworks'] as List? ?? const []).cast<Map<String, dynamic>>();
  }

  /// /movies/{id}/extended; without meta=translations TheTVDB leaves the
  /// description out.
  Future<Map<String, dynamic>> movieExtended(int id) async {
    final body = await _get('/movies/$id/extended', {'meta': 'translations'});
    return (body['data'] as Map<String, dynamic>?) ?? const {};
  }

  static String? absoluteImage(String? path) {
    if (path == null || path.isEmpty) return null;
    if (path.startsWith('http')) return path;
    return 'https://artworks.thetvdb.com$path';
  }
}

class TvdbException implements Exception {
  final String message;
  TvdbException(this.message);
  @override
  String toString() => 'TvdbException: $message';
}
