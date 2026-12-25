import 'dart:async';

import 'package:flutter/foundation.dart' show debugPrint;

import '../l10n/l10n.dart';
import '../models/models.dart';
import '../services/anilist_api.dart';
import '../services/recommender.dart';
import '../services/trakt_api.dart';
import '../services/trakt_ids.dart';
import '../services/tvdb_api.dart';
import '../state/app_state.dart';
import 'repository.dart';

/// Live repository: TheTVDB primary (movies + TV), AniList for the anime
/// rail. Watch list / upcoming derive from the signed-in account's tracked
/// statuses in AppState. Titles cached in memory per session.
///
/// When no NEXTCUE_API server is configured, AniList (keyless, CORS-enabled)
/// takes over search / trending / detail so the app stays fully usable —
/// those titles use canonical ids 'series-al-<n>' / 'movie-al-<n>'.
class TvdbRepository implements ContentRepository {
  final TvdbApi tvdb;
  final AniListApi anilist;
  final AppState appState;

  /// Trakt community data (comments, ratings, trending); null or
  /// unconfigured = the app as before (docs/TRAKT_PLAN.md).
  final TraktApi? trakt;
  late final TraktIds? _traktIds =
      trakt != null && trakt!.isConfigured ? TraktIds(trakt!, tvdb) : null;

  /// Whether the user's Trakt account is connected (TraktAuth.connected):
  /// the connected extras (calendar, recommendations, stats, follows) are
  /// only asked for then.
  final bool Function() traktConnected;
  bool get _connected => _traktIds != null && traktConnected();

  TvdbRepository({
    required this.tvdb,
    required this.anilist,
    required this.appState,
    this.trakt,
    this.traktConnected = _never,
  });

  static bool _never() => false;

  final Map<String, MediaTitle> _cache = {};

  /// In-flight / settled title loads, so screens that ask for the same title
  /// while it is loading share one request, and every later call returns the
  /// *same* Future. FutureBuilder compares futures by identity: a fresh
  /// Future on each rebuild would restart it (and repeat the JSON decode)
  /// every time AppState notifies.
  final Map<String, Future<MediaTitle>> _titleFutures = {};

  /// Session memo for list endpoints whose results do not depend on account
  /// state (trending rails, "top for you"). Keyed by call; failed calls are
  /// dropped so the next build retries.
  final Map<String, Future<List<MediaTitle>>> _listFutures = {};

  Future<List<MediaTitle>> _memoList(
      String key, Future<List<MediaTitle>> Function() load) {
    final hit = _listFutures[key];
    if (hit != null) return hit;
    final f = load();
    _listFutures[key] = f;
    f.catchError((Object _) {
      if (identical(_listFutures[key], f)) _listFutures.remove(key);
      return const <MediaTitle>[];
    });
    return f;
  }

  // ---- id helpers: canonical ids are 'series-279830' / 'movie-231' for
  // TVDB and 'series-al-21' / 'movie-al-21' for AniList-backed titles.
  static final RegExp _aniListId = RegExp(r'^(series|movie)-al-(\d+)$');

  static (MediaKind, int)? parseAniListId(String id) {
    final m = _aniListId.firstMatch(id);
    if (m == null) return null;
    return (
      m.group(1) == 'movie' ? MediaKind.movie : MediaKind.show,
      int.parse(m.group(2)!),
    );
  }

  static (MediaKind, int)? parseId(String id) {
    final parts = id.split('-');
    if (parts.length < 2) return null;
    final num = int.tryParse(parts.last);
    if (num == null) return null;
    return (parts.first == 'movie' ? MediaKind.movie : MediaKind.show, num);
  }

  String _episodeId(String titleId, int season, int number) =>
      '$titleId:$season:$number';

  // ---- mapping -------------------------------------------------------------
  MediaTitle _fromSearch(Map<String, dynamic> j) {
    final id = (j['objectID'] ?? j['id'] ?? '') as String;
    final kind = id.startsWith('movie') ? MediaKind.movie : MediaKind.show;
    return MediaTitle(
      id: id,
      kind: kind,
      name: (j['translations'] as Map<String, dynamic>?)?['eng'] as String? ??
          j['name'] as String? ??
          l10n.unknown,
      poster: TvdbApi.absoluteImage(j['image_url'] as String?),
      yearLine: (j['year'] ?? j['first_air_time'] ?? '') as String,
      metaLine: [
        if (j['year'] != null) j['year'] as String,
        if (j['network'] != null) j['network'] as String,
      ].join(' • '),
      genres: (j['genres'] as List? ?? const []).cast<String>(),
      synopsis: _overviewIn((j['overviews'] as Map?) ?? const {}) ??
          j['overview'] as String?,
      addedByCount: null,
    );
  }

  MediaTitle _fromFilter(Map<String, dynamic> j, MediaKind kind,
      {String? name, List<String> genres = const []}) {
    final id = '${kind == MediaKind.movie ? 'movie' : 'series'}-${j['id']}';
    return MediaTitle(
      id: id,
      kind: kind,
      genres: genres,
      name: name ?? j['name'] as String? ?? l10n.unknown,
      poster: TvdbApi.absoluteImage(j['image'] as String?),
      yearLine: (j['firstAired'] as String? ?? '').split('-').first,
      metaLine: releaseStatusLabel(
          (j['status'] as Map<String, dynamic>?)?['name'] as String? ?? ''),
    );
  }

