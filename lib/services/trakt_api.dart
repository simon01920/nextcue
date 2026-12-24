import 'dart:convert';

import 'package:flutter/foundation.dart' show kIsWeb;

import 'package:http/http.dart' as http;

import 'api_cache.dart';
import 'rate_limiter.dart';

/// A Trakt answer the UI can explain.
class TraktException implements Exception {
  TraktException(this.status, this.message);
  final int status;
  final String message;
  @override
  String toString() => 'TraktException($status): $message';
}

/// HTTP 420: the user's free Trakt account hit one of its limits (watchlist
/// size, …). Retrying can't help; the UI shows the limit instead.
class TraktLimitException extends TraktException {
  TraktLimitException()
      : super(420, 'Your Trakt account has reached its limit for this. '
            'Trakt VIP raises it.');
}

/// A current access token, or null when Trakt isn't connected. [refresh]
/// asks the NextCue server again instead of using the token in memory.
/// The Trakt account already has as many connected apps as a free account
/// allows; the user must disconnect one or get Trakt VIP.
class TraktAppLimitException extends TraktException {
  TraktAppLimitException()
      : super(420, 'Your Trakt account has reached its limit of connected apps.');
}

typedef TraktTokenSource = Future<String?> Function({bool refresh});

/// Thin api.trakt.tv client (docs/TRAKT_PLAN.md section 8). Devices call
/// Trakt directly; the access token comes from the NextCue server
/// ([TraktAuth]), which owns refreshing.
///
/// Budgets: Trakt allows 1 write per second and 500 reads per 5 minutes per
/// user; reads stay at 400 to leave room for retries and other devices.
class TraktApi {
  TraktApi({
    this.clientId = TraktApi.clientIdFromEnv,
    http.Client? client,
    ApiCache? cache,
    this.token,
    RateLimiter? reads,
    RateLimiter? writes,
  })  : _client = client ?? http.Client(),
        _cache = cache,
        reads = reads ??
            RateLimiter(
                maxRequests: 400,
                per: const Duration(minutes: 5),
                maxConcurrent: 4),
        writes = writes ??
            RateLimiter(
                maxRequests: 1,
                per: const Duration(seconds: 1),
                maxConcurrent: 1,
                maxWait: const Duration(seconds: 30));

  /// The Trakt app's client id (public; `--dart-define=TRAKT_CLIENT_ID`).
  static const String clientIdFromEnv = String.fromEnvironment('TRAKT_CLIENT_ID');
  static const String base = 'https://api.trakt.tv';
  static const Duration requestTimeout = Duration(seconds: 15);

  final String clientId;
  final http.Client _client;
  final ApiCache? _cache;
  final RateLimiter reads;
  final RateLimiter writes;

  /// Where signed-in calls get their token; null = public calls only.
  TraktTokenSource? token;

  /// False without a client id: Trakt features stay hidden.
  bool get isConfigured => clientId.isNotEmpty;

  /// GET [path]. Public reads ([signedIn] false) may be cached for
  /// [cacheFor]; signed-in reads are always fresh.
  Future<dynamic> get(String path,
      {Map<String, String>? query,
      Duration? cacheFor,
      bool signedIn = false}) async {
    final uri = Uri.parse('$base$path').replace(queryParameters: query);
    Future<String> fetch() => _send('GET', uri, null, signedIn, reads);
    final cache = _cache;
    final body = cacheFor != null && !signedIn && cache != null
        ? await cache.through(
            key: 'trakt:$uri', ttl: cacheFor, fetch: fetch)
        : await fetch();
    return body.isEmpty ? null : jsonDecode(body);
  }

  /// POST [body] to [path] as the signed-in user.
  Future<dynamic> post(String path, Object body) async {
    final text =
        await _send('POST', Uri.parse('$base$path'), body, true, writes);
    return text.isEmpty ? null : jsonDecode(text);
  }

  /// DELETE [path] as the signed-in user.
  Future<void> delete(String path) =>
      _send('DELETE', Uri.parse('$base$path'), null, true, writes);

  Future<String> _send(String method, Uri uri, Object? body, bool signedIn,
          RateLimiter limiter) =>
      limiter.run(() async {
        if (!isConfigured) throw TraktException(0, 'Trakt is not set up.');
        String? bearer;
        if (signedIn) {
          bearer = await token?.call();
          if (bearer == null) throw TraktException(401, 'Connect Trakt first.');
        }
        Future<http.Response> call() {
          final req = http.Request(method, uri)
            ..headers.addAll({
              'Content-Type': 'application/json',
              'trakt-api-version': '2',
              'trakt-api-key': clientId,
              // Trakt's Cloudflare blocks Dart's default agent; browsers
              // send their own and refuse to let pages set one.
              if (!kIsWeb) 'User-Agent': 'NextCue/1.0 (+https://nextcue.cc)',
              if (bearer != null) 'Authorization': 'Bearer $bearer',
            });
          if (body != null) req.body = jsonEncode(body);
          return _client
              .send(req)
              .then(http.Response.fromStream)
              .timeout(requestTimeout);
        }

        var res = await call();
        if (res.statusCode == 401 && signedIn) {
          // The server may have refreshed it since; ask once more.
          bearer = await token?.call(refresh: true);
          if (bearer == null) throw TraktException(401, 'Connect Trakt first.');
          res = await call();
        }
        final s = res.statusCode;
        if (s >= 200 && s < 300) return res.body;
        if (s == 420) throw TraktLimitException();
        if (s == 429) {
          limiter.cooldown(retryAfter(res.headers));
          throw TraktException(429, 'Trakt is busy. Try again in a moment.');
        }
        if (s == 401) {
          throw TraktException(401, 'Trakt sign-in expired. Connect again.');
        }
        throw TraktException(s, 'Trakt answered HTTP $s.');
      });
}
