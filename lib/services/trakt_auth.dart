import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
import 'package:http/http.dart' as http;

import 'trakt_api.dart';
import 'tvdb_api.dart' show TvdbApi;

/// Opens [url] for sign-in and returns the URL Trakt redirected back to
/// (FlutterWebAuth2.authenticate; replaced in tests).
typedef BrowserSignIn = Future<String> Function(
    {required String url, required String callbackUrlScheme});

/// A started device-code sign-in (desktop): show [userCode], send the user
/// to [verificationUrl], then [TraktAuth.pollDevice] every [interval].
class TraktDeviceCode {
  TraktDeviceCode(this.deviceCode, this.userCode, this.verificationUrl,
      this.interval, this.expiresIn);
  final String deviceCode;
  final String userCode;
  final String verificationUrl;
  final Duration interval;
  final Duration expiresIn;
}

/// The user's Trakt connection. Connect once, use it on every device: the
/// NextCue API server holds the tokens (server/trakt.js) and hands each
/// device a current access token, kept here in memory only.
class TraktAuth extends ChangeNotifier {
  TraktAuth({
    required this.idToken,
    this.clientId = TraktApi.clientIdFromEnv,
    String server = TvdbApi.server,
    http.Client? client,
    BrowserSignIn? browser,
  })  : _server = server,
        _client = client ?? http.Client(),
        _browser = browser ?? _flutterWebAuth;

  /// The NextCue account's Firebase ID token (null = on-device account,
  /// which can't connect: the server keys tokens by Firebase uid).
  final Future<String?> Function() idToken;
  final String clientId;
  final String _server;
  final http.Client _client;
  final BrowserSignIn _browser;

  static Future<String> _flutterWebAuth(
          {required String url, required String callbackUrlScheme}) =>
      FlutterWebAuth2.authenticate(
          url: url, callbackUrlScheme: callbackUrlScheme);

  static const String authorizeUrl = 'https://auth.trakt.tv/oauth/authorize';
  static const String appRedirect = 'nextcue://trakt';

  String? _username;
  String? _access;
  DateTime? _expiresAt;

  /// The connected Trakt username, or null when not connected.
  String? get username => _username;
  bool get connected => _username != null || _access != null;
  bool get isConfigured => clientId.isNotEmpty;

