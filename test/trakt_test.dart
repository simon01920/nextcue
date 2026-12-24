import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showtrack/services/api_cache.dart';
import 'package:showtrack/services/rate_limiter.dart';
import 'package:showtrack/services/trakt_api.dart';
import 'package:showtrack/services/trakt_auth.dart';

const _server = 'https://api.test';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('TraktApi', () {
    RateLimiter fast() => RateLimiter(
        maxRequests: 100, per: const Duration(seconds: 1), maxWait: Duration.zero);

    test('sends the Trakt headers; public reads are cached', () async {
      SharedPreferences.setMockInitialValues({});
      final seen = <http.BaseRequest>[];
      final api = TraktApi(
        clientId: 'cid',
        cache: ApiCache(await SharedPreferences.getInstance()),
        client: MockClient((req) async {
          seen.add(req);
          return http.Response('[{"type":"shout"}]', 200);
        }),
      );
      final a = await api.get('/shows/1/comments/newest',
          cacheFor: const Duration(minutes: 10));
      await api.get('/shows/1/comments/newest',
          cacheFor: const Duration(minutes: 10));
      expect(a, [
        {'type': 'shout'}
      ]);
      expect(seen, hasLength(1));
      expect(seen.single.headers['trakt-api-key'], 'cid');
      expect(seen.single.headers['trakt-api-version'], '2');
      expect(seen.single.headers.containsKey('Authorization'), isFalse);
    });

    test('a 401 asks the server for a fresh token once, then retries', () async {
      final asked = <bool>[];
      final bearers = <String?>[];
      final api = TraktApi(
        clientId: 'cid',
        reads: fast(),
        token: ({bool refresh = false}) async {
          asked.add(refresh);
          return refresh ? 'new' : 'old';
        },
        client: MockClient((req) async {
          bearers.add(req.headers['Authorization']);
          return req.headers['Authorization'] == 'Bearer old'
              ? http.Response('', 401)
              : http.Response('{"ok":1}', 200);
        }),
      );
      expect(await api.get('/sync/last_activities', signedIn: true), {'ok': 1});
      expect(asked, [false, true]);
      expect(bearers, ['Bearer old', 'Bearer new']);
    });

    test('420 is a typed limit error and is not retried', () async {
      var calls = 0;
      final api = TraktApi(
        clientId: 'cid',
        writes: fast(),
        token: ({bool refresh = false}) async => 't',
        client: MockClient((req) async {
          calls++;
          return http.Response('', 420);
        }),
      );
      await expectLater(api.post('/sync/watchlist', {'shows': []}),
          throwsA(isA<TraktLimitException>()));
      expect(calls, 1);
    });

    test('429 starts a cooldown from Retry-After', () async {
      final reads = fast();
      final api = TraktApi(
        clientId: 'cid',
        reads: reads,
        client: MockClient((req) async =>
            http.Response('', 429, headers: {'retry-after': '20'})),
      );
      await expectLater(api.get('/shows/trending'),
          throwsA(isA<TraktException>().having((e) => e.status, 'status', 429)));
      expect(reads.coolingDown, isTrue);
    });

    test('signed-in calls without a connection fail before any request', () async {
      var calls = 0;
      final api = TraktApi(
        clientId: 'cid',
        writes: fast(),
        token: ({bool refresh = false}) async => null,
        client: MockClient((req) async {
          calls++;
          return http.Response('', 200);
        }),
      );
      await expectLater(api.post('/comments', {}),
          throwsA(isA<TraktException>().having((e) => e.status, 'status', 401)));
      expect(calls, 0);
      expect(TraktApi(clientId: '').isConfigured, isFalse);
    });
  });

  group('TraktAuth', () {
    test('PKCE challenge matches an independent SHA-256 (hashlib)', () {
      expect(TraktAuth.challengeFor('dBjftJeZ4CVP-mJ92K5Hdzrp3E6W5D-TNG5-ZHs6Gu0'),
          'wy9UYXxbgxbZ8XDHajzInVweCpmGTgjfq9efG7txKiQ');
      final v = TraktAuth.newVerifier();
      expect(v, matches(RegExp(r'^[A-Za-z0-9\-._~]{64}$')));
      expect(TraktAuth.newVerifier(), isNot(v));
    });

    /// A fake NextCue server answering /trakt/*; [routes] by "METHOD path".
    (TraktAuth, List<http.Request>) build(
        Map<String, (int, Object)> routes,
        {String? Function()? idToken,
        Future<String> Function(String url)? browser}) {
      final calls = <http.Request>[];
      final auth = TraktAuth(
        clientId: 'cid',
        server: _server,
        idToken: () async => idToken == null ? 'firebase-id' : idToken(),
        browser: ({required url, required callbackUrlScheme}) =>
            browser!(url),
        client: MockClient((req) async {
          calls.add(req);
          final r = routes['${req.method} ${req.url.path}'] ?? (404, {});
          return http.Response(jsonEncode(r.$2), r.$1);
        }),
      );
      return (auth, calls);
    }

    final future = DateTime.now().add(const Duration(days: 6)).millisecondsSinceEpoch;

    test('connect: PKCE sign-in, code and verifier go to the server', () async {
      late Uri asked;
      final (auth, calls) = build({
        'POST /trakt/connect': (200, {'accessToken': 'a', 'expiresAt': future, 'username': 'jane'}),
      }, browser: (url) async {
        asked = Uri.parse(url);
        return 'nextcue://trakt?code=abc&state=${asked.queryParameters['state']}';
      });
      await auth.connect();

      expect(asked.host, 'auth.trakt.tv');
      expect(asked.queryParameters['code_challenge_method'], 'S256');
      expect(asked.queryParameters['client_id'], 'cid');
      expect(asked.queryParameters['redirect_uri'], 'nextcue://trakt');
      final sent = jsonDecode(calls.single.body) as Map<String, dynamic>;
      expect(sent['code'], 'abc');
      expect(TraktAuth.challengeFor(sent['codeVerifier'] as String),
          asked.queryParameters['code_challenge']);
      expect(calls.single.headers['Authorization'], 'Bearer firebase-id');
      expect(auth.username, 'jane');
      expect(auth.connected, isTrue);
      expect(await auth.accessToken(), 'a');
      expect(calls, hasLength(1), reason: 'a fresh token is served from memory');
    });

    test('connect rejects a hand-back with the wrong state', () async {
      final (auth, calls) = build({},
          browser: (url) async => 'nextcue://trakt?code=abc&state=forged');
      await expectLater(auth.connect(), throwsA(isA<TraktException>()));
      expect(calls, isEmpty);
      expect(auth.connected, isFalse);
    });

    test('connected-app limit: from the server code or the sign-in redirect',
        () async {
      String ok(String url) =>
          'nextcue://trakt?code=abc&state=${Uri.parse(url).queryParameters['state']}';
      final (viaServer, _) = build({
        'POST /trakt/connect': (420, {'error': 'app_limit'}),
      }, browser: (url) async => ok(url));
      await expectLater(
          viaServer.connect(), throwsA(isA<TraktAppLimitException>()));

      final (viaRedirect, calls) = build({}, browser: (url) async =>
          'nextcue://trakt?error=access_denied&error_description=App%20limit%20reached');
      await expectLater(
          viaRedirect.connect(), throwsA(isA<TraktAppLimitException>()));
      expect(calls, isEmpty, reason: 'no code to exchange');
    });

    test('restore: 404 means not connected; 200 connects', () async {
      var (auth, _) = build({'GET /trakt/token': (404, {'error': 'x'})});
      await auth.restore();
      expect(auth.connected, isFalse);
      (auth, _) = build({
        'GET /trakt/token': (200, {'accessToken': 'a', 'expiresAt': future, 'username': 'jane'}),
      });
      await auth.restore();
      expect(auth.username, 'jane');
    });

    test('disconnect is safe without a connection or online account', () async {
      var (auth, calls) = build({}, idToken: () => null);
      await auth.disconnect();
      expect(calls, isEmpty);
      (auth, calls) = build({'POST /trakt/disconnect': (503, {'error': 'off'})});
      await auth.disconnect(); // server has Trakt off: nothing to revoke
      (auth, calls) = build({'POST /trakt/disconnect': (500, {'error': 'boom'})});
      await expectLater(auth.disconnect(), throwsA(isA<TraktException>()));
    });

    test('device flow: start, pending, then connected', () async {
      var answer = <String, Object>{'state': 'pending'};
      final (auth, _) = build({
        'POST /trakt/device/start': (200, {
          'deviceCode': 'dc', 'userCode': 'AB12CD34',
          'verificationUrl': 'https://trakt.tv/activate', 'interval': 5, 'expiresIn': 600,
        }),
      });
      // Swap the poll answer between calls.
      final (auth2, _) = build({
        'POST /trakt/device/start': (200, {
          'deviceCode': 'dc', 'userCode': 'AB12CD34',
          'verificationUrl': 'https://trakt.tv/activate', 'interval': 5, 'expiresIn': 600,
        }),
        'POST /trakt/device/poll': (200, answer),
      });
      final code = await auth.startDevice();
      expect(code.userCode, 'AB12CD34');
      expect(code.interval, const Duration(seconds: 5));
      expect(await auth2.pollDevice(code), 'pending');
      answer = {'accessToken': 'a', 'expiresAt': future, 'username': 'jane'};
      final (auth3, _) = build({'POST /trakt/device/poll': (200, answer)});
      expect(await auth3.pollDevice(code), 'connected');
      expect(auth3.username, 'jane');
    });
  });
}
