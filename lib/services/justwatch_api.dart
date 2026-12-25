import 'dart:convert';
import 'dart:ui' show PlatformDispatcher;

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:http/http.dart' as http;

import 'api_cache.dart';

/// One way to watch a title (a streaming service, rental or purchase).
class WatchOffer {
  final String service;
  final String iconUrl;
  final String url;

  /// FLATRATE (subscription), FREE, ADS, RENT or BUY.
  final String type;
  const WatchOffer({
    required this.service,
    required this.iconUrl,
    required this.url,
    required this.type,
  });
}

/// Where-to-watch from JustWatch's public GraphQL endpoint.
///
/// shortcut: this is JustWatch's unofficial API (no key, CORS-enabled, used by
/// their own site); it can change or start blocking without notice, so every
/// failure degrades to an empty list. Move to a licensed source (JustWatch
/// partner API or TMDB watch providers) before a commercial release.
class JustWatchApi {
  JustWatchApi({http.Client? client, ApiCache? cache})
      : _client = client ?? http.Client(),
        _cache = cache;

  final http.Client _client;
  final ApiCache? _cache;

  static const _endpoint = 'https://apis.justwatch.com/graphql';
  static const _query = r'''
query S($f: TitleFilter!, $country: Country!, $language: Language!) {
  popularTitles(country: $country, filter: $f, first: 10) {
    edges { node {
      content(country: $country, language: $language) {
        title originalTitle originalReleaseYear externalIds { imdbId }
      }
      offers(country: $country, platform: WEB) {
        monetizationType standardWebURL
        package { clearName icon(profile: S100) }
      }
    } }
  }
}''';

  /// The device's country, else Slovakia (where most users are).
  static String get country {
    final c = PlatformDispatcher.instance.locale.countryCode;
    return c == null || c.isEmpty ? 'SK' : c.toUpperCase();
  }

  /// Offers for the title; empty when JustWatch doesn't list it for the
  /// country, null when JustWatch couldn't be reached.
  Future<List<WatchOffer>?> offers({
    required String name,
    required bool isShow,
    int? year,
    String? imdbId,
    String? countryCode,
  }) async {
    final vars = {
      'f': {
        'searchQuery': name,
        'objectTypes': [isShow ? 'SHOW' : 'MOVIE'],
      },
      'country': countryCode ?? country,
      'language': 'en',
    };
    Future<String> fetch() async {
      final res = await _client
          .post(Uri.parse(_endpoint),
              headers: {'Content-Type': 'application/json'},
              body: jsonEncode({'query': _query, 'variables': vars}))
          .timeout(const Duration(seconds: 12));
      if (res.statusCode != 200) throw Exception('JustWatch ${res.statusCode}');
      return res.body;
    }

    try {
      final cache = _cache;
      final body = cache == null
          ? await fetch()
          : await cache.through(
              key: 'justwatch:${ApiCache.hashKey(_query)}:${jsonEncode(vars)}',
              ttl: const Duration(hours: 24),
              fetch: fetch);
      return parseOffers(body, name: name, year: year, imdbId: imdbId);
    } catch (e) {
      debugPrint('JustWatch: request failed for "$name": $e');
      return null;
    }
  }

  /// Streaming services available in the country (subscription or free),
  /// for the "My services" picker; null when JustWatch couldn't be reached.
  Future<List<({String name, String iconUrl})>?> services(
      {String? countryCode}) async {
    final c = (countryCode ?? country).replaceAll(RegExp('[^A-Z]'), '');
    final query = 'query { packages(country: $c, platform: WEB, '
        'includeAddons: false) { clearName monetizationTypes icon(profile: S100) } }';
    Future<String> fetch() async {
      final res = await _client
          .post(Uri.parse(_endpoint),
              headers: {'Content-Type': 'application/json'},
              body: jsonEncode({'query': query}))
          .timeout(const Duration(seconds: 12));
      if (res.statusCode != 200) throw Exception('JustWatch ${res.statusCode}');
      return res.body;
    }

    try {
      final cache = _cache;
      final body = cache == null
          ? await fetch()
          : await cache.through(
              key: 'justwatch:packages:$c',
              ttl: const Duration(days: 7),
              fetch: fetch);
      return parseServices(body);
    } catch (e) {
      debugPrint('JustWatch: service list failed: $e');
      return null;
    }
  }

