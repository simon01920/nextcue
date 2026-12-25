import 'dart:async' show Timer, unawaited;
import 'dart:ui' show PlatformDispatcher, PointerDeviceKind;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' show FirebaseAuth;
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data/repository.dart';
import 'data/tvdb_repository.dart';
import 'firebase_options.dart';
import 'l10n/l10n.dart';
import 'router.dart';
import 'services/anilist_api.dart';
import 'services/api_cache.dart';
import 'services/auth_service.dart';
import 'services/cloud_sync.dart';
import 'services/demo_seed.dart';
import 'services/trakt_api.dart';
import 'services/trakt_auth.dart';
import 'services/trakt_ids.dart';
import 'services/profile_api.dart';
import 'services/trakt_sync.dart';
import 'services/tvdb_api.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';
import 'theme/tokens.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase when configured (flutterfire configure), local accounts until
  // then — same screens, same behavior.
  AuthService authService = LocalAuthService();
  CloudSync? cloud;
  final firebaseOptions = _firebaseOptions();
  if (firebaseOptions != null) {
    try {
      // On web the Firebase JS SDK is fetched from gstatic.com; a blocked
      // network or an ad blocker must leave a working app, not a blank page.
      await Firebase.initializeApp(options: firebaseOptions)
          .timeout(const Duration(seconds: 10));
      // Offline-first: reads come from the local cache when there is no
      // network and writes queue until it returns (web defaults to memory).
      FirebaseFirestore.instance.settings = const Settings(
        persistenceEnabled: true,
        cacheSizeBytes: 40 * 1024 * 1024,
      );
      // `--dart-define=USE_FIREBASE_EMULATOR=true` points the app at the
      // local emulators (`firebase emulators:start`), so rules and sync can
      // be tried without touching the real project.
      if (const bool.fromEnvironment('USE_FIREBASE_EMULATOR')) {
        const host = String.fromEnvironment('FIREBASE_EMULATOR_HOST',
            defaultValue: 'localhost');
        await FirebaseAuth.instance.useAuthEmulator(host, 9099);
        FirebaseFirestore.instance.useFirestoreEmulator(host, 8080);
      }
      authService = FirebaseAuthService();
      cloud = FirestoreCloudSync();
    } catch (e) {
      debugPrint('Firebase unavailable, using on-device accounts: $e');
    }
  }

  final appState = AppState(cloud: cloud);
  // Trakt (docs/TRAKT_PLAN.md): hidden without TRAKT_CLIENT_ID; the
  // connection itself lives on the NextCue server, keyed by Firebase uid.
  final trakt = TraktAuth(idToken: authService.idToken);
  // Push queued edits before the session ends so nothing is stranded on
  // this device. Deleting the account first revokes Trakt, so the server
  // keeps no tokens for an account that no longer exists.
  ProfileApi? profileApi;
  final auth = AuthController(authService,
      beforeLogout: appState.syncNow,
      eraseData: (uid) async {
        if (trakt.isConfigured) await trakt.disconnect();
        await profileApi?.erase(); // picture and profile on our server
        await appState.eraseAccount(uid);
      });
  profileApi = ProfileApi(auth);
  final prefs = await SharedPreferences.getInstance();
  AppColors.applyAccent(
      AccentChoice.values.asNameMap()[prefs.getString(AppState.accentKey)] ??
          AccentChoice.purple);
  appState.restoreLanguage(prefs);
  applyLocale(pickLocale(appState.language != null
      ? [appState.language!]
      : PlatformDispatcher.instance.locales));

  // Shared response cache for both catalog APIs: repeat requests are served
  // locally instead of re-spending the free-tier quota (strategy PDF §1).
  final apiCache = ApiCache(prefs);
  final anilist = AniListApi(cache: apiCache);
  final traktApi = TraktApi(cache: apiCache, token: trakt.accessToken);

  final onboarded =
      ValueNotifier<bool>(prefs.getBool('nextcue.onboarded') ?? false);
  await auth.restore();
  // An email link (verify address / reset password) opens the app here.
  await auth.handleEmailLink(Uri.base);
  if (auth.account != null) {
    await appState.bind(auth.account!.uid);
    if (auth.account!.email == demoEmail) {
      // First-run seeding hits the network; never hold the first frame on
      // it (offline it would stall startup for the full request timeout).
      unawaited(seedDemoContent(appState, anilist));
    }
  }

  final tvdb = TvdbApi(cache: apiCache);
  final repo = TvdbRepository(
    tvdb: tvdb,
    anilist: anilist,
    appState: appState,
    trakt: traktApi,
    traktConnected: () => trakt.connected,
  );

  // Two-way Trakt sync (docs/TRAKT_PLAN.md phase 7): only the user's own
  // edits go out (appState.sink); Trakt's changes come back via pull().
  final traktSync = TraktSync(
    api: traktApi,
    ids: TraktIds(traktApi, tvdb),
    state: appState,
    isConnected: () => trakt.connected,
    episodeTvdbId: repo.episodeTvdbId,
    episodeKeys: repo.episodeKeys,
    movieImdbId: (id) async => (await repo.titleById(id)).imdbId,
  );
  if (trakt.isConfigured) appState.sink = traktSync;
  // Anime tracked under AniList ids moves to TVDB ids where it maps.
  if (auth.account != null) unawaited(repo.moveAniListTitles());
  var traktWasConnected = false;
  trakt.addListener(() {
    // Pull as soon as a connection appears (restored or just connected).
    if (trakt.connected && !traktWasConnected) unawaited(traktSync.pull());
    traktWasConnected = trakt.connected;
  });
  Timer.periodic(const Duration(minutes: 15), (_) => traktSync.pull());

  // Rebind account data whenever the signed-in account changes.
  // The shared demo account never syncs with Trakt (see the server too).
  bool traktAllowed(Account? a) => a != null && a.email != demoEmail;
  String? traktUid = auth.account?.uid;
  if (traktUid != null && traktAllowed(auth.account)) {
    traktSync.bind(traktUid, prefs);
    unawaited(trakt.restore());
  }
  auth.addListener(() {
    final a = auth.account;
    // Only a different account needs its data loaded: AuthController also
    // notifies for the same account (verification refresh, email links),
    // and re-binding reloads everything and re-reads Firestore.
    if (a?.uid == traktUid) return;
    traktUid = a?.uid;
    if (!traktAllowed(a)) {
      trakt.signOut();
      traktSync.unbind();
    } else {
      traktSync.bind(a!.uid, prefs);
      unawaited(trakt.restore());
    }
    if (a == null) return;
    appState.bind(a.uid).then((_) {
      if (a.email == demoEmail) seedDemoContent(appState, anilist);
      repo.moveAniListTitles();
    });
  });

  // Seed the ambient palette before the first frame so startup never paints
  // one frame with the wrong neutrals (the MaterialApp builder keeps it in
  // sync from then on).
  AppColors.applyBrightness(switch (appState.themeMode) {
    ThemeMode.light => Brightness.light,
    ThemeMode.dark => Brightness.dark,
    ThemeMode.system =>
      PlatformDispatcher.instance.platformBrightness,
  });

  runApp(NextCueApp(
    auth: auth,
    appState: appState,
    repo: repo,
    onboarded: onboarded,
    apiCache: apiCache,
    trakt: trakt,
    traktApi: traktApi,
    traktSync: traktSync,
    profileApi: profileApi,
  ));
}