  Future<MediaTitle> _loadSeries(int num) async {
    final id = 'series-$num';
    // Meta and the episode list are independent: fetch them together.
    final results = await Future.wait<Object>([
      tvdb.seriesExtended(num),
      _allEpisodes(num),
    ]);
    final ext = results[0] as Map<String, dynamic>;
    final eps = results[1] as List<Map<String, dynamic>>;

    final seasonsMap = <int, List<EpisodeRef>>{};
    for (final e in eps) {
      final s = e['seasonNumber'] as int? ?? 0;
      final n = e['number'] as int? ?? 0;
      if (s == 0) continue; // specials folded out of the default view
      final airRaw = e['aired'] as String?;
      seasonsMap.putIfAbsent(s, () => []).add(EpisodeRef(
            id: _episodeId(id, s, n),
            season: s,
            number: n,
            absoluteNumber: e['absoluteNumber'] as int?,
            title: e['name'] as String? ?? l10n.episodeN(n),
            still: TvdbApi.absoluteImage(e['image'] as String?),
            airDate: airRaw == null ? null : DateTime.tryParse(airRaw),
            synopsis: e['overview'] as String?,
            tvdbId: e['id'] as int?,
          ));
    }
    final seasons = seasonsMap.entries
        .map((e) => SeasonRef(
            number: e.key, label: l10n.seasonN(e.key), episodes: e.value))
        .toList()
      ..sort((a, b) => a.number.compareTo(b.number));

    final characters = (ext['characters'] as List? ?? const [])
        .cast<Map<String, dynamic>>()
        .where((c) => c['peopleType'] == 'Actor')
        .take(12)
        .map((c) => CastMember(
              name: c['personName'] as String? ?? '',
              role: c['name'] as String? ?? '',
              photo: TvdbApi.absoluteImage(c['image'] as String?),
            ))
        .toList();

    final status =
        (ext['status'] as Map<String, dynamic>?)?['name'] as String? ?? '';
    final network = ((ext['latestNetwork'] ??
            ext['originalNetwork']) as Map<String, dynamic>?)?['name']
        as String?;
    final year = (ext['firstAired'] as String? ?? '').split('-').first;
    final lastYear = (ext['lastAired'] as String? ?? '').split('-').first;

    final title = MediaTitle(
      id: id,
      imdbId: imdbIdOf(ext),
      kind: MediaKind.show,
      name: _englishName(ext),
      poster: TvdbApi.absoluteImage(ext['image'] as String?),
      banner: _firstArtwork(ext, 3) ?? TvdbApi.absoluteImage(ext['image'] as String?),
      yearLine: lastYear.isNotEmpty && lastYear != year
          ? '$year - $lastYear'
          : year,
      metaLine: [
        l10n.seasonsCount(seasons.length),
        if (status.isNotEmpty) releaseStatusLabel(status),
        if (network != null) network,
      ].join(' • '),
      genres: (ext['genres'] as List? ?? const [])
          .map((g) => (g as Map<String, dynamic>)['name'] as String? ?? '')
          .where((g) => g.isNotEmpty)
          .toList(),
      synopsis: _overview(ext),
      scorePercent: null,
      starRating: null,
      cast: characters,
      seasons: seasons,
      network: network,
    );
    _cache[id] = title;
    return title;
  }

  /// TVDB pages episode lists at 500; long-running shows (soaps, One Piece)
  /// continue on later pages, which page 0 alone silently dropped.
  Future<List<Map<String, dynamic>>> _allEpisodes(int num) async {
    const pageSize = 500, maxPages = 10;
    final all = <Map<String, dynamic>>[];
    for (var page = 0; page < maxPages; page++) {
      final eps = await tvdb.seriesEpisodes(num, page: page);
      all.addAll(eps);
      if (eps.length < pageSize) break;
    }
    return all;
  }

  String _englishName(Map<String, dynamic> ext) {
    final translations =
        ext['translations'] as Map<String, dynamic>? ?? const {};
    final names = (translations['nameTranslations'] as List? ?? const [])
        .cast<Map<String, dynamic>>();
    for (final t in names) {
      if (t['language'] == 'eng' && t['name'] != null) {
        return t['name'] as String;
      }
    }
    final aliases = (ext['aliases'] as List? ?? const [])
        .cast<Map<String, dynamic>>();
    for (final a in aliases) {
      if (a['language'] == 'eng') return a['name'] as String;
    }
    return ext['name'] as String? ?? l10n.unknown;
  }

  /// The description in the app's language, else English, else whatever
  /// TheTVDB has.
  String? _overview(Map<String, dynamic> ext) {
    final translations =
        ext['translations'] as Map<String, dynamic>? ?? const {};
    return _overviewIn({
          for (final t in (translations['overviewTranslations'] as List? ??
                  const [])
              .cast<Map<String, dynamic>>())
            t['language']: t['overview'],
        }) ??
        ext['overview'] as String?;
  }

  static String? _overviewIn(Map<dynamic, dynamic> byLanguage) {
    for (final code in [...tvdbLanguages, 'eng']) {
      final text = byLanguage[code] as String?;
      if (text != null && text.isNotEmpty) return text;
    }
    return null;
  }

  /// IMDb id from TVDB's remoteIds ("tt..."), if listed.
  static String? imdbIdOf(Map<String, dynamic> ext) {
    for (final r in (ext['remoteIds'] as List? ?? const [])) {
      final id = (r as Map)['id'];
      if (id is String && RegExp(r'^tt\d+$').hasMatch(id)) return id;
    }
    return null;
  }

  String? _firstArtwork(Map<String, dynamic> ext, int type) {
    final artworks =
        (ext['artworks'] as List? ?? const []).cast<Map<String, dynamic>>();
    for (final a in artworks) {
      if (a['type'] == type) {
        return TvdbApi.absoluteImage(a['image'] as String?);
      }
    }
    return null;
  }

  Future<MediaTitle> _loadMovie(int num) async {
    final id = 'movie-$num';
    final ext = await tvdb.movieExtended(num);
    final runtime = ext['runtime'] as int? ?? 0;
    final title = MediaTitle(
      id: id,
      imdbId: imdbIdOf(ext),
      kind: MediaKind.movie,
      name: ext['name'] as String? ?? l10n.unknown,
      poster: TvdbApi.absoluteImage(ext['image'] as String?),
      banner: _firstArtwork(ext, 15) ??
          TvdbApi.absoluteImage(ext['image'] as String?),
      yearLine: (ext['year'] ?? '') as String,
      metaLine: [
        if (runtime > 0) '${runtime ~/ 60}h ${runtime % 60}m',
        releaseStatusLabel(
            (ext['status'] as Map<String, dynamic>?)?['name'] as String? ?? ''),
      ].where((s) => s.isNotEmpty).join(' • '),
      genres: (ext['genres'] as List? ?? const [])
          .map((g) => (g as Map<String, dynamic>)['name'] as String? ?? '')
          .where((g) => g.isNotEmpty)
          .toList(),
      synopsis: _overview(ext),
      cast: (ext['characters'] as List? ?? const [])
          .cast<Map<String, dynamic>>()
          .where((c) => c['peopleType'] == 'Actor')
          .take(12)
          .map((c) => CastMember(
                name: c['personName'] as String? ?? '',
                role: c['name'] as String? ?? '',
                photo: TvdbApi.absoluteImage(c['image'] as String?),
              ))
          .toList(),
    );
    _cache[id] = title;
    return title;
  }

  // ---- AniList fallback ----------------------------------------------------

  String _aniId(AniListMedia m) =>
      '${m.isMovie ? 'movie' : 'series'}-al-${m.id}';

  /// List-level mapping (search results, trending rails).
  MediaTitle _fromAniList(AniListMedia m) {
    return MediaTitle(
      id: _aniId(m),
      kind: m.isMovie ? MediaKind.movie : MediaKind.show,
      name: m.name,
      poster: m.poster,
      banner: m.banner,
      yearLine: m.startDate == null ? '' : '${m.startDate!.year}',
      metaLine: [
        if (m.startDate != null) '${m.startDate!.year}',
        if (m.format != null) m.format!,
      ].join(' • '),
      genres: m.genres,
      synopsis: m.description,
      scorePercent: m.score?.toDouble(),
    );
  }

