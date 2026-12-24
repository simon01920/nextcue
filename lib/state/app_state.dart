import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/cloud_sync.dart';
import '../theme/tokens.dart';

/// Per-show tracking status, mirroring the source app's overflow-menu states.
enum TrackStatus { watching, planToWatch, stopped, completed }

/// Gets the user's own edits, for a mirror such as Trakt
/// (docs/TRAKT_PLAN.md section 5). Only edits the user makes on this device
/// arrive here: changes merged from Firestore or applied from Trakt
/// ([AppState.applyRemote]) never do, so nothing is pushed back twice.
abstract class UserEditSink {
  void watched(String episodeId, bool watched, DateTime? at);
  void rated(String id, int? outOfTen);
  void status(String titleId, TrackStatus? from, TrackStatus? to);
  void favorite(String titleId, bool on);
}

TrackStatus? trackStatusFrom(String? s) {
  for (final v in TrackStatus.values) {
    if (v.name == s) return v;
  }
  return null;
}

/// Account-scoped interactive state, persisted to shared_preferences under a
/// per-uid namespace so every registered account keeps its own watch-state,
/// statuses, ratings, reactions and artwork choices.
class AppState extends ChangeNotifier {
  AppState({this.cloud, this.cloudDebounce = const Duration(seconds: 3)});

  /// Remote copy of the account's state (Firestore once Firebase is
  /// configured). Null keeps everything on-device, exactly as before.
  final CloudSync? cloud;

  /// How long edits gather before one cloud write: rapid swiping becomes a
  /// single document write, which keeps well inside the free daily quota.
  final Duration cloudDebounce;

  /// Receives the user's edits (Trakt sync); null = no mirror.
  UserEditSink? sink;
  bool _remote = false;
  UserEditSink? get _userSink => _remote ? null : sink;

  /// Runs [fn] (calls to the normal mutators) as changes that came from
  /// elsewhere: saved and sent to Firestore like any edit, but not handed
  /// to [sink].
  void applyRemote(void Function() fn) {
    final was = _remote;
    _remote = true;
    try {
      fn();
    } finally {
      _remote = was;
    }
  }

  SharedPreferences? _prefs;
  String _uid = 'anon';

  ThemeMode _themeMode = ThemeMode.dark;
  final Set<String> _watchedEpisodes = {};
  final Set<String> _favorites = {};
  final Set<String> _services = {}; // streaming services the user has
  final Set<String> _hiddenNetworks = {}; // Upcoming network filter
  bool _upcomingHideWatched = false;
  bool _cloudReady = true;
  Map<String, dynamic> _taste = const {};
  final Map<String, int> _episodeRatings = {};
  final Map<String, String> _reactions = {};
  final Map<String, String> _devices = {}; // episodeId -> device label
  final Map<String, String> _favChars = {}; // episodeId -> character name
  final Map<String, int> _lastWatchedAt = {}; // titleId -> epoch ms
  final Map<String, int> _watchedAt = {}; // episodeId -> epoch ms
  final Map<String, TrackStatus> _statuses = {}; // titleId -> status
  final Map<String, String> _posterOverride = {}; // titleId -> url
  final Map<String, String> _bannerOverride = {};

  String get uid => _uid;
  ThemeMode get themeMode => _themeMode;

  /// Monotonic change counter so list screens can cheaply memoize futures.
  int revision = 0;

  String _k(String key) => 'bingely.$_uid.$key';

  /// Bind this state to an account and load its persisted data.
  Future<void> bind(String uid) async {
    // Writes still queued for the previous account must land under *its*
    // namespace before the uid changes.
    await _flush();
    await _flushCloud();
    _uid = uid;
    _prefs ??= await SharedPreferences.getInstance();
    final p = _prefs!;
    _loadFromPrefs(p);
    notifyListeners();

    // Local data paints first; the cloud copy is merged when it arrives so
    // startup never waits on the network.
    _cloudReady = cloud == null;
    if (cloud != null) {
      unawaited(_pullCloud(uid).whenComplete(() {
        if (uid != _uid) return;
        _cloudReady = true;
        notifyListeners();
      }));
    }
  }

