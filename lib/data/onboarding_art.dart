import 'dart:math';

/// Hand-picked, text-free TVDB artwork for the onboarding backdrops (all
/// checked against the TVDB API: posters 680x1000, backgrounds 1920x1080,
/// the largest TVDB serves).
class OnboardingShow {
  final String name;
  final bool anime;

  /// Portrait art for phones. Empty: the wide art is centre-cropped instead.
  final List<String> posters;

  /// Landscape art for tablets and desktop.
  final List<String> wide;
  const OnboardingShow(this.name,
      {this.anime = false, this.posters = const [], required this.wide});
}

const _p = 'https://artworks.thetvdb.com/banners';

const List<OnboardingShow> onboardingShows = [
  OnboardingShow('Chainsaw Man', anime: true, posters: [
    '$_p/v4/series/397934/posters/6947d8c063d7c.jpg',
  ], wide: [
    '$_p/v4/series/397934/backgrounds/62f7545a78181.jpg',
  ]),
  OnboardingShow('Jujutsu Kaisen', anime: true, posters: [
    '$_p/v4/series/377543/posters/63c5a5d4749f7.jpg',
    '$_p/series/377543/posters/5fcba31de5d22.jpg',
  ], wide: [
    '$_p/series/377543/backgrounds/5ecb9a14ae26b.jpg',
  ]),
  OnboardingShow('House', posters: [
    '$_p/v4/series/73255/posters/63fb6db91d66b.jpg',
    '$_p/v4/series/73255/posters/63fb6dd78ed43.jpg',
    '$_p/v4/series/73255/posters/63fb6e7188e93.jpg',
    '$_p/v4/series/73255/posters/63fb6e2f5c60f.jpg',
    '$_p/v4/series/73255/posters/63fb6f1926d70.jpg',
  ], wide: [
    '$_p/fanart/original/73255-1.jpg',
  ]),
  OnboardingShow('Dexter: New Blood', posters: [
    '$_p/v4/series/412366/posters/618c08800e226.jpg',
    '$_p/v4/series/412366/posters/618c08e5bd35e.jpg',
    '$_p/v4/series/412366/posters/618c02f8c6de6.jpg',
  ], wide: [
    '$_p/v4/series/412366/backgrounds/618c12bc792ae.jpg',
  ]),
  OnboardingShow('The Walking Dead', posters: [
    '$_p/v4/series/153021/posters/62f80441502eb.jpg',
    '$_p/v4/series/153021/posters/62f803ef4793d.jpg',
    '$_p/v4/series/153021/posters/62f804f15e172.jpg',
  ], wide: [
    '$_p/fanart/original/153021-11.jpg',
  ]),
  OnboardingShow("Frieren: Beyond Journey's End", anime: true, posters: [
    '$_p/v4/series/424536/posters/64e6ad3162ae1.jpg',
    '$_p/v4/series/424536/posters/64e6a8b95dfad.jpg',
    '$_p/v4/series/424536/posters/64e6ae8755fdc.jpg',
  ], wide: [
    '$_p/v4/series/424536/backgrounds/6510a3aaeddcd.jpg',
  ]),
  OnboardingShow('The Apothecary Diaries', anime: true, posters: [
    '$_p/v4/series/431162/posters/63eda57ded888.jpg',
    '$_p/v4/series/431162/posters/64e74184b749a.jpg',
    '$_p/v4/series/431162/posters/64e877c71548e.jpg',
    '$_p/v4/series/431162/posters/660147c37d541.jpg',
  ], wide: [
    '$_p/v4/series/431162/backgrounds/668a75498d1ee.jpg',
  ]),
  OnboardingShow('Game of Thrones', wide: [
    '$_p/fanart/original/121361-83.jpg',
    '$_p/fanart/original/121361-14.jpg',
  ]),
  OnboardingShow('Breaking Bad', wide: [
    '$_p/fanart/original/81189-48.jpg',
    '$_p/fanart/original/81189-6.jpg',
  ]),
];

/// One image per onboarding page: [count] different shows in random order,
/// at least one of them anime, each with one of its images at random.
/// [wide] picks landscape art (tablet/desktop) instead of posters.
List<String> pickOnboardingArt(Random rnd,
    {required int count,
    required bool wide,
    List<OnboardingShow> shows = onboardingShows}) {
  final pool = [...shows]..shuffle(rnd);
  final picked = pool.take(count).toList();
  if (!picked.any((s) => s.anime)) {
    final anime = pool.skip(count).where((s) => s.anime);
    if (anime.isNotEmpty) picked[rnd.nextInt(picked.length)] = anime.first;
  }
  return [
    for (final s in picked)
      () {
        final images = wide || s.posters.isEmpty ? s.wide : s.posters;
        return images[rnd.nextInt(images.length)];
      }(),
  ];
}
