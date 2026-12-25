import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../state/app_state.dart';
import 'rate_limiter.dart';
import 'trakt_api.dart';
import 'trakt_ids.dart';

/// What can sync with Trakt; each has its own switch in Settings.
enum TraktCategory { history, ratings, watchlist, dropped, favorites }

/// Two-way Trakt sync (docs/TRAKT_PLAN.md sections 5-6, phase 7).
///
/// - **Outbox**: the user's own edits (via [UserEditSink]) are queued per
///   account, coalesced (an add and a remove of the same item cancel out;
///   for ratings the last value wins), and sent every few seconds as one
///   request per category, within Trakt's 1-write-per-second budget.
/// - **Pull**: `last_activities` says whether anything changed on Trakt;
///   if so each enabled category is fetched and merged. Changes that came
///   from Trakt are applied through [AppState.applyRemote], so they reach
///   Firestore but never this outbox (no double plays).
/// - **First connect** merges both ways: Trakt-only items come in, items
///   only in NextCue go out. Later pulls compare with the previous snapshot,
///   so something removed on Trakt is removed here, unless a local change
///   to that item is still waiting in the outbox.
class TraktSync extends ChangeNotifier implements UserEditSink {
  TraktSync({
    required this.api,
    required this.ids,
    required this.state,
    required this.isConnected,
    this.episodeTvdbId,
    this.movieImdbId,
    this.episodeKeys,
    this.flushDelay = const Duration(seconds: 5),
  });

  final TraktApi api;
  final TraktIds ids;
  final AppState state;
  final bool Function() isConnected;

  /// The TVDB episode id of `series-<tvdb>:<s>:<n>` (Trakt matches episodes
  /// by it); null falls back to show + season/number.
  final Future<int?> Function(String episodeId)? episodeTvdbId;

  /// A movie's IMDb id (Trakt knows movies by IMDb more reliably).
  final Future<String?> Function(String movieId)? movieImdbId;

  /// A show's episodes as TVDB episode id -> NextCue episode id. Pulled
  /// history is translated through it, because Trakt's season/number can
  /// differ from TVDB's. Without it, Trakt's numbers are used as they are.
  final Future<Map<int, String>> Function(String showId)? episodeKeys;
  final Duration flushDelay;

  /// Decision 5: history, ratings, watchlist and dropped on; favorites off.
  static const Map<TraktCategory, bool> defaults = {
    TraktCategory.history: true,
    TraktCategory.ratings: true,
    TraktCategory.watchlist: true,
    TraktCategory.dropped: true,
    TraktCategory.favorites: false,
  };

  SharedPreferences? _prefs;
  String? _uid;
  final List<Map<String, Object?>> _outbox = [];
  final Map<TraktCategory, bool> _enabled = {...defaults};
  Timer? _timer;
  bool _flushing = false;
  final Set<Map<String, Object?>> _sending = Set.identity();
  bool _pulling = false;

  DateTime? lastSync;
  String? lastError;

  /// HTTP 420 per category: the free account's limit, shown in Settings.
  final Map<TraktCategory, String> limits = {};

  int get pending => _outbox.length;
  bool get busy => _flushing || _pulling;
  bool enabled(TraktCategory c) => _enabled[c]!;

  /// Auto-sync (default on): edits go to Trakt within seconds, and Trakt is
  /// pulled on connect, on app open and every 15 minutes. Off: nothing
  /// syncs until the user taps Sync now (edits wait in the outbox).
  bool get autoSync => _autoSync;
  bool _autoSync = true;
  Future<void> setAutoSync(bool on) async {
    _autoSync = on;
    notifyListeners();
    await _prefs?.setBool(_k('auto'), on);
    if (on) unawaited(pull());
  }

  String _k(String k) => 'nextcue.trakt.$_uid.$k';