  void _loadFromPrefs(SharedPreferences p) {
    _watchedEpisodes
      ..clear()
      ..addAll(p.getStringList(_k('watched')) ?? const []);
    _favorites
      ..clear()
      ..addAll(p.getStringList(_k('favorites')) ?? const []);
    _services
      ..clear()
      ..addAll(p.getStringList(_k('services')) ?? const []);
    _hiddenNetworks
      ..clear()
      ..addAll(p.getStringList(_k('hiddenNetworks')) ?? const []);
    _upcomingHideWatched = p.getBool(_k('upcomingHideWatched')) ?? false;
    try {
      _taste = jsonDecode(p.getString(_k('taste')) ?? '{}') as Map<String, dynamic>;
    } catch (_) {
      _taste = const {};
    }
    final (ratings, migrated) = migrateRatings(
        jsonDecode(p.getString(_k('ratings')) ?? '{}') as Map<String, dynamic>);
    _episodeRatings
      ..clear()
      ..addAll(ratings);
    // Save the doubled map locally so it is never doubled twice. The cloud
    // copy is left alone: it may be newer, and it migrates the same way
    // when pulled (it has no marker either).
    if (migrated) {
      _dirty.add('ratings');
      _scheduleSave();
    }
    _reactions
      ..clear()
      ..addAll((jsonDecode(p.getString(_k('reactions')) ?? '{}')
              as Map<String, dynamic>)
          .map((k, v) => MapEntry(k, v as String)));
    _devices
      ..clear()
      ..addAll((jsonDecode(p.getString(_k('devices')) ?? '{}')
              as Map<String, dynamic>)
          .map((k, v) => MapEntry(k, v as String)));
    _favChars
      ..clear()
      ..addAll((jsonDecode(p.getString(_k('favChars')) ?? '{}')
              as Map<String, dynamic>)
          .map((k, v) => MapEntry(k, v as String)));
    _lastWatchedAt
      ..clear()
      ..addAll((jsonDecode(p.getString(_k('lastWatched')) ?? '{}')
              as Map<String, dynamic>)
          .map((k, v) => MapEntry(k, v as int)));
    _watchedAt
      ..clear()
      ..addAll((jsonDecode(p.getString(_k('watchedAt')) ?? '{}')
              as Map<String, dynamic>)
          .map((k, v) => MapEntry(k, v as int)));
    _watchedPerTitle.clear();
    for (final id in _watchedEpisodes) {
      _bumpTitleCount(id, 1);
    }
    // Resume the monotonic stamp above anything already persisted, so
    // history ordering survives a restart.
    _lastStampMs = _watchedAt.values.fold<int>(0, (a, b) => a > b ? a : b);
    _statuses.clear();
    (jsonDecode(p.getString(_k('statuses')) ?? '{}') as Map<String, dynamic>)
        .forEach((k, v) {
      final st = trackStatusFrom(v as String?);
      if (st != null) _statuses[k] = st;
    });
    _posterOverride
      ..clear()
      ..addAll((jsonDecode(p.getString(_k('posters')) ?? '{}')
              as Map<String, dynamic>)
          .map((k, v) => MapEntry(k, v as String)));
    _bannerOverride
      ..clear()
      ..addAll((jsonDecode(p.getString(_k('banners')) ?? '{}')
              as Map<String, dynamic>)
          .map((k, v) => MapEntry(k, v as String)));
    final mode = p.getInt(_k('themeMode')) ?? ThemeMode.dark.index;
    _themeMode = ThemeMode.values[mode.clamp(0, ThemeMode.values.length - 1)];
  }

  // Cloud sync ---------------------------------------------------------------