  /// The TVDB season and offset an AniList show maps to, or null when it
  /// can't be placed (movies, specials, absolute numbering, no match).
  Future<(int, int, int)?> _aniMapping(MediaKind kind, int num) async {
    if (kind != MediaKind.show || !tvdb.isConfigured) return null;
    try {
      final m = await tvdb.mapAniList(num);
      if (m == null || m.$2 == null || m.$2! < 1) return null;
      return (m.$1, m.$2!, m.$3);
    } catch (_) {
      return null; // offline: show the AniList version
    }
  }

  /// An AniList title opens as its TVDB show when the mapping is safe
  /// (Trakt and the rest of the app speak TVDB); otherwise as AniList.
  Future<MediaTitle> _loadMappedAniList(MediaKind kind, int num) async {
    final m = await _aniMapping(kind, num);
    if (m != null) {
      try {
        return await titleById('series-${m.$1}');
      } catch (_) {}
    }
    return _loadAniListTitle(kind, num);
  }

  /// Moves everything tracked under AniList show ids to their TVDB ids
  /// (phase 9). Runs at every start: cheap when there is nothing to move,
  /// and titles tracked from AniList rails since then are picked up.
  /// Unmappable titles stay as they are.
  Future<void> moveAniListTitles() async {
    final s = appState;
    final ids = <String>{
      ...s.trackedIds,
      ...s.favoriteIds,
      ...s.ratings.keys,
      for (final e in s.watchedIds) e.split(':').first,
    }.where((i) => i.startsWith('series-al-'));
    final moves = <String, (String, int, int)>{};
    for (final id in ids) {
      final num = int.tryParse(id.substring('series-al-'.length));
      if (num == null) continue;
      final m = await _aniMapping(MediaKind.show, num);
      if (m != null) moves[id] = ('series-${m.$1}', m.$2, m.$3);
    }
    s.renameTitles(moves);
  }

  /// Detail-level load: synthesizes a single-season episode list from the
  /// AniList episode count / airing schedule so tracking, swiping and
  /// Upcoming all work without TVDB.
  Future<MediaTitle> _loadAniListTitle(MediaKind kind, int num) async {
    final id = '${kind == MediaKind.movie ? 'movie' : 'series'}-al-$num';
    final m = await anilist.mediaById(num);
    if (m == null) throw TvdbException('AniList title $num not found');

    final now = DateTime.now();
    List<SeasonRef> seasons = const [];
    if (kind == MediaKind.show) {
      var aired = m.episodes ?? m.streamingEpisodes.length;
      if (m.status == 'RELEASING' && m.nextEpisodeNumber != null) {
        aired = m.nextEpisodeNumber! - 1;
      }
      if (aired <= 0 && m.episodes == null) aired = 12;
      final upcoming = m.status == 'RELEASING' && m.nextEpisodeNumber != null;
      final total = upcoming ? aired + 1 : (m.episodes ?? aired);

      final start = m.startDate ??
          now.subtract(Duration(days: 7 * (aired + 1)));
      final eps = <EpisodeRef>[];
      for (var n = 1; n <= total; n++) {
        final stream =
            n <= m.streamingEpisodes.length ? m.streamingEpisodes[n - 1] : null;
        DateTime airDate;
        if (upcoming && n == total) {
          airDate = m.nextEpisodeAiring ?? now.add(const Duration(days: 7));
        } else {
          airDate = start.add(Duration(days: 7 * (n - 1)));
          // Aired episodes must sort before now even when the weekly
          // cadence guess overshoots the calendar.
          if (!airDate.isBefore(now)) {
            airDate = now.subtract(Duration(hours: total - n + 1));
          }
        }
        eps.add(EpisodeRef(
          id: '$id:1:$n',
          season: 1,
          number: n,
          title: stream != null && stream.title.isNotEmpty
              ? stream.title
              : l10n.episodeN(n),
          still: stream?.thumbnail,
          airDate: airDate,
        ));
      }
      seasons = [SeasonRef(number: 1, label: l10n.seasonN(1), episodes: eps)];
    }

    final title = MediaTitle(
      id: id,
      kind: kind,
      name: m.name,
      poster: m.poster,
      banner: m.banner ?? m.poster,
      yearLine: m.startDate == null ? '' : '${m.startDate!.year}',
      metaLine: [
        if (kind == MediaKind.show) l10n.seasonsCount(1),
        if (m.status != null) releaseStatusLabel(_titleCase(m.status!)),
        if (m.score != null) '${m.score}%',
      ].join(' • '),
      genres: m.genres,
      synopsis: m.description,
      scorePercent: m.score?.toDouble(),
      seasons: seasons,
    );
    _cache[id] = title;
    return title;
  }

  static String _titleCase(String s) => s.isEmpty
      ? s
      : s[0].toUpperCase() + s.substring(1).toLowerCase().replaceAll('_', ' ');

  // ---- ContentRepository ---------------------------------------------------
  @override
  void languageChanged() {
    _cache.clear();
    _titleFutures.clear();
    _traktCalendar = null;
  }

  @override
  Future<MediaTitle> titleById(String id) {
    final hit = _titleFutures[id];
    if (hit != null) return hit;
    final cached = _cache[id];
    final Future<MediaTitle> f;
    if (cached != null) {
      f = Future.value(cached);
    } else {
      final ani = parseAniListId(id);
      final parsed = parseId(id);
      if (ani != null) {
        f = _loadMappedAniList(ani.$1, ani.$2);
      } else if (parsed == null) {
        return Future.error(TvdbException('bad id: $id'));
      } else {
        f = parsed.$1 == MediaKind.movie
            ? _loadMovie(parsed.$2)
            : _loadSeries(parsed.$2);
      }
    }
    _titleFutures[id] = f;
    // A failed load must not stick: drop it so a retry refetches.
    f.catchError((Object _) {
      if (identical(_titleFutures[id], f)) _titleFutures.remove(id);
      return cached ?? _placeholderTitle(id);
    });
    return f;
  }

  static MediaTitle _placeholderTitle(String id) => MediaTitle(
        id: id,
        kind: id.startsWith('movie') ? MediaKind.movie : MediaKind.show,
        name: '',
        yearLine: '',
        metaLine: '',
      );

  /// The TVDB episode id of a NextCue episode id, from its (cached) title.
  Future<int?> episodeTvdbId(String episodeId) async {
    final t = await titleById(episodeId.split(':').first);
    for (final s in t.seasons) {
      for (final e in s.episodes) {
        if (e.id == episodeId) return e.tvdbId;
      }
    }
    return null;
  }