  /// Loads this account's outbox, switches and sync state.
  void bind(String uid, SharedPreferences prefs) {
    _timer?.cancel();
    _timer = null; // a cancelled timer left here would block every later one
    _uid = uid;
    _prefs = prefs;
    _outbox
      ..clear()
      ..addAll([
        for (final o in jsonDecode(prefs.getString(_k('outbox')) ?? '[]') as List)
          Map<String, Object?>.from(o as Map),
      ]);
    final saved =
        jsonDecode(prefs.getString(_k('enabled')) ?? '{}') as Map<String, dynamic>;
    for (final c in TraktCategory.values) {
      _enabled[c] = saved[c.name] as bool? ?? defaults[c]!;
    }
    _autoSync = prefs.getBool(_k('auto')) ?? true;
    final last = prefs.getInt(_k('lastSync'));
    lastSync = last == null ? null : DateTime.fromMillisecondsSinceEpoch(last);
    lastError = null;
    limits.clear();
    notifyListeners();
  }

  /// Signed out, or an account that may not sync (the demo): stop syncing
  /// without touching the previous account's saved sync state.
  void unbind() {
    _timer?.cancel();
    _timer = null;
    _uid = null;
    _outbox.clear();
    lastError = null;
    limits.clear();
    notifyListeners();
  }

  void setEnabled(TraktCategory c, bool on) {
    _enabled[c] = on;
    if (!on) _outbox.removeWhere((o) => o['c'] == c.name);
    unawaited(_prefs?.setString(
        _k('enabled'), jsonEncode({for (final e in _enabled.entries) e.key.name: e.value})));
    _saveOutbox();
    notifyListeners();
  }

  /// Forgets everything Trakt-related for this account (after disconnect):
  /// the next connection starts with a fresh both-ways merge.
  Future<void> reset() async {
    _timer?.cancel();
    _timer = null;
    _outbox.clear();
    limits.clear();
    lastSync = null;
    lastError = null;
    final p = _prefs;
    if (p != null && _uid != null) {
      for (final k in p.getKeys().where((k) => k.startsWith('nextcue.trakt.$_uid.') &&
          !k.endsWith('.enabled')).toList()) {
        await p.remove(k);
      }
    }
    notifyListeners();
  }

  // ---- outbox ---------------------------------------------------------------

  static bool _syncable(String key) => !key.contains('-al-'); // AniList: phase 9

  void _queue(TraktCategory c, String key, bool add, {int? at, int? rating}) {
    if (_uid == null || !enabled(c) || !_syncable(key)) return;
    final i = _outbox.indexWhere((o) => o['c'] == c.name && o['k'] == key);
    if (i >= 0) {
      final old = _outbox.removeAt(i);
      // Added then removed (or the reverse) before Trakt saw it: nothing
      // to send. Ratings just take the newest value. An op already being
      // sent can't be taken back, so the opposite op must still go out.
      if (c != TraktCategory.ratings &&
          old['a'] != add &&
          !_sending.contains(old)) {
        _saveOutbox();
        return;
      }
    }
    _outbox.add({
      'c': c.name,
      'k': key,
      'a': add,
      if (at != null) 'at': at,
      if (rating != null) 'r': rating,
    });
    _saveOutbox();
    if (!_autoSync) return;
    _timer ??= Timer(flushDelay, () {
      _timer = null;
      unawaited(flush());
    });
  }

  void _saveOutbox() {
    if (_uid != null) {
      unawaited(_prefs?.setString(_k('outbox'), jsonEncode(_outbox)));
    }
  }

  // UserEditSink: only the user's own edits arrive here.
  @override
  void watched(String episodeId, bool watched, DateTime? at) {
    if (isConnected()) {
      _queue(TraktCategory.history, episodeId, watched,
          at: at?.millisecondsSinceEpoch);
    }
  }

  @override
  void rated(String id, int? outOfTen) {
    if (isConnected()) {
      _queue(TraktCategory.ratings, id, outOfTen != null, rating: outOfTen);
    }
  }

  @override
  void favorite(String titleId, bool on) {
    if (isConnected()) _queue(TraktCategory.favorites, titleId, on);
  }