  /// Every key that is persisted (locally and in the cloud).
  static const List<String> persistedKeys = [
    'watched',
    'favorites',
    'ratings',
    'reactions',
    'devices',
    'favChars',
    'lastWatched',
    'watchedAt',
    'statuses',
    'posters',
    'banners',
    'themeMode',
  ];

  final Set<String> _cloudDirty = {};
  Timer? _cloudTimer;

  /// The persisted value for [key], in the shape stored on disk.
  Object _rawValue(String key) => switch (key) {
        'watched' => _watchedEpisodes.toList(),
        'favorites' => _favorites.toList(),
        'themeMode' => _themeMode.index,
        _ => _encode(key),
      };

  Future<void> _pullCloud(String uid) async {
    final remote = await cloud!.load(uid);
    final p = _prefs;
    if (p == null || uid != _uid) return; // account changed meanwhile
    if (remote == null) {
      // First sign-in for this account (or offline): upload what this
      // device has so the next device starts from it.
      _cloudDirty.addAll(persistedKeys);
      _scheduleCloud();
      return;
    }
    // Remote wins, except for keys edited on this device since binding;
    // those are still queued for upload and stay as they are.
    var changed = false;
    for (final key in persistedKeys) {
      if (_cloudDirty.contains(key) || _dirty.contains(key)) continue;
      final v = remote[key];
      try {
        if (v is List) {
          await p.setStringList(_k(key), v.map((e) => '$e').toList());
        } else if (v is int) {
          await p.setInt(_k(key), v);
        } else if (v is String) {
          jsonDecode(v); // reject a corrupt field rather than load it
          await p.setString(_k(key), v);
        } else {
          continue;
        }
        changed = true;
      } catch (_) {
        // Skip a malformed field; the local value stays.
      }
    }
    if (!changed || uid != _uid) return;
    _loadFromPrefs(p);
    revision++;
    notifyListeners();
  }

  void _scheduleCloud() {
    if (cloud == null) return;
    _cloudTimer?.cancel();
    _cloudTimer = Timer(cloudDebounce, () => unawaited(_flushCloud()));
  }

  Future<void> _flushCloud() async {
    _cloudTimer?.cancel();
    _cloudTimer = null;
    final c = cloud;
    if (c == null || _cloudDirty.isEmpty || _uid == 'anon') return;
    final payload = {for (final k in _cloudDirty) k: _rawValue(k)};
    _cloudDirty.clear();
    try {
      await c.save(_uid, payload);
    } catch (_) {
      // Firestore queues offline writes itself; anything else is retried
      // with the next edit.
      _cloudDirty.addAll(payload.keys);
    }
  }

  /// Deletes everything stored for [uid], in the cloud and on this device
  /// (account deletion). Pending edits are dropped, not uploaded.
  Future<void> eraseAccount(String uid) async {
    _cloudTimer?.cancel();
    _cloudDirty.clear();
    _dirty.clear();
    await cloud?.delete(uid);
    final p = _prefs ?? await SharedPreferences.getInstance();
    for (final k in p.getKeys().where((k) => k.startsWith('bingely.$uid.')).toList()) {
      await p.remove(k);
    }
  }

  /// Sends queued edits now (e.g. before sign-out or when the app pauses).
  Future<void> syncNow() async {
    await _flush();
    await _flushCloud();
  }

  @override
  void dispose() {
    _cloudTimer?.cancel();
    super.dispose();
  }

  /// One-shot per-account flag: true only the first time [key] is claimed.
  Future<bool> claimOnce(String key) async {
    _prefs ??= await SharedPreferences.getInstance();
    final p = _prefs!;
    if (p.getBool(_k(key)) ?? false) return false;
    await p.setBool(_k(key), true);
    return true;
  }

  /// Persisted keys changed since the last write. Mutations only mark what
  /// they touched, and writes are coalesced to one per frame/microtask, so
  /// "mark whole season" or rapid swiping re-encodes one map once instead of
  /// re-serializing every map on every tap.
  final Set<String> _dirty = {};
  Future<void>? _pendingSave;