  /// A show's episodes as TVDB episode id -> NextCue episode id.
  Future<Map<int, String>> episodeKeys(String showId) async => {
        for (final s in (await titleById(showId)).seasons)
          for (final e in s.episodes)
            if (e.tvdbId != null) e.tvdbId!: e.id,
      };

  /// Loads [ids] concurrently, keeping input order and skipping titles that
  /// fail (one broken title must not sink a list).
  Future<List<MediaTitle>> _titlesOrdered(Iterable<String> ids) async {
    final loaded = await Future.wait(ids.map((id) =>
        titleById(id).then<MediaTitle?>((t) => t, onError: (_) => null)));
    return loaded.whereType<MediaTitle>().toList();
  }

  @override
  Future<List<WatchlistEntry>> showWatchlist() async {
    final ids = [
      ...appState.idsWithStatus(TrackStatus.watching),
      ...appState.idsWithStatus(TrackStatus.planToWatch),
    ].where((id) => id.startsWith('series')).toList();
    final now = DateTime.now();
    final entries = <WatchlistEntry>[];
    for (final t in await _titlesOrdered(ids)) {
      EpisodeRef? upNext;
      var unwatchedAhead = 0;
      for (final s in t.seasons) {
        for (final e in s.episodes) {
          final aired = e.airDate != null && e.airDate!.isBefore(now);
          if (!aired) continue;
          if (!appState.isWatched(e.id)) {
            upNext ??= e;
            unwatchedAhead++;
          }
        }
      }
      entries.add(WatchlistEntry(
          title: t,
          upNext: upNext,
          unwatchedAhead: upNext == null ? 0 : unwatchedAhead - 1));
    }
    return entries;
  }

  @override
  Future<List<UpcomingItem>> showUpcoming() async {
    if (_connected) {
      try {
        return await _traktUpcomingCached();
      } catch (_) {
        // Fall back to the TVDB air dates below.
      }
    }
    final now = DateTime.now();
    final items = <UpcomingItem>[];
    final ids = appState.trackedIds.where((i) => i.startsWith('series'));
    for (final t in await _titlesOrdered(ids)) {
      for (final s in t.seasons) {
        for (final e in s.episodes) {
          if (e.airDate == null || e.airDate!.isBefore(now)) continue;
          final days = e.airDate!.difference(now).inDays;
          items.add(UpcomingItem(
            titleId: t.id,
            showName: t.name,
            poster: t.poster ?? '',
            episode: e,
            daysUntil: days,
            airTime: days == 0 ? l10n.today : null,
            network: t.network,
            isLatest: true,
          ));
        }
      }
    }
    items.sort((a, b) => (a.daysUntil ?? 0).compareTo(b.daysUntil ?? 0));
    return items.take(30).toList();
  }

  @override
  Future<List<MediaTitle>> movieWatchlist() async {
    return _titlesOrdered(
        appState.trackedIds.where((i) => i.startsWith('movie')));
  }

  @override
  Future<List<MediaTitle>> trending(MediaKind kind) =>
      _memoList('trending:${kind.name}', () => _trending(kind));

  Future<List<MediaTitle>> _trending(MediaKind kind) async {
    if (_traktIds != null) {
      try {
        final list = await _traktList(kind, 'trending');
        if (list.isNotEmpty) return list;
      } catch (_) {
        // Trakt down or rate-limited: fall back to TVDB's score list.
      }
    }
    if (!tvdb.isConfigured) {
      final anime = await anilist.trendingAnime(
          perPage: 15, format: kind == MediaKind.movie ? caps(l10n.movie) : 'TV');
      return anime.map(_fromAniList).toList();
    }
    final rows = kind == MediaKind.movie
        ? await tvdb.trendingMovies()
        : await tvdb.trendingSeries();
    return rows.take(15).map((j) => _fromFilter(j, kind)).toList();
  }

  @override
  Future<List<MediaTitle>> topForYou() => _forYou(MediaKind.show);

  @override
  Future<List<MediaTitle>> moviesForYou() => _forYou(MediaKind.movie);

  @override
  Future<List<MediaTitle>> similar(String titleId, {int limit = 8}) async {
    final parsed = parseId(titleId);
    if (_traktIds == null || parsed == null) return const [];
    final movie = parsed.$1 == MediaKind.movie;
    final traktId = movie
        ? await _traktIds
            .traktMovieId(tvdbId: parsed.$2, imdbId: _cache[titleId]?.imdbId)
        : await _traktIds.traktShowId(parsed.$2);
    if (traktId == null) return const [];
    return _memoList(
        'similar:$titleId',
        () => _traktTiles(parsed.$1,
            '/${movie ? 'movies' : 'shows'}/$traktId/related', {'limit': '$limit'}));
  }

  /// Taste-quiz genre labels as Trakt genre slugs.
  static const _traktGenre = {
    'Sci-Fi': 'science-fiction',
  };

  @override
  Future<List<MediaTitle>> popularIn(MediaKind kind, List<String> genres) {
    if (_traktIds == null || genres.isEmpty) return trending(kind);
    final slugs = [
      for (final g in genres) _traktGenre[g] ?? g.toLowerCase(),
    ]..sort();
    return _memoList('popularIn:${kind.name}:${slugs.join(',')}', () async {
      try {
        final list = await _traktTiles(
            kind,
            '/${kind == MediaKind.movie ? 'movies' : 'shows'}/trending',
            {'limit': '18', 'genres': slugs.join(',')});
        if (list.length >= 6) return list;
      } catch (_) {
        // Fall through to plain trending.
      }
      return trending(kind);
    });
  }

  /// Personal picks: Trakt's suggestions, "related" lists of the user's
  /// favourites and trending, ranked by [rank] against the user's taste
  /// (lib/services/recommender.dart). Without Trakt: AniList trending.
  Future<List<MediaTitle>> _forYou(MediaKind kind) {
    if (_traktIds == null) {
      return kind == MediaKind.show
          ? _memoList('topForYou', _aniTop)
          : trending(kind);
    }
    final s = appState;
    // Per account: these are the signed-in user's own recommendations.
    // Re-rank when the inputs change (taste, library size, connection).
    final key = 'forYou:${kind.name}:${s.uid}:$_connected:${s.tasteGenres.join()}:'
        '${s.tasteSeeds.join()}:${s.tasteDisliked.join()}:'
        '${s.trackedIds.length}:${s.ratings.length}';
    return _memoList(key, () async {
      try {
        final list = await _recommend(kind);
        if (list.isNotEmpty) return list;
      } catch (e) {
        debugPrint('recommendations failed: $e');
      }
      return kind == MediaKind.show ? _aniTop() : trending(kind);
    });
  }

