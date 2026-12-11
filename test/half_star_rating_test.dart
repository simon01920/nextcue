import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showtrack/state/app_state.dart';
import 'package:showtrack/widgets/half_star_rating.dart';

import 'cloud_sync_test.dart' show FakeCloud;

Future<void> _settle() async {
  for (var i = 0; i < 5; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('old 1-5 maps are doubled once; marked maps are kept', () {
    void check(Map<String, dynamic> raw, Map<String, int> values, bool migrated) {
      final (v, m) = AppState.migrateRatings(raw);
      expect(v, values);
      expect(m, migrated);
    }

    check({'a': 3, 'b': 5}, {'a': 6, 'b': 10}, true);
    check({'a': 7, '__scale': 10}, {'a': 7}, false);
    check({}, {}, false);
    check({'__scale': 10}, {}, false);
  });

  test('a device migrates its saved ratings once, never twice', () async {
    SharedPreferences.setMockInitialValues({
      'bingely.u.ratings': jsonEncode({'series-1:1:1': 4, 'series-1': 2}),
    });
    final a = AppState();
    await a.bind('u');
    expect(a.ratingOf('series-1:1:1'), 8);
    expect(a.ratingOf('series-1'), 4);
    await a.syncNow();
    final saved = jsonDecode((await SharedPreferences.getInstance())
        .getString('bingely.u.ratings')!) as Map<String, dynamic>;
    expect(saved['__scale'], 10);

    final b = AppState(); // next launch
    await b.bind('u');
    expect(b.ratingOf('series-1:1:1'), 8);
  });

  test('an unmigrated cloud copy is doubled when pulled; uploads are marked',
      () async {
    SharedPreferences.setMockInitialValues({});
    final cloud = FakeCloud()
      ..docs['u'] = {
        'ratings': jsonEncode({'movie-9': 5})
      };
    final s = AppState(cloud: cloud, cloudDebounce: Duration.zero);
    await s.bind('u');
    await _settle();
    expect(s.ratingOf('movie-9'), 10);
    s.rate('movie-9', 7);
    await s.syncNow();
    final up = jsonDecode(cloud.docs['u']!['ratings'] as String) as Map;
    expect(up, {'movie-9': 7, '__scale': 10});
  });

  testWidgets('left half of a star is the half step', (t) async {
    var value = 0;
    await t.pumpWidget(MaterialApp(
      home: Scaffold(
        body: StatefulBuilder(
          builder: (c, set) => HalfStarRating(
              value: value, onChanged: (v) => set(() => value = v)),
        ),
      ),
    ));
    await t.tap(find.byKey(const Key('star-5')));
    await t.pump();
    expect(value, 5);
    expect(find.byIcon(Icons.star_half), findsOneWidget);
    await t.tap(find.byKey(const Key('star-6')));
    await t.pump();
    expect(value, 6);
    expect(find.byIcon(Icons.star_half), findsNothing);
    expect(HalfStarRating.spoken(7), '3.5 of 5 stars');
    expect(HalfStarRating.spoken(0), 'not rated');
  });
}