  String _encode(String key) => switch (key) {
        'ratings' => jsonEncode({..._episodeRatings, ratingScaleKey: 10}),
        'reactions' => jsonEncode(_reactions),
        'devices' => jsonEncode(_devices),
        'favChars' => jsonEncode(_favChars),
        'lastWatched' => jsonEncode(_lastWatchedAt),
        'watchedAt' => jsonEncode(_watchedAt),
        'statuses' => jsonEncode(_statuses.map((k, v) => MapEntry(k, v.name))),
        'posters' => jsonEncode(_posterOverride),
        'banners' => jsonEncode(_bannerOverride),
        _ => throw ArgumentError(key),
      };

  Future<void> _flush() async {
    final p = _prefs;
    if (p == null || _dirty.isEmpty) return;
    final keys = _dirty.toList();
    _dirty.clear();
    for (final key in keys) {
      switch (key) {
        case 'watched':
          await p.setStringList(_k(key), _watchedEpisodes.toList());
        case 'favorites':
          await p.setStringList(_k(key), _favorites.toList());
        case 'services':
          await p.setStringList(_k(key), _services.toList());
        case 'themeMode':
          await p.setInt(_k(key), _themeMode.index);
        default:
          await p.setString(_k(key), _encode(key));
      }
    }
  }

  void _scheduleSave() {
    _pendingSave ??= Future<void>.microtask(() async {
      _pendingSave = null;
      await _flush();
    });
  }

  /// Applies [fn], marks [keys] for persistence and notifies once.
  void _mutate(List<String> keys, void Function() fn) {
    fn();
    _dirty.addAll(keys);
    _cloudDirty.addAll(keys);
    revision++;
    notifyListeners();
    _scheduleSave();
    _scheduleCloud();
  }

  // Per-title watched counts, kept in step with _watchedEpisodes so list
  // screens don't scan every watched episode for every row they paint.
  final Map<String, int> _watchedPerTitle = {};

  static String _titleOf(String episodeId) {
    final i = episodeId.indexOf(':');
    return i < 0 ? episodeId : episodeId.substring(0, i);
  }

  void _bumpTitleCount(String episodeId, int delta) {
    final t = _titleOf(episodeId);
    final n = (_watchedPerTitle[t] ?? 0) + delta;
    if (n <= 0) {
      _watchedPerTitle.remove(t);
    } else {
      _watchedPerTitle[t] = n;
    }
  }

  void _addWatched(String episodeId) {
    if (_watchedEpisodes.add(episodeId)) _bumpTitleCount(episodeId, 1);
  }

  void _removeWatched(String episodeId) {
    if (_watchedEpisodes.remove(episodeId)) _bumpTitleCount(episodeId, -1);
    _watchedAt.remove(episodeId);
  }

  static const _watchKeys = ['watched', 'watchedAt', 'lastWatched', 'statuses'];

  void setThemeMode(ThemeMode m) =>
      _mutate(const ['themeMode'], () => _themeMode = m);

  /// Device-wide tint (Settings > App). Applied before the first frame from
  /// [accentKey]; the app rebuilds every widget when it changes.
  static const accentKey = 'nextcue.accent';
  AccentChoice get accent => AppColors.accentChoice;
  Future<void> setAccent(AccentChoice c) async {
    if (!AppColors.applyAccent(c)) return;
    revision++;
    notifyListeners();
    _prefs ??= await SharedPreferences.getInstance();
    await _prefs!.setString(accentKey, c.name);
  }

  // Watched episodes -----------------------------------------------------
  bool isWatched(String episodeId) => _watchedEpisodes.contains(episodeId);