  @override
  void status(String titleId, TrackStatus? from, TrackStatus? to) {
    if (!isConnected()) return;
    final movie = titleId.startsWith('movie-');
    if (to == TrackStatus.planToWatch) {
      _queue(TraktCategory.watchlist, titleId, true);
    } else if (from == TrackStatus.planToWatch) {
      _queue(TraktCategory.watchlist, titleId, false);
    }
    if (!movie) {
      if (to == TrackStatus.stopped) {
        _queue(TraktCategory.dropped, titleId, true);
      } else if (from == TrackStatus.stopped) {
        _queue(TraktCategory.dropped, titleId, false);
      }
    } else if (to == TrackStatus.completed) {
      // A movie's play is its "completed" status.
      _queue(TraktCategory.history, titleId, true,
          at: DateTime.now().millisecondsSinceEpoch);
    } else if (from == TrackStatus.completed &&
        (to == TrackStatus.watching || to == TrackStatus.planToWatch)) {
      // Moved back to "not seen": remove the play. Untracking or stopping
      // never deletes history.
      _queue(TraktCategory.history, titleId, false);
    }
  }

  static String _path(TraktCategory c, bool add) => switch (c) {
        TraktCategory.history => add ? '/sync/history' : '/sync/history/remove',
        TraktCategory.ratings => add ? '/sync/ratings' : '/sync/ratings/remove',
        TraktCategory.watchlist =>
          add ? '/sync/watchlist' : '/sync/watchlist/remove',
        TraktCategory.favorites =>
          add ? '/sync/favorites' : '/sync/favorites/remove',
        TraktCategory.dropped =>
          add ? '/users/hidden/dropped' : '/users/hidden/dropped/remove',
      };

  static final _episodeKey = RegExp(r'^series-(\d+):(\d+):(\d+)$');
  static final _showKey = RegExp(r'^series-(\d+)$');
  static final _movieKey = RegExp(r'^movie-(\d+)$');

  /// The Trakt sync body for a batch of queued items.
  Future<Map<String, Object>> body(List<Map<String, Object?>> ops, bool add) async {
    final episodes = <Map<String, Object>>[];
    final shows = <Map<String, Object>>[];
    final movies = <Map<String, Object>>[];
    final byShow = <int, Map<String, Object>>{}; // season/number fallback
    for (final o in ops) {
      final key = o['k'] as String;
      final at = o['at'] as int?;
      final extra = <String, Object>{
        if (add && at != null)
          'watched_at':
              DateTime.fromMillisecondsSinceEpoch(at, isUtc: true).toIso8601String(),
        if (add && o['r'] != null) 'rating': o['r']!,
      };
      final ep = _episodeKey.firstMatch(key);
      if (ep != null) {
        final tvdb = await episodeTvdbId?.call(key);
        if (tvdb != null) {
          episodes.add({'ids': {'tvdb': tvdb}, ...extra});
          continue;
        }
        final showId = int.parse(ep[1]!);
        final show = byShow.putIfAbsent(showId,
            () => {'ids': {'tvdb': showId}, 'seasons': <Map<String, Object>>[]});
        final seasons = show['seasons'] as List<Map<String, Object>>;
        final number = int.parse(ep[2]!);
        var season = seasons.where((s) => s['number'] == number).firstOrNull;
        if (season == null) {
          season = {'number': number, 'episodes': <Map<String, Object>>[]};
          seasons.add(season);
        }
        (season['episodes'] as List<Map<String, Object>>)
            .add({'number': int.parse(ep[3]!), ...extra});
        continue;
      }
      final show = _showKey.firstMatch(key);
      if (show != null) {
        shows.add({'ids': TraktIds.showIds(int.parse(show[1]!)), ...extra});
        continue;
      }
      final movie = _movieKey.firstMatch(key);
      if (movie != null) {
        final imdb = await movieImdbId?.call(key);
        movies.add({
          'ids': TraktIds.movieIds(tvdbId: int.parse(movie[1]!), imdbId: imdb),
          ...extra,
        });
      }
    }
    return {
      if (episodes.isNotEmpty) 'episodes': episodes,
      if (shows.isNotEmpty || byShow.isNotEmpty)
        'shows': [...shows, ...byShow.values],
      if (movies.isNotEmpty) 'movies': movies,
    };
  }