  Future<List<MediaTitle>> _recommend(MediaKind kind) async {
    final movie = kind == MediaKind.movie;
    final prefix = movie ? 'movie-' : 'series-';
    final s = appState;

    // Favourites: quiz picks, then titles rated 8+ (of 10), then the shows
    // with the most watched episodes.
    final rated = s.ratings.entries
        .where((e) => !e.key.contains(':') && e.value >= 8)
        .map((e) => e.key);
    final mostWatched = s.trackedIds.where((i) => i.startsWith('series-')).toList()
      ..sort((a, b) => s.watchedCountFor(b).compareTo(s.watchedCountFor(a)));
    final seeds = <String>{
      ...s.tasteSeeds,
      ...rated,
      ...mostWatched.take(3),
    }.where((i) => !i.contains('-al-')).take(8).toList();
    final disliked = {
      ...s.tasteDisliked,
      ...s.ratings.entries
          .where((e) => !e.key.contains(':') && e.value <= 4)
          .map((e) => e.key),
    }.take(8).toList();

    Future<Set<String>> genresOf(String id) async {
      try {
        return (await titleById(id)).genres.toSet();
      } catch (_) {
        return const {};
      }
    }

    final taste = TasteModel.build(
      quizGenres: s.tasteGenres,
      lovedTitleGenres: await Future.wait(seeds.map(genresOf)),
      dislikedTitleGenres: await Future.wait(disliked.map(genresOf)),
    );

    // Candidates by key; Trakt rows kept to turn the winners into tiles.
    final rows = <String, Map<String, dynamic>>{};
    final candidates = <RecCandidate>[];
    String? keyOf(Map<String, dynamic> item) {
      final ids = item['ids'] as Map? ?? const {};
      if (ids['tvdb'] is int) return '$prefix${ids['tvdb']}';
      if (movie && ids['imdb'] is String) return 'imdb:${ids['imdb']}';
      return null;
    }

    Future<void> collect(String path, Map<String, String> query,
        void Function(RecCandidate c, int i, int n) mark,
        {bool signedIn = false}) async {
      final list = (await trakt!.get(path,
              query: {...query, 'extended': 'full'},
              signedIn: signedIn,
              cacheFor: signedIn ? null : const Duration(hours: 6)) as List? ??
          const []);
      for (var i = 0; i < list.length; i++) {
        final r = list[i] as Map<String, dynamic>;
        final item = (r[movie ? 'movie' : 'show'] as Map<String, dynamic>?) ?? r;
        final key = keyOf(item);
        if (key == null) continue;
        rows.putIfAbsent(key, () => item);
        final c = RecCandidate(
          key: key,
          title: item['title'] as String?,
          genres: {...(item['genres'] as List? ?? const []).cast<String>()},
        );
        mark(c, i, list.length);
        candidates.add(c);
      }
    }

    final type = movie ? 'movies' : 'shows';
    final jobs = <Future<void>>[
      if (_connected)
        collect('/recommendations/$type',
            {'limit': '30', 'ignore_collected': 'true'},
            (c, i, n) => c.trakt = rankStrength(i, n),
            signedIn: true),
      collect('/$type/trending', {'limit': '30'},
          (c, i, n) => c.popularity = rankStrength(i, n)),
      for (final seed in seeds.where((i) => i.startsWith(prefix)))
        () async {
          final tvdbId = int.tryParse(seed.substring(prefix.length));
          if (tvdbId == null) return;
          final traktId = movie
              ? await _traktIds!.traktMovieId(
                  tvdbId: tvdbId, imdbId: _cache[seed]?.imdbId)
              : await _traktIds!.traktShowId(tvdbId);
          if (traktId == null) return;
          await collect('/$type/$traktId/related', {'limit': '10'},
              (c, i, n) => c.seedHits = 1);
        }(),
    ];
    // One failing source (e.g. a seed Trakt doesn't know) mustn't sink the rest.
    await Future.wait(jobs.map((j) => j.catchError((Object _) {})));

    final exclude = {...s.trackedIds, ...seeds, ...s.tasteDisliked};
    final ranked = rank(candidates, taste, exclude: exclude, limit: 25);

    final tiles = await Future.wait(ranked.map((c) async {
      final item = rows[c.key]!;
      final id = c.key.startsWith('imdb:')
          ? await _traktIds!.nextcueId(item, movie: true)
          : c.key;
      if (id == null || exclude.contains(id)) return null;
      try {
        return _fromFilter(
            await tvdb.baseRecord(int.parse(id.split('-').last), movie: movie),
            kind,
            name: item['title'] as String?);
      } catch (_) {
        return null;
      }
    }));
    var out = tiles.whereType<MediaTitle>().take(15).toList();
    // Anime fans also get the season's anime when Trakt has little to say.
    if (!movie && out.length < 15 &&
        s.tasteGenres.any((g) => canonGenre(g) == 'anime')) {
      final have = out.map((t) => t.id).toSet();
      out = [
        ...out,
        ...(await _aniTop())
            .where((t) => !have.contains(t.id) && !exclude.contains(t.id))
            .take(15 - out.length),
      ];
    }
    return out;
  }

  /// AniList trending anime: the "Top for you" rail without Trakt.
  Future<List<MediaTitle>> _aniTop() async =>
      (await anilist.trendingAnime()).map(_fromAniList).toList();

  /// The Trakt calendar, reused for 10 minutes per account and tracked set
  /// (Upcoming rebuilds often; the calendar changes rarely).
  Future<List<UpcomingItem>> _traktUpcomingCached() {
    final key = '${appState.uid}|${appState.trackedIds.join(',')}';
    final hit = _traktCalendar;
    if (hit != null &&
        hit.$1 == key &&
        DateTime.now().difference(hit.$2) < const Duration(minutes: 10)) {
      return hit.$3;
    }
    final f = _traktUpcoming();
    _traktCalendar = (key, DateTime.now(), f);
    f.catchError((Object _) {
      if (identical(_traktCalendar?.$3, f)) _traktCalendar = null;
      return const <UpcomingItem>[];
    });
    return f;
  }

  (String, DateTime, Future<List<UpcomingItem>>)? _traktCalendar;