  /// Strictly-increasing watch stamps.
  ///
  /// Several episodes can be marked inside the same millisecond (tapping
  /// fast, or "mark whole season"). Equal stamps would make the history
  /// order arbitrary — and history exists so the user can undo *the thing
  /// they just pressed* — so each stamp is forced past the previous one.
  int _lastStampMs = 0;

  void _stampLastWatched(String episodeId) {
    final now = DateTime.now().millisecondsSinceEpoch;
    final stamp = now > _lastStampMs ? now : _lastStampMs + 1;
    _lastStampMs = stamp;
    _lastWatchedAt[_titleOf(episodeId)] = stamp;
    _watchedAt[episodeId] = stamp;
    // Watching an episode puts the show on the list; an explicit status
    // (plan to watch, stopped, completed) is the user's and stays.
    _statuses.putIfAbsent(_titleOf(episodeId), () => TrackStatus.watching);
  }

  void toggleWatched(String episodeId) =>
      setWatched(episodeId, !_watchedEpisodes.contains(episodeId));
  void setWatched(String episodeId, bool watched) {
    _mutate(_watchKeys, () {
      if (watched) {
        _addWatched(episodeId);
        _stampLastWatched(episodeId);
      } else {
        _removeWatched(episodeId);
      }
    });
    _userSink?.watched(episodeId, watched, watchedAt(episodeId));
  }

  /// Marks every supplied episode watched (or unwatched) in one write —
  /// used by the season-level check and the "mark all" actions.
  void setManyWatched(Iterable<String> episodeIds, bool watched) {
    final ids = episodeIds.toList();
    _mutate(_watchKeys, () {
      for (final id in ids) {
        if (watched) {
          _addWatched(id);
          _stampLastWatched(id);
        } else {
          _removeWatched(id);
        }
      }
    });
    final s = _userSink;
    if (s != null) {
      for (final id in ids) {
        s.watched(id, watched, watchedAt(id));
      }
    }
  }

  /// Undo for an un-watch: marks [episodeId] watched again with its
  /// original timestamp, so it returns to the same place in the history.
  void restoreWatched(String episodeId, DateTime? at) {
    _mutate(_watchKeys, () {
      _addWatched(episodeId);
      if (at == null) {
        _stampLastWatched(episodeId);
        return;
      }
      final ms = at.millisecondsSinceEpoch;
      _watchedAt[episodeId] = ms;
      final t = _titleOf(episodeId);
      if ((_lastWatchedAt[t] ?? 0) < ms) _lastWatchedAt[t] = ms;
    });
    _userSink?.watched(episodeId, true, watchedAt(episodeId));
  }

  /// When a specific episode was marked watched (null if never / legacy).
  DateTime? watchedAt(String episodeId) {
    final ms = _watchedAt[episodeId];
    return ms == null ? null : DateTime.fromMillisecondsSinceEpoch(ms);
  }

  /// Watch history, newest first. Episodes watched before timestamps were
  /// recorded (legacy data) sort last but are still listed, so nothing the
  /// user has marked is invisible to the history sheet.
  List<String> get watchHistory {
    final ids = _watchedEpisodes.toList();
    ids.sort((a, b) => (_watchedAt[b] ?? 0).compareTo(_watchedAt[a] ?? 0));
    return ids;
  }

  /// When the user last marked any episode of [titleId] watched.
  DateTime? lastWatchedAt(String titleId) {
    final ms = _lastWatchedAt[titleId];
    return ms == null ? null : DateTime.fromMillisecondsSinceEpoch(ms);
  }

  int watchedCountFor(String titleId) => _watchedPerTitle[titleId] ?? 0;
  int get watchedEpisodeTotal => _watchedEpisodes.length;
  Set<String> get watchedIds => Set.unmodifiable(_watchedEpisodes);

  // Favorites — the VHS shelf. Capped per tier. -----------------------------
  static const int favoriteLimitFree = 15;
  static const int favoriteLimitPremium = 30; // no premium accounts yet

  bool isFavorite(String titleId) => _favorites.contains(titleId);