  /// Sends the outbox: one request per category and direction.
  Future<void> flush({bool force = false}) async {
    _timer?.cancel();
    _timer = null;
    if (!_autoSync && !force) return;
    if (_flushing || _outbox.isEmpty || !isConnected()) return;
    _flushing = true;
    notifyListeners();
    try {
      final groups = <(TraktCategory, bool), List<Map<String, Object?>>>{};
      for (final o in List.of(_outbox)) {
        final c = TraktCategory.values.byName(o['c'] as String);
        groups.putIfAbsent((c, o['a'] as bool), () => []).add(o);
      }
      for (final MapEntry(key: (c, add), value: ops) in groups.entries) {
        _sending.addAll(ops);
        try {
          final b = await body(ops, add);
          if (b.isNotEmpty) await api.post(_path(c, add), b);
          limits.remove(c);
        } on TraktLimitException catch (e) {
          // Over the free account's limit: retrying can't help.
          limits[c] = e.message;
        }
        _outbox.removeWhere(ops.contains);
      }
      lastError = null;
    } on TraktException catch (e) {
      lastError = e.message; // kept in the outbox for the next try
    } catch (e, st) {
      lastError = _describe(e, st);
    } finally {
      _sending.clear();
      _flushing = false;
      _saveOutbox();
      notifyListeners();
    }
  }

  // ---- pull -------------------------------------------------------------------

  static int? _ms(Object? iso) =>
      DateTime.tryParse(iso as String? ?? '')?.millisecondsSinceEpoch;

  /// What Trakt has for [c], as NextCue id -> value (time watched, rating,
  /// or 1 for membership).
  Future<Map<String, int>> remote(TraktCategory c) async {
    final out = <String, int>{};
    Future<List<Map<String, dynamic>>> list(String path,
            [Map<String, String>? query]) async =>
        ((await api.get(path, query: query, signedIn: true)) as List? ?? const [])
            .cast<Map<String, dynamic>>();
    Future<void> addItem(Map<String, dynamic> row, int value) async {
      final type = row['type'] as String?;
      if (type == 'movie') {
        final id = await ids.nextcueId(row['movie'] as Map<String, dynamic>, movie: true);
        if (id != null) out[id] = value;
      } else if (type == 'show') {
        final id = await ids.nextcueId(row['show'] as Map<String, dynamic>, movie: false);
        if (id != null) out[id] = value;
      } else if (type == 'episode') {
        final show = await ids.nextcueId(row['show'] as Map<String, dynamic>, movie: false);
        final e = row['episode'] as Map<String, dynamic>;
        if (show != null) out['$show:${e['season']}:${e['number']}'] = value;
      }
    }

    switch (c) {
      case TraktCategory.history:
        for (final s in await list('/sync/watched/shows')) {
          final showObj = s['show'] as Map<String, dynamic>;
          final show = await ids.nextcueId(showObj, movie: false);
          if (show == null) continue;
          final keyOf = await _renumbering(show, (showObj['ids'] as Map?)?['trakt']);
          for (final season in (s['seasons'] as List? ?? const []).cast<Map<String, dynamic>>()) {
            for (final e in (season['episodes'] as List? ?? const []).cast<Map<String, dynamic>>()) {
              final se = '${season['number']}:${e['number']}';
              // Specials (season 0) are folded out of NextCue's seasons.
              final key = keyOf != null
                  ? keyOf(se)
                  : (season['number'] == 0 ? null : '$show:$se');
              if (key != null) out[key] = _ms(e['last_watched_at']) ?? 0;
            }
          }
        }
        for (final m in await list('/sync/watched/movies')) {
          final id = await ids.nextcueId(m['movie'] as Map<String, dynamic>, movie: true);
          if (id != null) out[id] = _ms(m['last_watched_at']) ?? 0;
        }
      case TraktCategory.ratings:
        for (final r in await list('/sync/ratings')) {
          await addItem(r, r['rating'] as int? ?? 0);
        }
      case TraktCategory.watchlist:
        for (final r in await list('/sync/watchlist')) {
          await addItem(r, 1);
        }
      case TraktCategory.favorites:
        for (final r in await list('/sync/favorites')) {
          await addItem(r, 1);
        }
      case TraktCategory.dropped:
        for (final r in await list('/users/hidden/dropped', {'limit': '1000'})) {
          await addItem({...r, 'type': 'show'}, 1);
        }
    }
    return out;
  }

