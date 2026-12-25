import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showtrack/data/mock_repository.dart';
import 'package:showtrack/data/repository.dart';
import 'package:showtrack/models/models.dart';
import 'package:showtrack/screens/library_screen.dart';
import 'package:showtrack/screens/taste_screen.dart';
import 'package:showtrack/services/profile_api.dart';
import 'package:showtrack/services/recommender.dart';
import 'package:showtrack/shelf/tape_catalog.dart';
import 'package:showtrack/state/app_state.dart';
import 'package:showtrack/widgets/poster.dart';

/// Quiz pool of 4 titles; every title has 5 "similar" ones.
class _QuizRepo extends MockRepository {
  _QuizRepo();
  static MediaTitle t(String id) =>
      MediaTitle(id: id, kind: MediaKind.show, name: id, poster: 'assets/brand/mark.png', genres: const ['Drama']);
  @override
  Future<List<MediaTitle>> popularIn(MediaKind kind, List<String> genres) async =>
      kind == MediaKind.show ? [for (var i = 0; i < 4; i++) t('series-$i')] : [];
  @override
  Future<List<MediaTitle>> similar(String titleId, {int limit = 8}) async =>
      [for (var i = 0; i < 5; i++) t('$titleId$i')];
}

/// Anime titles arrive only when [anime] completes; Trakt knows one related
/// title per pick, so the quiz must top up from the pick's genres.
class _SlowGenreRepo extends MockRepository {
  _SlowGenreRepo();
  final anime = Completer<void>();
  @override
  Future<List<MediaTitle>> popularIn(MediaKind kind, List<String> genres) async {
    if (kind == MediaKind.movie) return [];
    if (genres.contains('Anime')) {
      await anime.future;
      return [for (var i = 0; i < 4; i++) _QuizRepo.t('anime-$i')];
    }
    return [for (var i = 0; i < 4; i++) _QuizRepo.t('series-$i')];
  }

  @override
  Future<List<MediaTitle>> similar(String titleId, {int limit = 8}) async =>
      [_QuizRepo.t('${titleId}x')];
}

/// Fails the first title load, then works.
class _FlakyRepo extends MockRepository {
  _FlakyRepo();
  int calls = 0;
  @override
  Future<MediaTitle> titleById(String id) async {
    if (calls++ == 0) throw Exception('busy');
    return MediaTitle(id: id, kind: MediaKind.movie, name: 'Tape One');
  }
}

Future<AppState> _state() async {
  SharedPreferences.setMockInitialValues({});
  final s = AppState();
  await s.bind('u1');
  return s;
}