  /// Desktop apps use the device code: there is no browser hand-back.
  static bool get usesDeviceCode =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.linux ||
          defaultTargetPlatform == TargetPlatform.macOS);

  /// Where Trakt sends the browser back: the web app's own trakt.html
  /// (web/trakt.html) on web, the app link elsewhere.
  static String redirectUri() =>
      kIsWeb ? '${Uri.base.origin}/trakt.html' : appRedirect;

  // ---- PKCE (RFC 7636) ----------------------------------------------------

  static String newVerifier([Random? random]) {
    const chars =
        'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-._~';
    final r = random ?? Random.secure();
    return List.generate(64, (_) => chars[r.nextInt(chars.length)]).join();
  }

  static String challengeFor(String verifier) => base64Url
      .encode(sha256.convert(ascii.encode(verifier)).bytes)
      .replaceAll('=', '');

  // ---- server calls -----------------------------------------------------------

  Future<(int, Map<String, dynamic>)> _call(String method, String path,
      [Map<String, dynamic>? body]) async {
    final id = await idToken();
    if (id == null) {
      throw TraktException(0, 'Trakt needs a NextCue online account.');
    }
    final http.Response res;
    try {
      final req = http.Request(method, Uri.parse('$_server$path'))
        ..headers.addAll({
          'Authorization': 'Bearer $id',
          'Content-Type': 'application/json',
        });
      if (body != null) req.body = jsonEncode(body);
      res = await _client
          .send(req)
          .then(http.Response.fromStream)
          .timeout(const Duration(seconds: 20));
    } catch (_) {
      throw TraktException(0, 'No connection. Try again in a moment.');
    }
    Map<String, dynamic> json = const {};
    try {
      json = jsonDecode(res.body) as Map<String, dynamic>;
    } catch (_) {}
    return (res.statusCode, json);
  }

  Never _fail(int status, Map<String, dynamic> body) {
    if (status == 420 && body['error'] == 'app_limit') {
      throw TraktAppLimitException();
    }
    throw TraktException(
        status, body['error'] as String? ?? 'Trakt could not be reached.');
  }

  /// Preview builds only (`--dart-define=TRAKT_SIMULATE_APP_LIMIT=true`):
  /// connecting fails as if the Trakt account were at its app limit, so the
  /// notice can be reviewed without a real limited account.
  static const simulateAppLimit =
      bool.fromEnvironment('TRAKT_SIMULATE_APP_LIMIT');

  void _take(Map<String, dynamic> j) {
    _access = j['accessToken'] as String?;
    _expiresAt = DateTime.fromMillisecondsSinceEpoch(
        (j['expiresAt'] as num?)?.toInt() ?? 0);
    _username = j['username'] as String? ?? _username;
    notifyListeners();
  }

  void _clear() {
    final was = connected;
    _access = null;
    _expiresAt = null;
    _username = null;
    if (was) notifyListeners();
  }

  /// Learns whether this NextCue account has Trakt connected (call after
  /// sign-in). Network trouble leaves the state unknown, not disconnected.
  Future<void> restore() async {
    _clear();
    if (!isConfigured) return;
    if (simulateAppLimit) return; // preview build: always start disconnected
    try {
      await accessToken(refresh: true);
    } on TraktException {
      // Offline or not set up: the next accessToken() call tries again.
    }
  }

  /// Forgets the connection in memory (NextCue logout); the server keeps it.
  void signOut() => _clear();

  /// A current access token; null when Trakt isn't connected. Matches
  /// [TraktTokenSource], so it plugs into [TraktApi.token].
  Future<String?> accessToken({bool refresh = false}) {
    final exp = _expiresAt;
    if (!refresh &&
        _access != null &&
        exp != null &&
        exp.isAfter(DateTime.now().add(const Duration(minutes: 5)))) {
      return Future.value(_access);
    }
    // Every Trakt call waiting on an expired token shares one server call.
    return _fetching ??= _fetchToken().whenComplete(() {
      _fetching = null;
    });
  }

  Future<String?>? _fetching;

  Future<String?> _fetchToken() async {
    final (status, body) = await _call('GET', '/trakt/token');
    if (status == 200) {
      _take(body);
      return _access;
    }
    if (status == 404) {
      _clear();
      return null;
    }
    _fail(status, body);
  }

  /// Phone and web: sign in on Trakt's page (PKCE), hand the code to the
  /// server. Throws [TraktException]; the user closing the page throws
  /// whatever the browser plugin throws (a PlatformException 'CANCELED').
  Future<void> connect() async {
    if (simulateAppLimit) throw TraktAppLimitException();
    final verifier = newVerifier();
    final state = newVerifier().substring(0, 24);
    final redirect = redirectUri();
    final url = Uri.parse(authorizeUrl).replace(queryParameters: {
      'response_type': 'code',
      'client_id': clientId,
      'redirect_uri': redirect,
      'state': state,
      'code_challenge': challengeFor(verifier),
      'code_challenge_method': 'S256',
    });
    final back = Uri.parse(
        await _browser(url: url.toString(), callbackUrlScheme: 'nextcue'));
    final error = back.queryParameters['error'];
    if (error != null) {
      final why = '$error ${back.queryParameters['error_description'] ?? ''}';
      if (why.toLowerCase().contains('limit')) throw TraktAppLimitException();
      throw TraktException(0, 'Trakt sign-in was cancelled.');
    }
    if (back.queryParameters['state'] != state) {
      throw TraktException(0, 'The Trakt sign-in did not match. Try again.');
    }
    final code = back.queryParameters['code'];
    if (code == null || code.isEmpty) {
      throw TraktException(0, 'Trakt sign-in was cancelled.');
    }
    final (status, body) = await _call('POST', '/trakt/connect',
        {'code': code, 'codeVerifier': verifier, 'redirectUri': redirect});
    if (status != 200) _fail(status, body);
    _take(body);
  }

  /// Desktop: starts the device-code sign-in.
  Future<TraktDeviceCode> startDevice() async {
    final (status, b) = await _call('POST', '/trakt/device/start');
    if (status != 200) _fail(status, b);
    return TraktDeviceCode(
      b['deviceCode'] as String,
      b['userCode'] as String,
      b['verificationUrl'] as String,
      Duration(seconds: (b['interval'] as num?)?.toInt() ?? 5),
      Duration(seconds: (b['expiresIn'] as num?)?.toInt() ?? 600),
    );
  }

  /// One poll: 'connected', or Trakt's state ('pending', 'slow_down',
  /// 'denied', 'expired', 'used', 'invalid', 'error').
  Future<String> pollDevice(TraktDeviceCode code) async {
    final (status, b) = await _call(
        'POST', '/trakt/device/poll', {'deviceCode': code.deviceCode});
    if (status != 200) _fail(status, b);
    if (b['accessToken'] != null) {
      _take(b);
      return 'connected';
    }
    return b['state'] as String? ?? 'error';
  }

  /// Revokes at Trakt and forgets the tokens on the server. Safe to call
  /// when nothing is connected; account deletion calls it first.
  Future<void> disconnect() async {
    // On-device accounts and a server with Trakt switched off (503) hold
    // no tokens, so there is nothing to revoke.
    if (await idToken() == null) return _clear();
    final (status, b) = await _call('POST', '/trakt/disconnect');
    if (status != 200 && status != 503) _fail(status, b);
    _clear();
  }
}