  /// Trakt `"season:number"` -> NextCue episode id for [show], via TVDB
  /// episode ids; null when either side can't say (then Trakt's numbers
  /// are used as they are).
  Future<String? Function(String)?> _renumbering(String show, Object? traktId) async {
    final keys = episodeKeys;
    if (keys == null || traktId is! int) return null;
    try {
      final (theirs, ours) = await (ids.traktNumbering(traktId), keys(show)).wait;
      if (theirs.isEmpty || ours.isEmpty) return null;
      return (se) {
        final tvdb = theirs[se];
        return tvdb == null ? null : ours[tvdb];
      };
    } catch (_) {
      return null;
    }
  }

  /// What NextCue has for [c], in the same form as [remote].
  Map<String, int> local(TraktCategory c) {
    final s = state;
    switch (c) {
      case TraktCategory.history:
        return {
          for (final id in s.watchedIds)
            if (_syncable(id)) id: s.watchedAt(id)?.millisecondsSinceEpoch ?? 0,
          for (final e in s.statuses.entries)
            if (e.key.startsWith('movie-') && e.value == TrackStatus.completed &&
                _syncable(e.key))
              e.key: s.lastWatchedAt(e.key)?.millisecondsSinceEpoch ?? 0,
        };
      case TraktCategory.ratings:
        return {
          for (final e in s.ratings.entries)
            if (_syncable(e.key)) e.key: e.value
        };
      case TraktCategory.watchlist:
        return {
          for (final e in s.statuses.entries)
            if (e.value == TrackStatus.planToWatch && _syncable(e.key)) e.key: 1
        };
      case TraktCategory.dropped:
        return {
          for (final e in s.statuses.entries)
            if (e.value == TrackStatus.stopped &&
                e.key.startsWith('series-') &&
                _syncable(e.key))
              e.key: 1
        };
      case TraktCategory.favorites:
        return {
          for (final id in s.favoriteIds)
            if (_syncable(id)) id: 1
        };
    }
  }

  void _applyAdd(TraktCategory c, String key, int value) {
    final s = state;
    switch (c) {
      case TraktCategory.history:
        if (key.startsWith('movie-')) {
          if (s.statusOf(key) != TrackStatus.completed) {
            s.setStatus(key, TrackStatus.completed);
          }
        } else if (!s.isWatched(key)) {
          s.restoreWatched(
              key, value > 0 ? DateTime.fromMillisecondsSinceEpoch(value) : null);
          final show = key.substring(0, key.indexOf(':'));
          if (s.statusOf(show) == null) s.setStatus(show, TrackStatus.watching);
        }
      case TraktCategory.ratings:
        if (s.ratingOf(key) != value && value >= 1) s.rate(key, value);
      case TraktCategory.watchlist:
        if (s.statusOf(key) == null) s.setStatus(key, TrackStatus.planToWatch);
      case TraktCategory.dropped:
        s.setStatus(key, TrackStatus.stopped);
      case TraktCategory.favorites:
        if (!s.isFavorite(key)) s.toggleFavorite(key);
    }
  }

  void _applyRemove(TraktCategory c, String key) {
    final s = state;
    switch (c) {
      case TraktCategory.history:
        if (key.startsWith('movie-')) {
          if (s.statusOf(key) == TrackStatus.completed) s.setStatus(key, null);
        } else if (s.isWatched(key)) {
          s.setWatched(key, false);
        }
      case TraktCategory.ratings:
        s.unrate(key);
      case TraktCategory.watchlist:
        if (s.statusOf(key) == TrackStatus.planToWatch) s.setStatus(key, null);
      case TraktCategory.dropped:
        if (s.statusOf(key) == TrackStatus.stopped) {
          s.setStatus(key, s.watchedCountFor(key) > 0 ? TrackStatus.watching : null);
        }
      case TraktCategory.favorites:
        if (s.isFavorite(key)) s.toggleFavorite(key);
    }
  }