  /// The connected user's Trakt calendar (next 33 days), with real air
  /// times.
  Future<List<UpcomingItem>> _traktUpcoming() async {
    final now = DateTime.now();
    final start = '${now.year}-${now.month.toString().padLeft(2, '0')}-'
        '${now.day.toString().padLeft(2, '0')}';
    final rows = (await trakt!.get('/calendars/my/shows/$start/33',
            query: const {'extended': 'full'}, // includes show.network
            signedIn: true) as List? ?? const [])
        .cast<Map<String, dynamic>>();
    final items = await Future.wait(rows.map((r) async {
      final show = r['show'] as Map<String, dynamic>? ?? const {};
      final ep = r['episode'] as Map<String, dynamic>? ?? const {};
      final tvdbId = (show['ids'] as Map?)?['tvdb'];
      final aired = DateTime.tryParse(r['first_aired'] as String? ?? '')?.toLocal();
      if (tvdbId is! int || aired == null) return null;
      String poster = '';
      try {
        poster = TvdbApi.absoluteImage(
                (await tvdb.baseRecord(tvdbId, movie: false))['image'] as String?) ??
            '';
      } catch (_) {}
      final s = ep['season'] as int? ?? 0, n = ep['number'] as int? ?? 0;
      final days = DateTime(aired.year, aired.month, aired.day)
          .difference(DateTime(now.year, now.month, now.day))
          .inDays;
      return UpcomingItem(
        titleId: 'series-$tvdbId',
        showName: show['title'] as String? ?? '',
        poster: poster,
        episode: EpisodeRef(
          id: _episodeId('series-$tvdbId', s, n),
          season: s,
          number: n,
          title: ep['title'] as String? ?? l10n.episodeN(n),
          airDate: aired,
          tvdbId: (ep['ids'] as Map?)?['tvdb'] as int?,
        ),
        daysUntil: days,
        airTime: '${aired.hour.toString().padLeft(2, '0')}:'
            '${aired.minute.toString().padLeft(2, '0')}',
        network: show['network'] as String?,
        isLatest: true,
      );
    }));
    return items.whereType<UpcomingItem>().toList();
  }

  @override
  Future<List<MediaTitle>> search(String query, MediaKind? kind) async {
    // One spelling per query, so differently-typed versions of the same
    // search share a request and a cache entry.
    query = query.trim().replaceAll(RegExp(r'\s+'), ' ').toLowerCase();
    if (query.isEmpty) {
      return trending(kind ?? MediaKind.show);
    }
    if (!tvdb.isConfigured) {
      final anime = await anilist.searchAnime(query,
          format: kind == null
              ? null
              : (kind == MediaKind.movie ? caps(l10n.movie) : 'TV'));
      return anime.map(_fromAniList).toList();
    }
    // Typed searches only: an untyped TVDB search spends its 25 slots on
    // people and companies ("frieren" -> 18 people named Friesen, no show).
    final types = kind == null
        ? const ['series', 'movie']
        : [kind == MediaKind.movie ? 'movie' : 'series'];
    // AniList in parallel: TVDB's search misses or buries anime. (It never
    // throws; a failure is an empty list.)
    final animeF = anilist.searchAnime(query,
        perPage: 10,
        format:
            kind == null ? null : (kind == MediaKind.movie ? caps(l10n.movie) : 'TV'));
    final tvdbLists =
        await Future.wait([for (final t in types) tvdb.search(query, type: t)]);
    final anime = await animeF;
    final rows = rankSearch([...tvdbLists.expand((l) => l)], query);
    final titles = rows.map(_fromSearch).toList();
    final scores = [for (final j in rows) matchScore(_searchNames(j), query)];
    final known = {for (final t in titles) _norm(t.name)};
    for (final m in anime) {
      if (!known.add(_norm(m.name))) continue; // TVDB has it already
      titles.add(_fromAniList(m));
      scores.add(matchScore([m.name], query));
    }
    // Best match first; TVDB before AniList within a score.
    final order = List.generate(titles.length, (i) => i)
      ..sort((x, y) => scores[x] != scores[y] ? scores[y] - scores[x] : x - y);
    return [for (final i in order) titles[i]];
  }

  static String _norm(Object? s) =>
      '$s'.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');

  static List<Object?> _searchNames(Map<String, dynamic> j) => [
        (j['translations'] as Map?)?['eng'],
        j['name'],
        j['slug'],
        ...(j['aliases'] as List? ?? const []),
      ];

  /// 3 exact, 2 prefix, 1 contains, 0 none: how well any of [names] matches
  /// [query], ignoring case, spaces and punctuation.
  static int matchScore(Iterable<Object?> names, String query) {
    final q = _norm(query);
    if (q.isEmpty) return 0;
    final ns = names.where((n) => n != null).map(_norm);
    if (ns.any((n) => n == q)) return 3;
    if (ns.any((n) => n.startsWith(q))) return 2;
    if (ns.any((n) => n.contains(q))) return 1;
    return 0;
  }

  /// TVDB ranks loose spellings ("Frieden") above the title typed
  /// ("Frieren: Beyond Journey's End" came 18th; anime suffer most), so
  /// hits are re-sorted by [matchScore], keeping TVDB's order within a score.
  /// Only shows and movies are kept.
  static List<Map<String, dynamic>> rankSearch(
      List<Map<String, dynamic>> rows, String query) {
    final kept = rows.where((j) {
      final id = (j['objectID'] ?? '') as String;
      return id.isEmpty || id.startsWith('series') || id.startsWith('movie');
    }).toList();
    final scored = [
      for (final (i, j) in kept.indexed) (matchScore(_searchNames(j), query), i, j)
    ];
    scored.sort((a, b) => a.$1 != b.$1 ? b.$1 - a.$1 : a.$2 - b.$2);
    return [for (final s in scored) s.$3];
  }

  /// Artwork lists for the poster/banner picker. TVDB artwork types:
  /// 2 = series poster, 3 = series background, 14 = movie poster,
  /// 15 = movie background.
  @override
  Future<List<String>> artworkUrls(String titleId,
      {required bool posters}) async {
    final ani = parseAniListId(titleId);
    if (ani != null) {
      // AniList exposes one cover + one banner; no picker gallery.
      final t = await titleById(titleId);
      return [
        if (posters && t.poster != null) t.poster!,
        if (!posters && t.banner != null) t.banner!,
      ];
    }
    final parsed = parseId(titleId);
    if (parsed == null) return const [];
    if (parsed.$1 == MediaKind.movie) {
      final ext = await tvdb.movieExtended(parsed.$2);
      final artworks =
          (ext['artworks'] as List? ?? const []).cast<Map<String, dynamic>>();
      final type = posters ? 14 : 15;
      return artworks
          .where((a) => a['type'] == type)
          .map((a) => TvdbApi.absoluteImage(a['image'] as String?))
          .whereType<String>()
          .take(24)
          .toList();
    }
    final artworks = await tvdb.seriesArtworks(parsed.$2);
    final type = posters ? 2 : 3;
    return artworks
        .where((a) => a['type'] == type)
        .map((a) => TvdbApi.absoluteImage(a['image'] as String?))
        .whereType<String>()
        .take(24)
        .toList();
  }

