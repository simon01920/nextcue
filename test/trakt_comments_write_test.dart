import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showtrack/data/mock_repository.dart';
import 'package:showtrack/data/repository.dart';
import 'package:showtrack/data/tvdb_repository.dart';
import 'package:showtrack/models/models.dart';
import 'package:showtrack/screens/comments_screen.dart';
import 'package:showtrack/services/anilist_api.dart';
import 'package:showtrack/services/rate_limiter.dart';
import 'package:showtrack/services/trakt_api.dart';
import 'package:showtrack/services/trakt_auth.dart';
import 'package:showtrack/services/tvdb_api.dart';
import 'package:showtrack/state/app_state.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('comment rules: 5 words, review at 200', () {
    expect(commentWords("It's a well-made, tense finale!"), 5);
    expect(commentProblem('Too short here'), 'Write at least 5 words.');
    expect(commentProblem('This one has five words'), isNull);
    expect(isReview(List.filled(199, 'word').join(' ')), isFalse);
    expect(isReview(List.filled(200, 'word').join(' ')), isTrue);
  });

  group('posting through Trakt', () {
    late List<(String, String, Object?)> sent;

    Future<TvdbRepository> build() async {
      SharedPreferences.setMockInitialValues({});
      sent = [];
      final client = MockClient((req) async {
        if (req.url.host == 'api.trakt.tv') {
          sent.add((req.method, req.url.path,
              req.body.isEmpty ? null : jsonDecode(req.body)));
          return http.Response(
              jsonEncode({
                'id': 77,
                'comment': 'posted',
                'spoiler': false,
                'user': {'username': 'me'},
                'created_at': DateTime.now().toIso8601String(),
              }),
              201);
        }
        final p = req.url.path;
        if (p.contains('/episodes/')) {
          return http.Response(
              jsonEncode({
                'data': {
                  'episodes': [
                    {'id': 349232, 'seasonNumber': 1, 'number': 1, 'name': 'Pilot'}
                  ]
                }
              }),
              200);
        }
        if (p.endsWith('/movies/113/extended')) {
          return http.Response(
              jsonEncode({
                'data': {
                  'id': 113,
                  'name': 'Inception',
                  'remoteIds': [
                    {'id': 'tt1375666', 'sourceName': 'IMDB'}
                  ]
                }
              }),
              200);
        }
        return http.Response(jsonEncode({'data': {'name': 'Show'}}), 200);
      });
      final state = AppState();
      await state.bind('u1');
      return TvdbRepository(
        tvdb: TvdbApi(client: client),
        anilist: AniListApi(client: client),
        appState: state,
        trakt: TraktApi(
            clientId: 'cid',
            client: client,
            token: ({bool refresh = false}) async => 'tok',
            writes: RateLimiter(
                maxRequests: 100, per: const Duration(seconds: 1))),
      );
    }

    test('shows, episodes (by TVDB episode id), movies (by IMDb), replies',
        () async {
      final repo = await build();
      final c = await repo.postComment('series-81189', 'one two three four five',
          spoiler: true);
      expect(c.id, 77);
      expect((sent.last.$1, sent.last.$2), ('POST', '/comments'));
      expect(sent.last.$3, {
        'show': {'ids': {'tvdb': 81189}},
        'comment': 'one two three four five',
        'spoiler': true,
      });
      await repo.postComment('series-81189', 'about the pilot episode here',
          episodeId: 'series-81189:1:1');
      expect((sent.last.$3 as Map)['episode'], {'ids': {'tvdb': 349232}});
      await repo.postComment('movie-113', 'what a movie this was really');
      expect((sent.last.$3 as Map)['movie'], {'ids': {'imdb': 'tt1375666'}});
      await repo.postComment('', 'agreed with every word here',
          parent: const Comment(id: 5, user: 'x', date: '', body: ''));
      expect(sent.last.$2, '/comments/5/replies');
      expect((sent.last.$3 as Map).containsKey('show'), isFalse);
    });

    test('likes and unlikes', () async {
      final repo = await build();
      const c = Comment(id: 9, user: 'x', date: '', body: '');
      await repo.likeComment(c, like: true);
      expect(sent.last.$1, 'POST');
      expect(sent.last.$2, '/comments/9/like');
      await repo.likeComment(c, like: false);
      expect(sent.last.$1, 'DELETE');
    });
  });

  group('composer', () {
    Future<TraktAuth> traktAuth({required bool connected}) async {
      final auth = TraktAuth(
        clientId: 'cid',
        server: 'https://api.test',
        idToken: () async => 'id',
        client: MockClient((req) async => connected
            ? http.Response(
                jsonEncode({
                  'accessToken': 'a',
                  'expiresAt': DateTime.now()
                      .add(const Duration(days: 5))
                      .millisecondsSinceEpoch,
                  'username': 'me'
                }),
                200)
            : http.Response('{"error":"not connected"}', 404)),
      );
      await auth.restore();
      return auth;
    }

    Widget host(TraktAuth auth) {
      final router = GoRouter(routes: [
        GoRoute(
            path: '/',
            builder: (c, s) => const CommentsScreen(titleId: 'series-1')),
        GoRoute(
            path: '/settings',
            builder: (c, s) => const Scaffold(body: Text('SETTINGS'))),
      ]);
      return MultiProvider(
        providers: [
          Provider<ContentRepository>(create: (_) => const MockRepository()),
          ChangeNotifierProvider.value(value: auth),
        ],
        child: MaterialApp.router(routerConfig: router),
      );
    }

    testWidgets('not connected: asks to connect Trakt instead of composing',
        (t) async {
      final auth = await t.runAsync(() => traktAuth(connected: false));
      await t.pumpWidget(host(auth!));
      await t.pumpAndSettle();
      await t.tap(find.byTooltip('Write a comment'));
      await t.pumpAndSettle();
      expect(find.text('Connect Trakt to join'), findsOneWidget);
      await t.tap(find.text('Open Settings'));
      await t.pumpAndSettle();
      expect(find.text('SETTINGS'), findsOneWidget);
    });

    testWidgets('connected: too short is refused, then it posts', (t) async {
      final auth = await t.runAsync(() => traktAuth(connected: true));
      await t.pumpWidget(host(auth!));
      await t.pumpAndSettle();
      await t.tap(find.byTooltip('Write a comment'));
      await t.pumpAndSettle();
      await t.enterText(find.byKey(const Key('commentField')), 'Too short');
      await t.tap(find.text('POST'));
      await t.pump();
      expect(find.text('Write at least 5 words.'), findsOneWidget);
      await t.enterText(find.byKey(const Key('commentField')),
          'This finale was truly worth the wait');
      await t.tap(find.text('POST'));
      await t.pumpAndSettle();
      expect(find.text('This finale was truly worth the wait'), findsOneWidget,
          reason: 'the posted comment shows first in the list');
    });
  });
}