  /// Merges one category. [first] = the first sync of this connection.
  Future<void> _merge(TraktCategory c, Map<String, int> remote, bool first) async {
    final p = _prefs!;
    // History keys were Trakt's numbering before they were translated to
    // NextCue's; a new snapshot name starts that comparison clean instead
    // of reading old keys as removals.
    final snapKey = _k(c == TraktCategory.history ? 'snap.history.v2' : 'snap.${c.name}');
    final previous = (jsonDecode(p.getString(snapKey) ?? '{}') as Map<String, dynamic>)
        .map((k, v) => MapEntry(k, v as int));
    final pendingKeys = {
      for (final o in _outbox)
        if (o['c'] == c.name) o['k'] as String
    };
    final here = local(c);
    state.applyRemote(() {
      for (final e in remote.entries) {
        if (pendingKeys.contains(e.key)) continue;
        // First sync: take what NextCue lacks (a NextCue rating beats a
        // differing Trakt one). Later: take what changed since last pull.
        final isNew = first
            ? !here.containsKey(e.key)
            : previous[e.key] != e.value;
        if (isNew) _applyAdd(c, e.key, e.value);
      }
      if (!first) {
        for (final k in previous.keys) {
          if (!remote.containsKey(k) && !pendingKeys.contains(k)) {
            _applyRemove(c, k);
          }
        }
      }
    });
    if (first) {
      // Merge both ways: what only NextCue has goes to Trakt; for ratings
      // that differ, the NextCue rating wins.
      for (final e in here.entries) {
        final theirs = remote[e.key];
        final send = c == TraktCategory.ratings ? theirs != e.value : theirs == null;
        if (send) {
          _queue(c, e.key, true,
              at: c == TraktCategory.history && e.value > 0 ? e.value : null,
              rating: c == TraktCategory.ratings ? e.value : null);
        }
      }
    }
    await p.setString(snapKey, jsonEncode(remote));
  }

  /// Pulls from Trakt (after pushing what is queued). Only categories that
  /// are switched on; nothing at all when `last_activities` is unchanged,
  /// unless [force].
  Future<void> pull({bool force = false}) async {
    if (_uid == null || _pulling || !isConnected()) return;
    if (!_autoSync && !force) return;
    // Trakt calls are slow; if the user signs into another account meanwhile,
    // this account's Trakt lists must not land in the new one.
    final uid = _uid;
    bool stale() => _uid != uid || state.uid != uid;
    _pulling = true;
    notifyListeners();
    try {
      await flush(force: force);
      final act = await api.get('/sync/last_activities', signedIn: true)
          as Map<String, dynamic>?;
      final stamp = act?['all'] as String? ?? '';
      final p = _prefs!;
      final first = !(p.getBool(_k('imported')) ?? false);
      if (force || first || stamp != p.getString(_k('activity'))) {
        for (final c in TraktCategory.values.where(enabled)) {
          final items = await remote(c);
          if (stale()) return;
          await _merge(c, items, first);
        }
        if (stale()) return;
        await p.setBool(_k('imported'), true);
        await p.setString(_k('activity'), stamp);
      }
      lastSync = DateTime.now();
      await p.setInt(_k('lastSync'), lastSync!.millisecondsSinceEpoch);
      lastError = null;
    } on TraktException catch (e) {
      lastError = e.message;
    } catch (e, st) {
      lastError = _describe(e, st);
    } finally {
      _pulling = false;
      notifyListeners();
    }
    await flush(force: force); // what the first merge queued for Trakt
  }

  /// A readable reason for a failed sync. Only network failures are
  /// "could not reach"; anything else is logged so it can't hide again.
  static String _describe(Object e, StackTrace st) {
    if (e is TimeoutException || e is http.ClientException) {
      return 'Could not reach Trakt. Check your connection and try again.';
    }
    if (e is RateLimitedException) {
      return 'Too many requests right now. Sync will retry shortly.';
    }
    debugPrint('Trakt sync failed: $e\n$st');
    return 'Sync hit a problem (${e.runtimeType}). It will retry automatically.';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