  final Map<String, Future<BrandArt>> _brandCache = {};

  /// Clear-logo, background and banner for the VHS shelf, by TVDB v4
  /// artwork type (`/artwork/types`): series 23 / 3 / 1, movies 25 / 15 /
  /// 16. AniList titles have no logo; their banner image serves as both
  /// background and banner.
  @override
  Future<BrandArt> brandArt(String titleId) =>
      _brandCache.putIfAbsent(titleId, () => _loadBrandArt(titleId));

  Future<BrandArt> _loadBrandArt(String titleId) async {
    BrandArt art;
    try {
      final ani = parseAniListId(titleId);
      final parsed = parseId(titleId);
      if (ani != null || parsed == null || !tvdb.isConfigured) {
        final t = await titleById(titleId);
        art = BrandArt(background: t.banner ?? t.poster, banner: t.banner);
      } else if (parsed.$1 == MediaKind.movie) {
        final ext = await tvdb.movieExtended(parsed.$2);
        final artworks = (ext['artworks'] as List? ?? const [])
            .cast<Map<String, dynamic>>();
        String? byType(int type) => TvdbApi.absoluteImage(artworks
            .firstWhere((a) => a['type'] == type,
                orElse: () => const {})['image'] as String?);
        art = BrandArt(
            clearLogo: byType(25), background: byType(15), banner: byType(16));
      } else {
        final artworks = await tvdb.seriesArtworks(parsed.$2);
        String? byType(int type) => TvdbApi.absoluteImage(artworks
            .firstWhere((a) => a['type'] == type,
                orElse: () => const {})['image'] as String?);
        art = BrandArt(
            clearLogo: byType(23), background: byType(3), banner: byType(1));
      }
      if (art.background == null) {
        final t = await titleById(titleId);
        art = BrandArt(
            clearLogo: art.clearLogo,
            background: t.banner ?? t.poster,
            banner: art.banner);
      }
    } catch (_) {
      art = const BrandArt();
    }
    return art;
  }

  // ---- Social/profile: account-local, no backend yet ----------------------
  // ---- Trakt community (docs/TRAKT_PLAN.md phase 4) ------------------------

  static const Duration _commentsFresh = Duration(minutes: 10);

  /// Trakt's path for a NextCue title: `shows/<traktId>` or
  /// `movies/<traktId>`; null for AniList titles or when Trakt doesn't
  /// know it.
  Future<String?> _traktPath(String titleId) async {
    final ids = _traktIds;
    final m = RegExp(r'^(series|movie)-(\d+)$').firstMatch(titleId);
    if (ids == null || m == null) return null;
    final tvdbId = int.parse(m.group(2)!);
    if (m.group(1) == 'series') {
      final id = await ids.traktShowId(tvdbId);
      return id == null ? null : 'shows/$id';
    }
    final imdb = (await titleById(titleId)).imdbId;
    final id = await ids.traktMovieId(tvdbId: tvdbId, imdbId: imdb);
    return id == null ? null : 'movies/$id';
  }

  /// A Trakt comment object as a [Comment]. Inline `[spoiler]` tags mark
  /// the whole comment as a spoiler (the card hides it until tapped).
  static Comment commentFromTrakt(Map<String, dynamic> j, {DateTime? now}) {
    final user = j['user'] as Map<String, dynamic>? ?? const {};
    final raw = j['comment'] as String? ?? '';
    final tagged = raw.contains('[spoiler]');
    final created = DateTime.tryParse(j['created_at'] as String? ?? '');
    return Comment(
      id: j['id'] as int?,
      user: (user['username'] ?? user['name'] ?? l10n.traktUser) as String,
      date: created == null ? '' : agoLabel(created, now: now),
      createdAt: created,
      body: raw.replaceAll(RegExp(r'\[/?spoiler\]'), ''),
      spoiler: (j['spoiler'] as bool? ?? false) || tagged,
      review: j['review'] as bool? ?? false,
      likes: j['likes'] as int? ?? 0,
      replies: j['replies'] as int? ?? 0,
      userRating: (j['user_stats'] as Map<String, dynamic>?)?['rating'] as int?,
    );
  }

  /// "now", "5m", "3h", "2d", then the date.
  static String agoLabel(DateTime t, {DateTime? now}) {
    final d = (now ?? DateTime.now()).difference(t);
    if (d.inMinutes < 1) return l10n.nowShort;
    if (d.inHours < 1) return l10n.minutesShort(d.inMinutes);
    if (d.inDays < 1) return l10n.hoursShort(d.inHours);
    if (d.inDays < 30) return l10n.daysShort(d.inDays);
    return '${t.day}. ${t.month}. ${t.year}';
  }

  List<Comment> _comments(Object? rows) => [
        for (final j in (rows as List? ?? const []).cast<Map<String, dynamic>>())
          commentFromTrakt(j),
      ];

  @override
  Future<List<Comment>> comments(String titleId,
      {String? episodeId, bool newest = false}) async {
    final path = await _traktPath(titleId);
    if (path == null) return const [];
    var where = path;
    if (episodeId != null) {
      // Episode ids are `series-<tvdb>:<season>:<number>` in TVDB's order;
      // Trakt's numbers can differ, so ask Trakt by the TVDB episode id.
      final p = episodeId.split(':');
      if (p.length != 3) return const [];
      (int, int)? trakts;
      try {
        final tvdbEp = await episodeTvdbId(episodeId);
        if (tvdbEp != null) trakts = await _traktIds!.traktEpisodeNumbers(tvdbEp);
      } catch (_) {
        // Lookup failed: TVDB's numbers are right for most shows.
      }
      final (s, n) = trakts ?? (int.parse(p[1]), int.parse(p[2]));
      where = '$path/seasons/$s/episodes/$n';
    }
    return _comments(await trakt!.get(
        '/$where/comments/${newest ? 'newest' : 'likes'}',
        query: {'limit': '50'},
        cacheFor: _commentsFresh));
  }

  @override
  Future<List<Comment>> replies(Comment parent) async {
    if (_traktIds == null || parent.id == null) return const [];
    return _comments(await trakt!.get('/comments/${parent.id}/replies',
        query: {'limit': '100'}, cacheFor: _commentsFresh));
  }