  /// Returns false when the shelf is full (free limit) and nothing changed.
  bool toggleFavorite(String titleId) {
    if (_favorites.contains(titleId)) {
      _mutate(const ['favorites'], () => _favorites.remove(titleId));
      _userSink?.favorite(titleId, false);
      return true;
    }
    if (_favorites.length >= favoriteLimitFree) return false;
    _mutate(const ['favorites'], () => _favorites.add(titleId));
    _userSink?.favorite(titleId, true);
    return true;
  }

  List<String> get favoriteIds => _favorites.toList();

  /// Streaming services the user subscribes to (JustWatch names).
  Set<String> get services => Set.unmodifiable(_services);

  /// Upcoming display options (this device; Settings > Upcoming).
  Set<String> get hiddenNetworks => Set.unmodifiable(_hiddenNetworks);
  bool get upcomingHideWatched => _upcomingHideWatched;
  void toggleNetwork(String network) {
    if (!_hiddenNetworks.remove(network)) _hiddenNetworks.add(network);
    _localChange(() => _prefs?.setStringList(
        _k('hiddenNetworks'), _hiddenNetworks.toList()));
  }

  void showAllNetworks() {
    _hiddenNetworks.clear();
    _localChange(() => _prefs?.remove(_k('hiddenNetworks')));
  }

  void setUpcomingHideWatched(bool on) {
    _upcomingHideWatched = on;
    _localChange(() => _prefs?.setBool(_k('upcomingHideWatched'), on));
  }

  /// Whether this account's cloud copy has been merged (or there is none):
  /// until then an empty library may just not have arrived yet.
  bool get cloudReady => _cloudReady;

  /// Taste quiz answers (this device): genres and titles the user loves.
  bool get tasteAsked => _taste['asked'] == true;
  List<String> get tasteGenres =>
      List<String>.from(_taste['genres'] as List? ?? const []);
  List<String> get tasteSeeds =>
      List<String>.from(_taste['seeds'] as List? ?? const []);

  /// Titles the user said are not for them (taste profile).
  List<String> get tasteDisliked =>
      List<String>.from(_taste['disliked'] as List? ?? const []);

  /// Saves the quiz ([genres]/[seeds] empty when skipped).
  void saveTaste({List<String> genres = const [], List<String> seeds = const []}) =>
      _putTaste({..._taste, 'asked': true, 'genres': genres, 'seeds': seeds});

  void setTasteGenres(List<String> genres) =>
      _putTaste({..._taste, 'asked': true, 'genres': genres});

  /// Marks [titleId] loved (true), not for me (false) or neither (null).
  void setTasteOpinion(String titleId, bool? loved) {
    final seeds = tasteSeeds..remove(titleId);
    final disliked = tasteDisliked..remove(titleId);
    if (loved == true) seeds.insert(0, titleId);
    if (loved == false) disliked.insert(0, titleId);
    _putTaste({..._taste, 'asked': true, 'seeds': seeds, 'disliked': disliked});
  }

  void _putTaste(Map<String, dynamic> taste) {
    _taste = taste;
    _localChange(() => _prefs?.setString(_k('taste'), jsonEncode(_taste)));
  }

  void _localChange(Future<Object?>? Function() save) {
    revision++;
    notifyListeners();
    unawaited(save());
  }
  bool hasService(String name) => _services.contains(name);
  // shortcut: saved on this device only until firestore.rules (which lists
  // 'services') is deployed; then add 'services' to persistedKeys/_rawValue.
  void toggleService(String name) {
    if (!_services.remove(name)) _services.add(name);
    _dirty.add('services');
    revision++;
    notifyListeners();
    _scheduleSave();
  }

  // Ratings / reactions ---------------------------------------------------

  /// Marker inside the saved ratings map: its values are 1-10 (Trakt's
  /// scale, shown as half-stars). Maps without it hold the old 1-5 stars.
  static const String ratingScaleKey = '__scale';

