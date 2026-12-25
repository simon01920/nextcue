import 'dart:ui' show Locale;

import 'package:intl/intl.dart' show Intl;

import 'app_localizations.dart';

export 'app_localizations.dart';

/// The app's text in the current language. Ambient like AppColors, because
/// services without a BuildContext have messages too; the app root sets it
/// with [applyLocale] and rebuilds every widget when it changes.
AppLocalizations get l10n => _l10n;
AppLocalizations _l10n = lookupAppLocalizations(const Locale('en'));

/// Every language, in its own words (the same list as nextcue.cc).
const appLanguages = <(Locale, String)>[
  (Locale('en'), 'English'),
  (Locale('cs'), 'Čeština'),
  (Locale('de'), 'Deutsch'),
  (Locale('es'), 'Español'),
  (Locale('fr'), 'Français'),
  (Locale('it'), 'Italiano'),
  (Locale('hu'), 'Magyar'),
  (Locale('nl'), 'Nederlands'),
  (Locale('pl'), 'Polski'),
  (Locale('pt'), 'Português (Brasil)'),
  (Locale('ro'), 'Română'),
  (Locale('sk'), 'Slovenčina'),
  (Locale('tr'), 'Türkçe'),
  (Locale('uk'), 'Українська'),
  (Locale('ja'), '日本語'),
  (Locale('ko'), '한국어'),
  (Locale('zh'), '简体中文'),
  (_zhHant, '繁體中文'),
];
const _zhHant = Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant');

/// The first of [wanted] the app speaks, else English. Chinese goes by
/// script; browsers send only the region (zh-TW), so that decides then.
Locale pickLocale(Iterable<Locale>? wanted) {
  for (final w in wanted ?? const <Locale>[]) {
    if (w.languageCode == 'zh') {
      final hant = w.scriptCode == 'Hant' ||
          w.scriptCode == null && const {'TW', 'HK', 'MO'}.contains(w.countryCode);
      return hant ? _zhHant : const Locale('zh');
    }
    for (final (l, _) in appLanguages) {
      if (l.languageCode == w.languageCode) return l;
    }
  }
  return const Locale('en');
}

/// Makes [locale] (one of [appLanguages]) the app's language. Returns false
/// when it already was.
bool applyLocale(Locale locale) {
  if (l10n.localeName == locale.toString()) return false;
  _l10n = lookupAppLocalizations(locale);
  // Dates and numbers; intl knows Traditional Chinese by region only.
  Intl.defaultLocale = locale == _zhHant ? 'zh_TW' : locale.languageCode;
  return true;
}

/// Capitals for labels. Turkish has a dotted capital İ.
String caps(String s) =>
    (l10n.localeName == 'tr' ? s.replaceAll('i', 'İ') : s).toUpperCase();

/// The way back; Turkish I without a dot is ı.
String uncaps(String s) => (l10n.localeName == 'tr'
        ? s.replaceAll('I', 'ı').replaceAll('İ', 'i')
        : s)
    .toLowerCase();

/// TheTVDB's codes for the current language, best first.
List<String> get tvdbLanguages => switch (l10n.localeName) {
      'cs' => const ['ces'],
      'de' => const ['deu'],
      'es' => const ['spa'],
      'fr' => const ['fra'],
      'it' => const ['ita'],
      'hu' => const ['hun'],
      'nl' => const ['nld'],
      'pl' => const ['pol'],
      'pt' => const ['pt', 'por'], // Brazil, then Portugal
      'ro' => const ['ron'],
      'sk' => const ['slk'],
      'tr' => const ['tur'],
      'uk' => const ['ukr'],
      'ja' => const ['jpn'],
      'ko' => const ['kor'],
      'zh' => const ['zho'],
      'zh_Hant' => const ['zhtw', 'yue'],
      _ => const [],
    };

/// A genre as TheTVDB, AniList, Trakt or the taste quiz name it, in the
/// app's language. The English name stays the data; this is for showing.
String genreLabel(String genre) =>
    switch (genre.toLowerCase().replaceAll(RegExp('[^a-z]'), '')) {
      'action' => l10n.genreAction,
      'adventure' => l10n.genreAdventure,
      'animation' => l10n.genreAnimation,
      'anime' => l10n.genreAnime,
      'children' => l10n.genreChildren,
      'comedy' => l10n.genreComedy,
      'crime' => l10n.genreCrime,
      'documentary' => l10n.genreDocumentary,
      'drama' => l10n.genreDrama,
      'family' => l10n.genreFamily,
      'fantasy' => l10n.genreFantasy,
      'food' => l10n.genreFood,
      'gameshow' => l10n.genreGameShow,
      'history' => l10n.genreHistory,
      'horror' => l10n.genreHorror,
      'martialarts' => l10n.genreMartialArts,
      'miniseries' => l10n.genreMiniSeries,
      'music' => l10n.genreMusic,
      'musical' => l10n.genreMusical,
      'mystery' => l10n.genreMystery,
      'news' => l10n.genreNews,
      'psychological' => l10n.genrePsychological,
      'reality' => l10n.genreReality,
      'romance' => l10n.genreRomance,
      'scifi' || 'sciencefiction' => l10n.genreSciFi,
      'sliceoflife' => l10n.genreSliceOfLife,
      'soap' => l10n.genreSoap,
      'sport' || 'sports' => l10n.genreSport,
      'supernatural' => l10n.genreSupernatural,
      'suspense' => l10n.genreSuspense,
      'talkshow' || 'talk' => l10n.genreTalkShow,
      'thriller' => l10n.genreThriller,
      'travel' => l10n.genreTravel,
      'war' => l10n.genreWar,
      'western' => l10n.genreWestern,
      _ => genre,
    };