/// The generated Firebase config for this platform, or null when Firebase
/// isn't set up (the placeholder firebase_options.dart, or a platform that
/// `flutterfire configure` skipped; both throw UnsupportedError). Detecting
/// it this way means regenerating firebase_options.dart needs no other edit.
FirebaseOptions? _firebaseOptions() {
  try {
    return DefaultFirebaseOptions.currentPlatform;
  } on UnsupportedError {
    return null;
  }
}

/// Mouse and trackpad drags scroll like touch, so the watch list's
/// pull-down history works on desktop too. One instance, so rebuilding the
/// app never looks like a scroll-behavior change.
final ScrollBehavior _scrollBehavior = const MaterialScrollBehavior()
    .copyWith(dragDevices: PointerDeviceKind.values.toSet());

class NextCueApp extends StatefulWidget {
  final AuthController auth;
  final AppState appState;
  final ContentRepository repo;
  final ValueNotifier<bool> onboarded;
  final ApiCache apiCache;
  final TraktAuth trakt;
  final TraktApi traktApi;
  final TraktSync traktSync;
  final ProfileApi profileApi;
  const NextCueApp({
    super.key,
    required this.auth,
    required this.appState,
    required this.repo,
    required this.onboarded,
    required this.apiCache,
    required this.trakt,
    required this.traktApi,
    required this.traktSync,
    required this.profileApi,
  });