  /// The saved ratings map as 1-10 values, and whether it had to be
  /// converted from the old 1-5 stars (doubled once).
  static (Map<String, int>, bool) migrateRatings(Map<String, dynamic> raw) {
    final scaled = raw[ratingScaleKey] == 10;
    return (
      {
        for (final e in raw.entries)
          if (e.key != ratingScaleKey && e.value is int)
            e.key: scaled ? e.value as int : (e.value as int) * 2,
      },
      !scaled && raw.keys.any((k) => k != ratingScaleKey),
    );
  }

  /// A rating from 1 to 10 (5 stars in half steps), or null.
  int? ratingOf(String episodeId) => _episodeRatings[episodeId];
  void rate(String episodeId, int outOfTen) {
    final v = outOfTen.clamp(1, 10);
    _mutate(const ['ratings'], () => _episodeRatings[episodeId] = v);
    _userSink?.rated(episodeId, v);
  }

  /// Removes a rating.
  void unrate(String id) {
    if (!_episodeRatings.containsKey(id)) return;
    _mutate(const ['ratings'], () => _episodeRatings.remove(id));
    _userSink?.rated(id, null);
  }

  /// Every rated id with its 1-10 rating.
  Map<String, int> get ratings => Map.unmodifiable(_episodeRatings);
  String? reactionOf(String episodeId) => _reactions[episodeId];
  void react(String episodeId, String emotion) =>
      _mutate(const ['reactions'], () {
        _reactions[episodeId] == emotion
            ? _reactions.remove(episodeId)
            : _reactions[episodeId] = emotion;
      });

  // Title-level survey answers ---------------------------------------------
  // Stored in the reactions map under '<titleId>#<question>' (episode ids
  // contain ':' and never '#'), so they sync without a schema change.
  String? answerOf(String titleId, String question) =>
      _reactions['$titleId#$question'];
  void setAnswer(String titleId, String question, String? value) =>
      _mutate(const ['reactions'], () {
        final k = '$titleId#$question';
        value == null || value.isEmpty
            ? _reactions.remove(k)
            : _reactions[k] = value;
      });

  /// Multi-choice answer, kept as a comma-separated list.
  Set<String> answersOf(String titleId, String question) =>
      {...?answerOf(titleId, question)?.split(',').where((e) => e.isNotEmpty)};
  void toggleAnswer(String titleId, String question, String option) {
    final set = answersOf(titleId, question);
    set.contains(option) ? set.remove(option) : set.add(option);
    setAnswer(titleId, question, set.join(','));
  }

  // Watched-on device / favorite character (per episode) -------------------
  String? deviceOf(String episodeId) => _devices[episodeId];
  void setDevice(String episodeId, String device) =>
      _mutate(const ['devices'], () {
        _devices[episodeId] == device
            ? _devices.remove(episodeId)
            : _devices[episodeId] = device;
      });
  String? favoriteCharOf(String episodeId) => _favChars[episodeId];
  void setFavoriteChar(String episodeId, String name) =>
      _mutate(const ['favChars'], () {
        _favChars[episodeId] == name
            ? _favChars.remove(episodeId)
            : _favChars[episodeId] = name;
      });

  // Moving titles to new ids (AniList -> TVDB, docs/TRAKT_PLAN.md phase 9) --

  /// The key [key] becomes when title [from] moves to [to], whose episodes
  /// sit in TVDB season [season] shifted by [offset] (AniList episodes are
  /// `<id>:1:<n>`). Null when [key] doesn't belong to [from].
  static String? movedKey(String key, String from, String to, int season, int offset) {
    if (key == from) return to;
    if (key.startsWith('$from#')) return '$to${key.substring(from.length)}';
    if (!key.startsWith('$from:')) return null;
    final n = int.tryParse(key.split(':').last);
    return n == null ? null : '$to:$season:${n + offset}';
  }

