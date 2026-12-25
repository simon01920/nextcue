import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:showtrack/services/justwatch_api.dart';

Map<String, Object> _node(String title, int year, String imdb,
        [List<(String, String)> offers = const [('Netflix', 'FLATRATE')]]) =>
    {
      'node': {
        'content': {
          'title': title,
          'originalTitle': title,
          'originalReleaseYear': year,
          'externalIds': {'imdbId': imdb},
        },
        'offers': [
          for (final (name, type) in offers)
            {
              'monetizationType': type,
              'standardWebURL': 'https://example.com/$name',
              'package': {'clearName': name, 'icon': '/icon/1/s100/$name.{format}'},
            },
        ],
      },
    };

String _body(List<Map<String, Object>> edges) =>
    jsonEncode({'data': {'popularTitles': {'edges': edges}}});

void main() {
  test('both lookups go to the NextCue server, never to JustWatch', () async {
    final seen = <http.Request>[];
    final api = JustWatchApi(client: MockClient((req) async {
      seen.add(req);
      return http.Response(
          req.url.path.endsWith('offers')
              ? _body([_node('Tom & Jerry', 2021, 'tt1361336')])
              : '{"data":{"packages":[{"clearName":"Netflix",'
                  '"monetizationTypes":["FLATRATE"],"icon":"/icon/1/s100/n.{format}"}]}}',
          200);
    }));
    final offers = await api.offers(
        name: 'Tom & Jerry', isShow: false, year: 2021, countryCode: 'SK');
    expect(offers!.single.service, 'Netflix');
    final services = await api.services(countryCode: 'SK');
    expect(services!.single.name, 'Netflix');

    for (final r in seen) {
      expect(r.method, 'GET');
      expect(r.url.origin, 'https://api.nextcue.cc');
    }
    expect(seen.first.url.path, '/watch/offers');
    expect(seen.first.url.queryParameters,
        {'country': 'SK', 'type': 'MOVIE', 'q': 'Tom & Jerry'});
    expect(seen.last.url.path, '/watch/services');
    expect(seen.last.url.queryParameters, {'country': 'SK'});
  });

  test('a server error means "could not be reached", not "no offers"',
      () async {
    final api = JustWatchApi(
        client: MockClient((_) async => http.Response('{"error":"x"}', 502)));
    expect(await api.offers(name: 'Dexter', isShow: true), isNull);
    expect(await api.services(), isNull);
  });

  // What JustWatch SK really returns for "Dexter: Resurrection" (not in its
  // catalogue): the siblings, New Blood first.
  final dexter = _body([
    _node('Dexter: New Blood', 2021, 'tt14164730', [('SkyShowtime', 'FLATRATE')]),
    _node('Dexter', 2006, 'tt0773262'),
    _node('Dexter: Original Sin', 2024, 'tt32252772'),
    _node('Resurrection', 2014, 'tt2647586'),
  ]);

  test('a sequel missing from the catalogue matches nothing, not a sibling', () {
    expect(
        JustWatchApi.parseOffers(dexter,
            name: 'Dexter: Resurrection', year: 2025, imdbId: 'tt34276058'),
        isEmpty);
    expect(JustWatchApi.parseOffers(dexter, name: 'Dexter: Resurrection', year: 2025),
        isEmpty);
  });

  test('IMDb id wins over names; siblings resolve to themselves', () {
    expect(JustWatchApi.parseOffers(dexter, name: 'Whatever', imdbId: 'tt0773262').single.service,
        'Netflix');
    expect(JustWatchApi.parseOffers(dexter, name: 'Dexter', year: 2006).single.service,
        'Netflix');
    expect(JustWatchApi.parseOffers(dexter, name: 'dexter new blood', year: 2021).single.service,
        'SkyShowtime');
  });

  test('same name, wrong year or a different IMDb id is not a match', () {
    expect(JustWatchApi.parseOffers(dexter, name: 'Resurrection', year: 2025), isEmpty);
    expect(JustWatchApi.parseOffers(dexter, name: 'Dexter', imdbId: 'tt9999999'), isEmpty);
  });

  test('one offer per service, cheapest first; odd bodies are empty', () {
    final b = _body([
      _node('X', 2008, 'tt1', [('Amazon', 'BUY'), ('Netflix', 'FLATRATE'), ('Amazon', 'RENT')]),
    ]);
    final offers = JustWatchApi.parseOffers(b, name: 'X', year: 2008);
    expect(offers.map((o) => (o.service, o.type)),
        [('Netflix', 'FLATRATE'), ('Amazon', 'RENT')]);
    expect(offers.first.iconUrl, 'https://images.justwatch.com/icon/1/s100/Netflix.png');
    expect(JustWatchApi.parseOffers(_body([]), name: 'X'), isEmpty);
    expect(JustWatchApi.parseOffers('{"errors":[{}]}', name: 'X'), isEmpty);
  });
}
