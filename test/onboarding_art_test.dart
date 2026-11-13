import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:showtrack/data/onboarding_art.dart';

void main() {
  OnboardingShow showOf(String url) => onboardingShows
      .firstWhere((s) => s.posters.contains(url) || s.wide.contains(url));

  test('every draw: 4 different shows, at least one anime', () {
    for (var seed = 0; seed < 500; seed++) {
      for (final wide in [false, true]) {
        final art = pickOnboardingArt(Random(seed), count: 4, wide: wide);
        final shows = art.map(showOf).toList();
        expect(art, hasLength(4));
        expect(shows.map((s) => s.name).toSet(), hasLength(4), reason: 'seed $seed');
        expect(shows.any((s) => s.anime), isTrue, reason: 'seed $seed');
        if (wide) {
          expect(art.every((u) => showOf(u).wide.contains(u)), isTrue);
        }
      }
    }
  });

  test('the order and picks vary between launches', () {
    final draws = {
      for (var seed = 0; seed < 50; seed++)
        pickOnboardingArt(Random(seed), count: 4, wide: false).join(),
    };
    expect(draws.length, greaterThan(30));
  });

  test('phones get posters where a show has them', () {
    final art = pickOnboardingArt(Random(1), count: 9, wide: false);
    for (final u in art) {
      final s = showOf(u);
      expect(s.posters.isEmpty ? s.wide : s.posters, contains(u));
    }
  });
}