  /// What a new Trakt comment is attached to (`{show|episode|movie: {ids}}`).
  Future<Map<String, Object>?> _commentTarget(
      String titleId, String? episodeId) async {
    final m = RegExp(r'^(series|movie)-(\d+)$').firstMatch(titleId);
    if (m == null) return null;
    final tvdbId = int.parse(m.group(2)!);
    if (m.group(1) == 'movie') {
      final imdb = (await titleById(titleId)).imdbId;
      return {
        'movie': {'ids': TraktIds.movieIds(tvdbId: tvdbId, imdbId: imdb)}
      };
    }
    if (episodeId == null) {
      return {
        'show': {'ids': TraktIds.showIds(tvdbId)}
      };
    }
    final title = await titleById(titleId);
    for (final s in title.seasons) {
      for (final e in s.episodes) {
        final ids = e.id == episodeId ? TraktIds.episodeIds(e.tvdbId) : null;
        if (ids != null) return {'episode': {'ids': ids}};
      }
    }
    return null;
  }

  @override
  Future<Comment> postComment(String titleId, String text,
      {String? episodeId, Comment? parent, bool spoiler = false}) async {
    final api = trakt;
    if (_traktIds == null || api == null) {
      throw TraktException(0, l10n.traktNotSetUp);
    }
    final Object? posted;
    if (parent != null) {
      posted = await api.post('/comments/${parent.id}/replies',
          {'comment': text, 'spoiler': spoiler});
    } else {
      final target = await _commentTarget(titleId, episodeId);
      if (target == null) {
        throw TraktException(404, l10n.traktUnknownTitle);
      }
      posted = await api
          .post('/comments', {...target, 'comment': text, 'spoiler': spoiler});
    }
    return commentFromTrakt(posted as Map<String, dynamic>);
  }

  @override
  Future<void> likeComment(Comment comment, {required bool like}) async {
    final api = trakt;
    if (_traktIds == null || api == null || comment.id == null) return;
    like
        ? await api.post('/comments/${comment.id}/like', const {})
        : await api.delete('/comments/${comment.id}/like');
  }

  @override
  Future<(double, int)?> communityRating(String titleId) async {
    final path = await _traktPath(titleId);
    if (path == null) return null;
    final r = await trakt!.get('/$path/ratings',
        cacheFor: const Duration(hours: 6)) as Map<String, dynamic>?;
    final rating = (r?['rating'] as num?)?.toDouble();
    final votes = r?['votes'] as int? ?? 0;
    return rating == null || votes == 0 ? null : (rating, votes);
  }

  @override
  Future<List<MediaTitle>> anticipated(MediaKind kind) => _traktIds == null
      ? Future.value(const [])
      : _memoList('anticipated:${kind.name}',
          () => _traktList(kind, 'anticipated'));

  /// A Trakt list (`trending`, `anticipated`, `popular`) as rail tiles.
  Future<List<MediaTitle>> _traktList(MediaKind kind, String list) =>
      _traktTiles(kind, '/${kind == MediaKind.movie ? 'movies' : 'shows'}/$list',
          {'limit': '15'});

  /// Trakt items at [path] as rail tiles: Trakt names the titles, TVDB
  /// supplies the posters. Public lists are cached for an hour.
  Future<List<MediaTitle>> _traktTiles(
      MediaKind kind, String path, Map<String, String> query,
      {bool signedIn = false}) async {
    final movie = kind == MediaKind.movie;
    final rows = await trakt!.get(path,
            query: {'extended': 'full', ...query}, // full: genres
            signedIn: signedIn,
            cacheFor: signedIn ? null : const Duration(hours: 1))
        as List? ?? const [];
    final items = [
      for (final r in rows.cast<Map<String, dynamic>>())
        // trending/anticipated wrap the item; popular doesn't.
        (r[movie ? 'movie' : 'show'] as Map<String, dynamic>?) ?? r,
    ];
    final titles = await Future.wait(items.map((item) async {
      final id = await _traktIds!.nextcueId(item, movie: movie);
      if (id == null) return null;
      final num = int.parse(id.split('-').last);
      try {
        return _fromFilter(await tvdb.baseRecord(num, movie: movie), kind,
            name: item['title'] as String?,
            genres: [...(item['genres'] as List? ?? const []).cast<String>()]);
      } catch (_) {
        return null; // one missing record shouldn't empty the rail
      }
    }));
    return titles.whereType<MediaTitle>().toList();
  }

  @override
  Future<List<GroupInfo>> groups() async => const [];

  @override
  Future<GroupInfo> groupById(String id) async =>
      const GroupInfo(id: 'x', name: 'Group');

  @override
  Future<List<Person>> following() async {
    if (!_connected) return const [];
    Future<List<Map<String, dynamic>>> users(String path) async =>
        ((await trakt!.get(path, signedIn: true)) as List? ?? const [])
            .map((r) => (r as Map<String, dynamic>)['user'] as Map<String, dynamic>)
            .toList();
    final (following, followers) =
        await (users('/users/me/following'), users('/users/me/followers')).wait;
    String id(Map<String, dynamic> u) =>
        ((u['ids'] as Map?)?['slug'] ?? u['username']) as String;
    final followsYou = {for (final u in followers) id(u)};
    return [
      for (final u in following)
        Person(
          id: id(u),
          name: (u['name'] as String?)?.isNotEmpty == true
              ? u['name'] as String
              : u['username'] as String? ?? id(u),
          following: true,
          followsYou: followsYou.contains(id(u)),
        ),
    ];
  }

  Future<UserProfile>? _profile;

  /// The connected user's Trakt stats (real minutes watched, follows,
  /// comments); an empty profile when not connected.
  @override
  Future<UserProfile> profile() {
    if (!_connected) return Future.value(const UserProfile(name: ''));
    if (_profile != null) return _profile!;
    // Fresh for 10 minutes, then asked again.
    Timer(const Duration(minutes: 10), () => _profile = null);
    return _profile = () async {
      final st = await trakt!.get('/users/me/stats', signedIn: true)
          as Map<String, dynamic>? ?? const {};
      Map<String, dynamic> part(String k) =>
          st[k] as Map<String, dynamic>? ?? const {};
      final net = part('network');
      return UserProfile(
        name: '',
        following: net['following'] as int? ?? 0,
        followers: net['followers'] as int? ?? 0,
        comments: (part('episodes')['comments'] as int? ?? 0) +
            (part('shows')['comments'] as int? ?? 0) +
            (part('movies')['comments'] as int? ?? 0),
        stats: [
          StatCard(label: 'episodes', value: '${part('episodes')['watched'] ?? 0}'),
          StatCard(label: 'episodeMinutes', value: '${part('episodes')['minutes'] ?? 0}'),
          StatCard(label: 'movies', value: '${part('movies')['watched'] ?? 0}'),
          StatCard(label: 'movieMinutes', value: '${part('movies')['minutes'] ?? 0}'),
        ],
      );
    }();
  }

  @override
  Future<List<StatRow>> statTable(String key) async => const [];
}