  @override
  State<NextCueApp> createState() => _NextCueAppState();
}

class _NextCueAppState extends State<NextCueApp> {
  late final router =
      buildRouter(widget.auth,
          onboarded: widget.onboarded, appState: widget.appState);

  // Flush pending writes when the app is backgrounded: mobile OSes may kill
  // a paused app without another callback.
  late final AppLifecycleListener _lifecycle = AppLifecycleListener(
    onPause: () {
      widget.appState.syncNow();
      widget.traktSync.flush();
    },
    onHide: () {
      widget.appState.syncNow();
      widget.traktSync.flush();
    },
    // Back in front: take in what other devices and Trakt changed.
    onResume: () {
      widget.appState.syncNow();
      widget.traktSync.pull();
    },
  );

  @override
  void initState() {
    super.initState();
    _lifecycle; // instantiate the lazy listener
  }

  AccentChoice _shownAccent = AppColors.accentChoice;

  /// Rebuilds every widget below [context] after this frame, for what they
  /// read statically (tint, language); navigation stays where it is.
  void _rebuildAll(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      void rebuild(Element e) {
        e.markNeedsBuild();
        e.visitChildren(rebuild);
      }

      if (context.mounted) (context as Element).visitChildren(rebuild);
    });
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: widget.appState),
        ChangeNotifierProvider.value(value: widget.auth),
        Provider<ContentRepository>.value(value: widget.repo),
        Provider<ApiCache>.value(value: widget.apiCache),
        ChangeNotifierProvider.value(value: widget.trakt),
        Provider<TraktApi>.value(value: widget.traktApi),
        ChangeNotifierProvider.value(value: widget.traktSync),
        ChangeNotifierProvider.value(value: widget.profileApi),
      ],
      child: Builder(
        builder: (context) {
          // Only the theme, tint and language rebuild the app root; watching all of
          // AppState here rebuilt every screen on every tick of an episode.
          final (mode, accent, language) = context
              .select((AppState s) => (s.themeMode, s.accent, s.language));
          if (accent != _shownAccent) {
            // Widgets read the accent statically (like the neutrals), so a
            // new tint repaints everything without resetting navigation.
            _shownAccent = accent;
            _rebuildAll(context);
          }
          return MaterialApp.router(
            title: 'NextCue',
            debugShowCheckedModeBanner: false,
            scrollBehavior: _scrollBehavior,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: mode,
            locale: language,
            supportedLocales: [for (final (l, _) in appLanguages) l],
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            localeListResolutionCallback: (wanted, _) => pickLocale(wanted),
            // The neutral palette is ambient (see AppColors.applyBrightness).
            // Set it here — this builder runs before the app subtree is
            // built, so descendants always paint with the right neutrals —
            // and key the subtree on brightness so a theme flip forces a
            // rebuild of widgets that read the statics directly.
            builder: (context, child) {
              final brightness = Theme.of(context).brightness;
              AppColors.applyBrightness(brightness);
              // Picked in the settings, or changed on the device.
              if (applyLocale(Localizations.localeOf(context))) {
                widget.repo.languageChanged();
                _rebuildAll(context);
              }
              return BackdropGroup(
                child: KeyedSubtree(
                  key: ValueKey(brightness),
                  child: child ?? const SizedBox.shrink(),
                ),
              );
            },
            routerConfig: router,
          );
        },
      ),
    );
  }
}