void main() {
  test('taste confidence grows with picks and variety, capped at 1', () {
    expect(tasteConfidence(picks: 0, genresCovered: 0, hasQuizGenres: false), 0);
    expect(tasteConfidence(picks: 3, genresCovered: 2, hasQuizGenres: true), 0.5);
    // Seven varied picks are enough; ten of one genre too.
    expect(tasteConfidence(picks: 7, genresCovered: 4, hasQuizGenres: true), 1);
    expect(tasteConfidence(picks: 9, genresCovered: 1, hasQuizGenres: true), 1);
    expect(tasteConfidence(picks: 30, genresCovered: 9, hasQuizGenres: true), 1);
  });

  test('removeTitle keeps or deletes the watch history and drops the tape', () async {
    final s = await _state();
    for (final id in ['series-1', 'series-2']) {
      s.setStatus(id, TrackStatus.watching);
      s.setManyWatched(['$id:1', '$id:2'], true);
      s.toggleFavorite(id);
    }
    s.removeTitle('series-1');
    expect(s.trackedIds, ['series-2']);
    expect(s.favoriteIds, ['series-2']);
    expect(s.watchedCountFor('series-1'), 2, reason: 'history kept');
    s.removeTitle('series-2', withWatchHistory: true);
    expect(s.trackedIds, isEmpty);
    expect(s.watchedCountFor('series-2'), 0);
    expect(s.watchedCountFor('series-1'), 2);
  });

  test('taste opinions move a title between loved and not for me', () async {
    final s = await _state();
    s.setTasteOpinion('series-1', true);
    s.setTasteOpinion('series-2', false);
    expect(s.tasteSeeds, ['series-1']);
    expect(s.tasteDisliked, ['series-2']);
    s.setTasteOpinion('series-1', false);
    expect(s.tasteSeeds, isEmpty);
    expect(s.tasteDisliked, ['series-1', 'series-2']);
    s.setTasteOpinion('series-1', null);
    expect(s.tasteDisliked, ['series-2']);
    expect(s.tasteAsked, isTrue);
    // Finishing the quiz keeps the dislikes.
    s.saveTaste(genres: ['Drama'], seeds: ['series-9']);
    expect(s.tasteDisliked, ['series-2']);
  });

  test('a tape whose title failed to load retries by itself', () async {
    final s = await _state();
    final repo = _FlakyRepo();
    final catalog = TapeCatalog(repo: repo, appState: s);
    expect(await catalog.loadTitle('movie-1'), isNull);
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    expect(catalog.title('movie-1')?.name, 'Tape One');
    catalog.dispose();
  });

  test('profile avatar paths become absolute URLs', () {
    final p = ProfileInfo.fromJson(const {
      'avatar': '/avatars/u1.webp?v=1',
      'cover': {'url': 'https://artworks.thetvdb.com/a.jpg', 'titleId': 'series-1'},
      'country': 'SK',
    });
    expect(p.avatarUrl, endsWith('/avatars/u1.webp?v=1'));
    expect(p.avatarUrl, startsWith('http'));
    expect(p.coverTitleId, 'series-1');
    expect(ProfileInfo.fromJson(p.toJson()).avatarUrl, p.avatarUrl);
  });

  testWidgets('picking a title in the quiz adds three like it', (tester) async {
    final s = await _state();
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider<AppState>.value(value: s),
        Provider<ContentRepository>.value(value: _QuizRepo()),
      ],
      child: const MaterialApp(home: TasteScreen()),
    ));
    await tester.pump();
    await tester.tap(find.text('NEXT'));
    await tester.pumpAndSettle();
    expect(find.byType(Poster), findsNWidgets(4));
    await tester.tap(find.bySemanticsLabel('series-0'));
    await tester.pumpAndSettle();
    expect(find.byType(Poster), findsNWidgets(7));
    expect(find.bySemanticsLabel('series-00'), findsOneWidget);
    // Unpicking and picking again doesn't add more.
    await tester.tap(find.bySemanticsLabel('series-0'));
    await tester.tap(find.bySemanticsLabel('series-0'));
    await tester.pumpAndSettle();
    expect(find.byType(Poster), findsNWidgets(7));
  });

  testWidgets('quiz: no stale titles, no reshuffle, three suggestions per pick',
      (tester) async {
    final s = await _state();
    final repo = _SlowGenreRepo();
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider<AppState>.value(value: s),
        Provider<ContentRepository>.value(value: repo),
      ],
      child: const MaterialApp(home: TasteScreen()),
    ));
    await tester.pump();
    await tester.tap(find.textContaining('Anime'));
    await tester.tap(find.text('NEXT')); // before the anime titles arrive
    await tester.pump();
    expect(find.bySemanticsLabel('series-0'), findsNothing,
        reason: 'titles for no genre must not be pickable');
    repo.anime.complete();
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('anime-0'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('anime-0'));
    await tester.pumpAndSettle();
    // One related title + two from the pick's genre (Drama).
    final order = [
      for (final p in tester.widgetList<Poster>(find.byType(Poster))) p.label
    ];
    final at = order.indexOf('anime-0');
    expect(order.sublist(at + 1, at + 4), ['anime-0x', 'series-0', 'series-1']);
    // Back, add a genre, NEXT: the pick and its suggestions stay in place.
    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Drama'));
    await tester.tap(find.text('NEXT'));
    await tester.pumpAndSettle();
    final after = [
      for (final p in tester.widgetList<Poster>(find.byType(Poster))) p.label
    ];
    expect(after.take(4), ['anime-0', 'anime-0x', 'series-0', 'series-1']);
  });

  testWidgets('removing a watched show asks whether to keep its episodes',
      (tester) async {
    final s = await _state();
    s.setStatus('series-1', TrackStatus.watching);
    s.setManyWatched(['series-1:1', 'series-1:2', 'series-1:3'], true);
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider<AppState>.value(value: s),
        Provider<ContentRepository>.value(value: const MockRepository()),
      ],
      child: const MaterialApp(home: LibraryScreen(kind: MediaKind.show)),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Select for removal'));
    await tester.pump();
    await tester.tap(find.text('REMOVE 1 SHOW'));
    await tester.pumpAndSettle();
    expect(find.textContaining('watched 3 episodes'), findsOneWidget);
    await tester.tap(find.text('DELETE EPISODES'));
    await tester.pumpAndSettle();
    expect(s.trackedIds, isEmpty);
    expect(s.watchedCountFor('series-1'), 0);
    expect(find.text('No shows yet'), findsOneWidget);
  });
}