  /// Moves everything stored under the titles in [moves] (old id ->
  /// (new id, season, offset)): watched episodes and their times, statuses,
  /// ratings, favourites, reactions and answers, devices, characters and
  /// artwork. Data already stored under the new id wins. The moved data is
  /// the user's own, so a connected Trakt gets it like any edit.
  void renameTitles(Map<String, (String, int, int)> moves) {
    if (moves.isEmpty) return;
    String? to(String key) {
      for (final m in moves.entries) {
        final r = movedKey(key, m.key, m.value.$1, m.value.$2, m.value.$3);
        if (r != null) return r;
      }
      return null;
    }

    void moveMap<V>(Map<String, V> map) {
      for (final k in map.keys.toList()) {
        final n = to(k);
        if (n == null) continue;
        final v = map.remove(k) as V;
        map.putIfAbsent(n, () => v);
      }
    }

    final newEpisodes = <String>[];
    _mutate(persistedKeys.where((k) => k != 'themeMode').toList(), () {
      for (final k in _watchedEpisodes.toList()) {
        final n = to(k);
        if (n == null) continue;
        _watchedEpisodes.remove(k);
        if (_watchedEpisodes.add(n)) newEpisodes.add(n);
      }
      for (final k in _favorites.toList()) {
        final n = to(k);
        if (n == null) continue;
        _favorites
          ..remove(k)
          ..add(n);
      }
      moveMap(_watchedAt);
      moveMap(_lastWatchedAt);
      moveMap(_statuses);
      moveMap(_episodeRatings);
      moveMap(_reactions);
      moveMap(_devices);
      moveMap(_favChars);
      moveMap(_posterOverride);
      moveMap(_bannerOverride);
      _watchedPerTitle.clear();
      for (final id in _watchedEpisodes) {
        _bumpTitleCount(id, 1);
      }
    });
    final s = _userSink;
    if (s == null) return;
    for (final e in newEpisodes) {
      s.watched(e, true, watchedAt(e));
    }
    for (final m in moves.values) {
      final st = _statuses[m.$1];
      if (st != null) s.status(m.$1, null, st);
      final r = _episodeRatings[m.$1];
      if (r != null) s.rated(m.$1, r);
    }
  }

  // Track statuses ---------------------------------------------------------
  TrackStatus? statusOf(String titleId) => _statuses[titleId];
  void setStatus(String titleId, TrackStatus? status) {
    final from = _statuses[titleId];
    _mutate(const ['statuses'], () {
      if (status == null) {
        _statuses.remove(titleId);
      } else {
        _statuses[titleId] = status;
      }
    });
    if (from != status) _userSink?.status(titleId, from, status);
  }
  List<String> idsWithStatus(TrackStatus status) => _statuses.entries
      .where((e) => e.value == status)
      .map((e) => e.key)
      .toList();
  List<String> get trackedIds => _statuses.keys.toList();

  /// Removes [titleId] from the library: its status and its shelf tape and,
  /// when [withWatchHistory], every episode of it marked watched.
  void removeTitle(String titleId, {bool withWatchHistory = false}) {
    if (withWatchHistory) {
      setManyWatched(
          _watchedEpisodes.where((e) => _titleOf(e) == titleId).toList(), false);
    }
    if (_favorites.contains(titleId)) toggleFavorite(titleId);
    setStatus(titleId, null);
  }
  Map<String, TrackStatus> get statuses => Map.unmodifiable(_statuses);

  // Artwork overrides ------------------------------------------------------
  String? posterOverride(String titleId) => _posterOverride[titleId];
  String? bannerOverride(String titleId) => _bannerOverride[titleId];
  void setPoster(String titleId, String url) =>
      _mutate(const ['posters'], () => _posterOverride[titleId] = url);
  void setBanner(String titleId, String url) =>
      _mutate(const ['banners'], () => _bannerOverride[titleId] = url);
}
