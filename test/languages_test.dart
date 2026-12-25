import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showtrack/data/countries.dart';
import 'package:showtrack/data/mock_repository.dart';
import 'package:showtrack/l10n/l10n.dart';
import 'package:showtrack/main.dart';
import 'package:showtrack/services/api_cache.dart';
import 'package:showtrack/services/auth_service.dart';
import 'package:showtrack/services/profile_api.dart';
import 'package:showtrack/services/trakt_api.dart';
import 'package:showtrack/services/trakt_auth.dart';
import 'package:showtrack/services/trakt_ids.dart';
import 'package:showtrack/services/trakt_sync.dart';
import 'package:showtrack/services/tvdb_api.dart';
import 'package:showtrack/state/app_state.dart';

import 'shelf/shelf_test_support.dart' show loadShelfFonts;

/// The whole app over the sample catalogue, signed in, with a few titles.
Future<AppState> _pumpApp(WidgetTester t, {bool signedIn = true}) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final auth = AuthController(LocalAuthService());
  final state = AppState();
  if (signedIn) {
    await t.runAsync(() async {
      await auth.register('jane@b.co', 'Tape4Rewind', 'Jane');
      await state.bind(auth.account!.uid);
    });
    state.saveTaste();
    state.setStatus('279830', TrackStatus.watching);
    state.setWatched('279830:1:1', true);
    state.setWatched('279830:1:2', true);
  }
  final cache = ApiCache(prefs);
  final offline = MockClient((_) async => http.Response('{}', 503));
  final trakt = TraktAuth(idToken: auth.service.idToken);
  final traktApi = TraktApi(cache: cache, client: offline);
  await t.pumpWidget(NextCueApp(
    auth: auth,
    appState: state,
    repo: const MockRepository(),
    onboarded: ValueNotifier(signedIn),
    apiCache: cache,
    trakt: trakt,
    traktApi: traktApi,
    traktSync: TraktSync(
      api: traktApi,
      ids: TraktIds(traktApi, TvdbApi(cache: cache, client: offline)),
      state: state,
      isConnected: () => false,
      episodeTvdbId: (_) async => null,
      episodeKeys: (_) async => const {},
      movieImdbId: (_) async => null,
    ),
    profileApi: ProfileApi(auth, client: offline),
  ));
  await t.pump(const Duration(milliseconds: 500));
  return state;
}

const _screens = [
  '/shows/watchlist', '/shows/upcoming', '/movies/watchlist',
  '/movies/upcoming', '/explore/discover', '/explore/feed', '/profile',
  '/profile/edit', '/profile/library/shows', '/profile/library/movies',
  '/profile/following', '/stats', '/search', '/browse', '/decide',
  '/collection', '/notifications', '/settings', '/settings/networks',
  '/settings/import', '/taste', '/taste/profile', '/series/279830',
  '/series/279830/episode/279830:1:3',
];

void main() {
  tearDown(() => applyLocale(const Locale('en')));

  test('the device language picks the closest one the app speaks', () {
    Locale pick(String tag) {
      final p = tag.split('-');
      return pickLocale([
        Locale.fromSubtags(
            languageCode: p[0],
            scriptCode: p.length > 1 && p[1].length == 4 ? p[1] : null,
            countryCode: p.last.length == 2 && p.length > 1 ? p.last : null),
      ]);
    }

    expect(pick('sk-SK').toString(), 'sk');
    expect(pick('pt-PT').toString(), 'pt');
    expect(pick('zh-CN').toString(), 'zh');
    expect(pick('zh-TW').toString(), 'zh_Hant');
    expect(pick('zh-Hant-HK').toString(), 'zh_Hant');
    expect(pick('zh-Hans-HK').toString(), 'zh');
    expect(pick('fi-FI').toString(), 'en');
    expect(pickLocale(const [Locale('fi'), Locale('de')]).toString(), 'de');
    expect(pickLocale(null).toString(), 'en');
  });

  test('plurals, capitals, data labels and server messages', () {
    applyLocale(const Locale('sk'));
    expect([for (final n in [1, 3, 5]) l10n.episodesOf(n, 9)].length, 3);
    expect([for (final n in [1, 3, 5]) l10n.showsCount(n)],
        ['1 seriál', '3 seriály', '5 seriálov']);
    expect(genreLabel('Science Fiction'), 'Sci-fi');
    expect(genreLabel('Kaiju'), 'Kaiju', reason: 'unknown: as it came');
    expect(answerLabel('SHOCKED'), 'ŠOK');
    expect(answerLabel('Netflix'), 'NETFLIX');
    expect(serverMessage("That code isn't right. 4 tries left."),
        contains('Zostávajú 4 pokusy'));
    expect(serverMessage('Something new.'), 'Something new.');
    expect(countries['DE'], 'Nemecko');
    applyLocale(const Locale('pl'));
    expect([for (final n in [1, 2, 5, 22]) l10n.showsCount(n)],
        ['1 serial', '2 seriale', '5 seriali', '22 seriale']);
    applyLocale(const Locale('tr'));
    expect(caps(l10n.cancel), 'İPTAL');
    expect(uncaps(caps(l10n.notStarted)), 'başlanmadı');
  });

  test('every language has every text of its own', () {
    for (final (locale, name) in appLanguages) {
      applyLocale(locale);
      expect(l10n.localeName, locale.toString(), reason: name);
      if (locale.languageCode == 'en') continue;
      expect(l10n.pictureRules, isNot(contains('Any picture')), reason: name);
      expect(tvdbLanguages, isNotEmpty, reason: name);
      expect(countries.length, 200, reason: name);
    }
  });

  testWidgets('picking a language changes the open screen and is remembered',
      (t) async {
    final state = await _pumpApp(t);
    expect(find.text('WATCH LIST'), findsOneWidget);
    await state.setLanguage(const Locale('sk'));
    await t.pump();
    await t.pump(const Duration(milliseconds: 500));
    expect(find.text('ZOZNAM'), findsOneWidget);
    expect(find.text('WATCH LIST'), findsNothing);
    expect(DateFormat.MMMM().format(DateTime(2026, 12)), 'december');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(AppState.languageKey), 'sk');
    expect((AppState()..restoreLanguage(prefs)).language, const Locale('sk'));
    await state.setLanguage(null);
    await t.pump();
    await t.pump(const Duration(milliseconds: 500));
    expect(find.text('WATCH LIST'), findsOneWidget, reason: 'device: English');
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 5));
  });

  // Small phone (360 pt wide): nothing may run out of its box.
  for (final (locale, name) in appLanguages) {
    testWidgets('$name fits every screen', (t) async {
      await t.runAsync(loadShelfFonts);
      t.view.physicalSize = const Size(360, 740);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      final problems = <String>[];
      var where = '';
      final report = FlutterError.onError;
      FlutterError.onError = (d) =>
          problems.add('$where: ${d.exceptionAsString().split('\n').first}'
              ' ${RegExp(r'\w+\.dart:\d+').firstMatch(d.toString())?[0]}');
      final state = await _pumpApp(t);
      await state.setLanguage(locale);
      await t.pump();
      for (where in _screens) {
        GoRouter.of(t.element(find.byType(Scaffold).first)).go(where);
        await t.pump();
        await t.pump(const Duration(milliseconds: 400));
        await t.pump(const Duration(milliseconds: 400));
      }
      await t.pumpWidget(const SizedBox());
      await t.pump(const Duration(seconds: 5));
      FlutterError.onError = report;
      expect(problems.toSet().toList(), isEmpty);
    });
  }
}