  /// Subscription and free services from a `packages` response; rent/buy-only
  /// stores are left out (nobody "subscribes" to them).
  static List<({String name, String iconUrl})> parseServices(String body) {
    final list = ((jsonDecode(body) as Map)['data'] as Map?)?['packages'] as List? ??
        const [];
    return [
      for (final p in list.cast<Map>())
        if ((p['monetizationTypes'] as List? ?? const [])
            .any((t) => t == 'FLATRATE' || t == 'FREE' || t == 'ADS'))
          (
            name: p['clearName'] as String,
            iconUrl: 'https://images.justwatch.com'
                '${(p['icon'] as String).replaceAll('{format}', 'png')}',
          ),
    ];
  }

  /// Letters and digits only, lowercased: "Dexter: New Blood" -> "dexternewblood".
  static String _norm(String s) =>
      s.toLowerCase().replaceAll(RegExp(r'[^\p{L}\p{N}]', unicode: true), '');

  /// The search result that IS this title, or null. Never "the closest":
  /// sequels and spin-offs share most of a name (Dexter / Dexter: New Blood
  /// / Dexter: Resurrection), and showing another show's services is worse
  /// than showing none.
  ///  1. Same IMDb id, when both sides have one.
  ///  2. Otherwise the exact same title (ignoring case and punctuation),
  ///     released within a year of [year] when that is known, and not
  ///     carrying a different IMDb id.
  static Map? matchTitle(List edges,
      {required String name, int? year, String? imdbId}) {
    final nodes = [for (final e in edges) (e as Map)['node'] as Map];
    Map content(Map n) => n['content'] as Map? ?? const {};
    String? imdb(Map n) =>
        (content(n)['externalIds'] as Map?)?['imdbId'] as String?;
    if (imdbId != null) {
      for (final n in nodes) {
        if (imdb(n) == imdbId) return n;
      }
    }
    final want = _norm(name);
    for (final n in nodes) {
      final c = content(n);
      final titles = {
        _norm('${c['title'] ?? ''}'),
        _norm('${c['originalTitle'] ?? ''}'),
      };
      if (!titles.contains(want)) continue;
      if (imdbId != null && imdb(n) != null) continue; // a different title
      final y = c['originalReleaseYear'];
      if (year != null && y is int && (y - year).abs() > 1) continue;
      return n;
    }
    return null;
  }

  /// One offer per service for the matching result, cheapest way first.
  static List<WatchOffer> parseOffers(String body,
      {required String name, int? year, String? imdbId}) {
    final edges = (((jsonDecode(body) as Map)['data'] as Map?)?['popularTitles']
            as Map?)?['edges'] as List? ??
        const [];
    final match = matchTitle(edges, name: name, year: year, imdbId: imdbId);
    if (match == null) {
      // Shows in `flutter run` / the browser console when checking a title.
      debugPrint('JustWatch: no match for "$name" ($year, $imdbId) among '
          '${[for (final e in edges) ((e as Map)['node'] as Map)['content']]}');
      return const [];
    }
    const rank = {'FREE': 0, 'ADS': 1, 'FLATRATE': 2, 'RENT': 3, 'BUY': 4};
    final offers = [
      for (final o in (match['offers'] as List? ?? const []).cast<Map>())
        WatchOffer(
          service: (o['package'] as Map)['clearName'] as String,
          iconUrl: 'https://images.justwatch.com'
              '${((o['package'] as Map)['icon'] as String).replaceAll('{format}', 'png')}',
          url: o['standardWebURL'] as String? ?? '',
          type: o['monetizationType'] as String? ?? '',
        ),
    ]..sort((a, b) => (rank[a.type] ?? 9).compareTo(rank[b.type] ?? 9));
    final seen = <String>{};
    return [for (final o in offers) if (seen.add(o.service)) o];
  }
}