/// A title's status as TheTVDB or AniList name it, in the app's language.
String releaseStatusLabel(String status) =>
    switch (status.toLowerCase().replaceAll(RegExp('[^a-z]'), '')) {
      'ended' || 'finished' || 'completed' => l10n.statusEnded,
      'continuing' || 'releasing' => l10n.statusContinuing,
      'upcoming' || 'notyetreleased' => l10n.statusUpcoming,
      'released' => l10n.statusReleased,
      'announced' => l10n.statusAnnounced,
      'preproduction' || 'filmingpostproduction' => l10n.statusInProduction,
      'cancelled' || 'canceled' => l10n.statusCancelled,
      _ => status,
    };

/// An answer as it is saved ('SHOCKED', 'THE CAST', 'THEATER'...), in the
/// app's language. Saved answers stay English so they mean the same on
/// every device; anything else (a streaming service) shows as it is.
String answerLabel(String saved) => caps(switch (saved) {
      'PHONE' => l10n.devicePhone,
      'TABLET' => l10n.deviceTablet,
      'LAPTOP' => l10n.deviceLaptop,
      'THEATER' => l10n.whereTheater,
      'OTHER' => l10n.whereOther,
      'UNOFFICIAL' => l10n.whereUnofficial,
      'SHOCKED' => l10n.feelShocked,
      'FRUSTRATED' => l10n.feelFrustrated,
      'SAD' => l10n.feelSad,
      'REFLECTIVE' => l10n.feelReflective,
      'TOUCHED' => l10n.feelTouched,
      'AMUSED' => l10n.feelAmused,
      'SCARED' => l10n.feelScared,
      'BORED' => l10n.feelBored,
      'UNDERSTOOD' => l10n.feelUnderstood,
      'THRILLED' => l10n.feelThrilled,
      'CONFUSED' => l10n.feelConfused,
      'TENSE' => l10n.feelTense,
      'THE CAST' => l10n.interestCast,
      'THE PREMISE' => l10n.interestPremise,
      'THE CREATORS' => l10n.interestCreators,
      'THE NETWORK/PLATFORM' => l10n.interestNetwork,
      'THE STUDIO' => l10n.interestStudio,
      'THE FRANCHISE OR UNIVERSE' => l10n.interestFranchise,
      'THE REVIEWS' => l10n.interestReviews,
      'A FRIEND RECOMMENDED IT' => l10n.interestFriend,
      'YES' => l10n.yes,
      'MAYBE' => l10n.maybe,
      'NO' => l10n.no,
      _ => saved,
    });

/// A message from the NextCue server (it writes English), in the app's
/// language; one this version doesn't know shows as it came.
String serverMessage(String m) {
  int number() => int.tryParse(RegExp(r'\d+').firstMatch(m)?[0] ?? '') ?? 0;
  if (m.startsWith('Wait ')) return l10n.codeWait(number());
  if (m.startsWith('That code isn')) return l10n.codeWrong(number());
  if (m.startsWith('Enter all')) return l10n.verifySixDigits;
  if (m.startsWith('Trakt is not reachable')) return l10n.traktUnreachable;
  return switch (m) {
    'Too many codes requested today. Try again tomorrow.' => l10n.codeTooManyToday,
    'Ask for a new code first.' => l10n.codeAskFirst,
    'That code has expired. Ask for a new one.' => l10n.codeExpiredAsk,
    'Too many wrong tries. Ask for a new code.' => l10n.codeTooManyTries,
    "We couldn't send the email. Try again in a moment." => l10n.emailNotSent,
    'Enter a valid email address.' => l10n.authInvalidEmail,
    'Sign in first.' ||
    'Your session has expired. Sign in again.' =>
      l10n.authSessionExpired,
    'Trakt did not accept the sign-in. Try connecting again.' => l10n.traktMismatch,
    'Trakt is not available on the demo account.' => l10n.traktDemo,
    'Trakt is not connected.' => l10n.traktConnectFirst,
    'Trakt is not set up on the server.' => l10n.traktNotSetUp,
    _ => m,
  };
}
