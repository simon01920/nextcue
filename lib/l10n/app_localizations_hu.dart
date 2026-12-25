// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get cancel => 'Mégse';

  @override
  String get close => 'Bezárás';

  @override
  String get save => 'Mentés';

  @override
  String get remove => 'Eltávolítás';

  @override
  String get undo => 'Visszavonás';

  @override
  String get skip => 'Kihagyás';

  @override
  String get back => 'Vissza';

  @override
  String get add => 'Hozzáadás';

  @override
  String get share => 'Megosztás';

  @override
  String get reload => 'Újratöltés';

  @override
  String get loading => 'Betöltés…';

  @override
  String get notSet => 'Nincs beállítva';

  @override
  String get loadingFailed => 'Nem sikerült betölteni.';

  @override
  String get errorTryAgain => 'Valami hiba történt. Próbáld újra.';

  @override
  String errorWithCode(Object code) {
    return 'Ez nem sikerült ($code). Próbáld újra.';
  }

  @override
  String get unknown => 'Ismeretlen';

  @override
  String get show => 'Sorozat';

  @override
  String get shows => 'Sorozatok';

  @override
  String get movie => 'Film';

  @override
  String get movies => 'Filmek';

  @override
  String get series => 'Sorozat';

  @override
  String get explore => 'Felfedezés';

  @override
  String get profile => 'Profil';

  @override
  String get settings => 'Beállítások';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Jelszó';

  @override
  String get username => 'Felhasználónév';

  @override
  String get country => 'Ország';

  @override
  String get comments => 'Hozzászólások';

  @override
  String get privacy => 'Adatvédelem';

  @override
  String get today => 'Ma';

  @override
  String get yesterday => 'Tegnap';

  @override
  String get earlier => 'Korábban';

  @override
  String get justNow => 'az imént';

  @override
  String minutesAgo(Object n) {
    return '$n perce';
  }

  @override
  String hoursAgo(Object n) {
    return '$n órája';
  }

  @override
  String daysAgo(Object n) {
    return '$n napja';
  }

  @override
  String monthsAgo(Object n) {
    return '$n hónapja';
  }

  @override
  String get nowShort => 'most';

  @override
  String minutesShort(Object n) {
    return '$n p';
  }

  @override
  String hoursShort(Object n) {
    return '$n ó';
  }

  @override
  String daysShort(Object n) {
    return '$n n';
  }

  @override
  String showsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sorozat',
    );
    return '$_temp0';
  }

  @override
  String moviesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n film',
    );
    return '$_temp0';
  }

  @override
  String episodeN(Object n) {
    return '$n. rész';
  }

  @override
  String seasonN(Object n) {
    return '$n. évad';
  }

  @override
  String seasonsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n évad',
    );
    return '$_temp0';
  }

  @override
  String get watching => 'Nézem';

  @override
  String get planToWatch => 'Meg akarom nézni';

  @override
  String get completed => 'Befejezve';

  @override
  String get stopped => 'Abbahagyva';

  @override
  String get notStarted => 'Nincs elkezdve';

  @override
  String get watchLater => 'Megnézem később';

  @override
  String get notAdded => 'Nincs hozzáadva';

  @override
  String get newEpisode => 'Új rész';

  @override
  String get statusEnded => 'Véget ért';

  @override
  String get statusContinuing => 'Folytatódik';

  @override
  String get statusUpcoming => 'Hamarosan';

  @override
  String get statusReleased => 'Megjelent';

  @override
  String get statusAnnounced => 'Bejelentve';

  @override
  String get statusInProduction => 'Készül';

  @override
  String get statusCancelled => 'Törölve';

  @override
  String get genreAction => 'Akció';

  @override
  String get genreAdventure => 'Kaland';

  @override
  String get genreAnimation => 'Animáció';

  @override
  String get genreAnime => 'Anime';

  @override
  String get genreChildren => 'Gyerek';

  @override
  String get genreComedy => 'Vígjáték';

  @override
  String get genreCrime => 'Krimi';

  @override
  String get genreDocumentary => 'Dokumentum';

  @override
  String get genreDrama => 'Dráma';

  @override
  String get genreFamily => 'Családi';

  @override
  String get genreFantasy => 'Fantasy';

  @override
  String get genreFood => 'Gasztronómia';

  @override
  String get genreGameShow => 'Vetélkedő';

  @override
  String get genreHistory => 'Történelmi';

  @override
  String get genreHorror => 'Horror';

  @override
  String get genreMartialArts => 'Harcművészet';

  @override
  String get genreMiniSeries => 'Minisorozat';

  @override
  String get genreMusic => 'Zene';

  @override
  String get genreMusical => 'Musical';

  @override
  String get genreMystery => 'Rejtély';

  @override
  String get genreNews => 'Hírek';

  @override
  String get genrePsychological => 'Pszichológiai';

  @override
  String get genreReality => 'Valóságshow';

  @override
  String get genreRomance => 'Romantikus';

  @override
  String get genreSciFi => 'Sci-fi';

  @override
  String get genreSliceOfLife => 'Hétköznapi élet';

  @override
  String get genreSoap => 'Szappanopera';

  @override
  String get genreSport => 'Sport';

  @override
  String get genreSupernatural => 'Természetfeletti';

  @override
  String get genreSuspense => 'Feszültség';

  @override
  String get genreTalkShow => 'Talkshow';

  @override
  String get genreThriller => 'Thriller';

  @override
  String get genreTravel => 'Utazás';

  @override
  String get genreWar => 'Háborús';

  @override
  String get genreWestern => 'Western';

  @override
  String get introTitle1a => 'Kövesd okosabban.';

  @override
  String get introTitle1b => 'Tudd, mi jön.';

  @override
  String get introBody1 =>
      'A NextCue a sorozataid és filmjeid otthona. Mindig pontosan tudod, melyik rész következik.';

  @override
  String get introTitle2a => 'Húzd el. Láttad.';

  @override
  String get introTitle2b => 'Kész.';

  @override
  String get introBody2 =>
      'Egy húzás megjelöli a részt látottként, a visszahúzás visszavonja. Még sosem volt ilyen gyors naprakésznek lenni.';

  @override
  String get introTitle3a => 'Nem tudsz dönteni?';

  @override
  String get introTitle3b => 'Pörgesd meg.';

  @override
  String get introBody3 =>
      'A szerencsekerék vagy egy pénzérme választ a listádról estére, hogy nézéssel teljen az este, ne keresgéléssel.';

  @override
  String get introTitle4a => 'A polcod.';

  @override
  String get introTitle4b => 'A statisztikád.';

  @override
  String get introBody4 =>
      'A befejezett címek egy gyűjtői polcra kerülnek, és minden megnézett rész a saját statisztikáidat és grafikonjaidat építi.';

  @override
  String get introContinue => 'Tovább';

  @override
  String get introJoin => 'Csatlakozás';

  @override
  String introLegal(Object terms, Object privacy) {
    return 'A folytatással elfogadod ezeket: $terms és $privacy.';
  }

  @override
  String get introTerms => 'Felhasználási feltételek';

  @override
  String get introPrivacy => 'Adatvédelmi szabályzat';

  @override
  String get tagline => 'Kövess minden sorozatot. Ne maradj le semmiről.';

  @override
  String get displayName => 'Megjelenített név';

  @override
  String get logIn => 'Bejelentkezés';

  @override
  String get register => 'Regisztráció';

  @override
  String get createAccount => 'Fiók létrehozása';

  @override
  String get continueWithApple => 'Folytatás Apple-fiókkal';

  @override
  String get continueWithGoogle => 'Folytatás Google-fiókkal';

  @override
  String get forgotPassword => 'Elfelejtetted a jelszavad?';

  @override
  String get enterEmailFirst =>
      'Írd be fent az e-mail-címed, majd koppints újra.';

  @override
  String resetLinkSent(Object email) {
    return 'Ha van fiók ehhez a címhez: $email, a visszaállító link már úton van.';
  }

  @override
  String get haveAccount => 'Van már fiókod?';

  @override
  String get noAccount => 'Nincs még fiókod?';

  @override
  String get tryDemo => 'Demó kipróbálása';

  @override
  String get tryDemoHint => 'Kész fiók felfedezhető sorozatokkal';

  @override
  String get hidePassword => 'Jelszó elrejtése';

  @override
  String get showPassword => 'Jelszó megjelenítése';

  @override
  String get ruleLength => 'Legalább 8 karakter';

  @override
  String get ruleUpper => 'Egy nagybetű';

  @override
  String get ruleLower => 'Egy kisbetű';

  @override
  String get ruleNumber => 'Egy szám';

  @override
  String get ruleNoName => 'Nem lehet benne a neved vagy az e-mail-címed';

  @override
  String passwordNeeds(Object rules) {
    return 'A jelszóhoz kell: $rules.';
  }

  @override
  String get authNeedsOnline => 'Ehhez online fiók kell.';

  @override
  String get authCancelled => 'Bejelentkezés megszakítva.';

  @override
  String get authInvalidEmail => 'Adj meg egy érvényes e-mail-címet.';

  @override
  String get authShortPassword => 'A jelszó legalább 6 karakter legyen.';

  @override
  String get authEmailTaken => 'Ezzel az e-mail-címmel már van fiók.';

  @override
  String get authNoAccount =>
      'Ehhez az e-mail-címhez nincs fiók, előbb regisztrálj.';

  @override
  String get authWrongPassword => 'Hibás jelszó.';

  @override
  String get authNotSignedIn => 'Nem vagy bejelentkezve.';

  @override
  String get authGoogleFailed =>
      'Nem sikerült a Google-bejelentkezés. Próbáld újra.';

  @override
  String get authNotAllowedHere => 'Erről a címről nem lehet bejelentkezni.';

  @override
  String get authWeakPassword => 'Ez a jelszó túl gyenge.';

  @override
  String get authLinkUsed =>
      'A link lejárt, vagy már felhasználták. Kérj új e-mailt.';

  @override
  String get authLoginAgain =>
      'A biztonság kedvéért jelentkezz ki, majd be, és próbáld újra.';

  @override
  String get authEmailSentRecently =>
      'Nemrég küldtünk e-mailt. Nézd meg a postaládádat, vagy várj egy percet.';

  @override
  String get authWrongLogin => 'Hibás e-mail-cím vagy jelszó.';

  @override
  String get authDisabled => 'Ezt a fiókot letiltották.';

  @override
  String get authTooManyTries =>
      'Túl sok próbálkozás. Várj egy kicsit, és próbáld újra.';

  @override
  String get authNoConnection =>
      'Nincs kapcsolat. Ellenőrizd a hálózatot, és próbáld újra.';

  @override
  String get authMethodOff =>
      'Ez a bejelentkezési mód még nincs bekapcsolva az alkalmazásban.';

  @override
  String get authUsePassword =>
      'Ehhez az e-mail-címhez már van fiók. Jelentkezz be a jelszavaddal.';

  @override
  String get authAllowPopups =>
      'Engedélyezd a felugró ablakokat ezen az oldalon, és próbáld újra.';

  @override
  String get authEmailConfirmed =>
      'Az e-mail-cím megerősítve. A folytatáshoz jelentkezz be.';

  @override
  String get authNameLength => 'A név 1–40 karakter lehet.';

  @override
  String get authSessionExpired => 'A munkameneted lejárt. Jelentkezz be újra.';

  @override
  String get emailNotSent => 'Nem sikerült elküldeni az e-mailt. Próbáld újra.';

  @override
  String get codeNotSent => 'Nem sikerült elküldeni a kódot.';

  @override
  String get codeNotChecked =>
      'Nem sikerült ellenőrizni a kódot. Próbáld újra.';

  @override
  String codeWait(Object seconds) {
    return 'Várj $seconds másodpercet, mielőtt új kódot kérsz.';
  }

  @override
  String get codeTooManyToday => 'Ma már túl sok kódot kértél. Próbáld holnap.';

  @override
  String get codeAskFirst => 'Előbb kérj új kódot.';

  @override
  String get codeExpiredAsk => 'Ez a kód lejárt. Kérj újat.';

  @override
  String get codeTooManyTries => 'Túl sok hibás próbálkozás. Kérj új kódot.';

  @override
  String codeWrong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ez a kód nem jó. Még $n próbálkozásod van.',
    );
    return '$_temp0';
  }

  @override
  String get verifyTitle => 'Erősítsd meg az e-mail-címed';

  @override
  String get verifySixDigits => 'Add meg a kód mind a 6 számjegyét.';

  @override
  String get verifyYourAddress => 'a címed';

  @override
  String verifyCodeResent(Object email) {
    return 'Új kódot küldtünk ide: $email.';
  }

  @override
  String verifyLinkResent(Object email, Object button) {
    return 'Megerősítő linket küldtünk ide: $email. Nyisd meg, majd koppints erre: „$button”.';
  }

  @override
  String verifyLinkIntro(Object email) {
    return 'Megerősítő linket küldtünk ide: $email. Nyisd meg ezen az eszközön, aztán gyere vissza. Ha nem látod, nézd meg a spam mappát.';
  }

  @override
  String verifyCodeIntro(Object email) {
    return '6 jegyű kódot küldtünk ide: $email. Írd be lent. Ha nem látod, nézd meg a spam mappát.';
  }

  @override
  String get verifyOpenedLink => 'Megnyitottam a linket';

  @override
  String get verifyNotYet =>
      'Még nincs megerősítve. Előbb nyisd meg az e-mailben kapott linket.';

  @override
  String get confirm => 'Megerősítés';

  @override
  String verifySendAgainIn(Object seconds) {
    return 'Újraküldés $seconds mp múlva';
  }

  @override
  String get verifySendAgain => 'E-mail újraküldése';

  @override
  String get verifyOtherAccount => 'Másik fiók használata';

  @override
  String get watchList => 'Listám';

  @override
  String get upcoming => 'Hamarosan';

  @override
  String get watchlistEmpty => 'Üres a listád!';

  @override
  String get watchlistEmptyHint =>
      'Adj hozzá sorozatokat, amelyeket látni szeretnél.';

  @override
  String get browseAllShows => 'Összes sorozat böngészése';

  @override
  String get browseAllMovies => 'Összes film böngészése';

  @override
  String get continueWatching => 'Folytatás';

  @override
  String get staleShows => 'Régóta nem nézted';

  @override
  String get allFiltered => 'A szűrő mindent elrejtett';

  @override
  String get allFilteredHint =>
      'Módosítsd a csatornaszűrőt itt: Beállítások > Hamarosan.';

  @override
  String get filterNetworks => 'Csatornák szűrése';

  @override
  String get nothingUpcoming => 'Még semmi sem jön!';

  @override
  String get nothingUpcomingHint =>
      'Itt jelennek meg a követett sorozataid részei.';

  @override
  String get thisWeek => 'Ezen a héten';

  @override
  String get later => 'Később';

  @override
  String get scrollUpForHistory => 'Görgess fel a legutóbb nézettekhez';

  @override
  String get nothingAiring => 'Ezen a napon nincs semmi.';

  @override
  String caughtUpCount(Object n) {
    return 'Naprakész ($n)';
  }

  @override
  String get allCaughtUp => 'Naprakész';

  @override
  String unwatchedSnack(Object title, Object episode) {
    return '$title $episode: nem látottként jelölve';
  }

  @override
  String watchedSnack(Object title, Object episode) {
    return '$title $episode: látottként jelölve';
  }

  @override
  String get latest => 'Legújabb';

  @override
  String get days => 'Nap';

  @override
  String get unwatch => 'Nem láttam';

  @override
  String get upcomingMoviesEmpty => 'Nincs közelgő film!';

  @override
  String get upcomingMoviesHint =>
      'Adj hozzá filmeket, amelyeket látni szeretnél.';

  @override
  String get watchNext => 'Következik';

  @override
  String get watchHistory => 'Előzmények';

  @override
  String get historyEmpty =>
      'Még nem néztél semmit.\nA kipipált részek itt jelennek meg, hogy javíthasd a tévedéseket.';

  @override
  String historyLast(Object n) {
    return 'Az utolsó $n rész';
  }

  @override
  String get historyAll => 'Ennyi, amit eddig láttál';

  @override
  String historySeeAll(Object n) {
    return 'Teljes előzmény ($n)';
  }

  @override
  String watchedAgo(Object ago) {
    return 'Megnézve: $ago';
  }

  @override
  String get markNotWatched => 'Megjelölés nem látottként';

  @override
  String get markedNotWatched => 'Nem látottként jelölve';

  @override
  String markEpisodeWatched(Object episode) {
    return '$episode megjelölése látottként';
  }

  @override
  String get unwatchLast => 'Utolsó rész visszavonása';

  @override
  String markAllWatched(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Mind a(z) $n rész megjelölése látottként',
    );
    return '$_temp0';
  }

  @override
  String get clearHistoryOfTitle => 'A cím előzményeinek törlése';

  @override
  String get addFavourite => 'Hozzáadás a kedvencekhez';

  @override
  String get removeFavourite => 'Eltávolítás a kedvencek közül';

  @override
  String shelfFull(Object n) {
    return 'A kedvencek polca megtelt ($n). Előbb vegyél le róla valamit.';
  }

  @override
  String get openDetails => 'Részletek megnyitása';

  @override
  String get removeFromLists => 'Eltávolítás a listáimról';

  @override
  String episodesOf(Object watched, Object total) {
    return '$watched / $total rész';
  }

  @override
  String episodesWatchedOf(Object watched, Object total) {
    return 'Megnézett részek: $watched / $total';
  }

  @override
  String get status => 'Állapot';

  @override
  String removedFromLists(Object title) {
    return '$title: eltávolítva a listáidról';
  }

  @override
  String addedToPlan(Object title) {
    return '$title: felkerült a megnézendők közé';
  }

  @override
  String get removeShowQ => 'Eltávolítod ezt a sorozatot?';

  @override
  String get removeMovieQ => 'Eltávolítod ezt a filmet?';

  @override
  String removeManyQ(Object titles) {
    return 'Eltávolítod? ($titles)';
  }

  @override
  String removeSure(Object titles) {
    return 'Biztosan eltávolítod a könyvtáradból? ($titles)';
  }

  @override
  String removeKeepQ(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n részt láttál.',
    );
    return '$_temp0 Megtartod őket az előzményekben és a statisztikában, vagy ezeket is törlöd?';
  }

  @override
  String get keepHistory => 'Előzmények megtartása';

  @override
  String get deleteEpisodes => 'Részek törlése';

  @override
  String removedTitles(Object titles) {
    return 'Eltávolítva: $titles';
  }

  @override
  String removedTitlesHistory(Object titles) {
    return 'Eltávolítva a megnézett részekkel együtt: $titles';
  }

  @override
  String get upNext => 'Következik';

  @override
  String episodeMarkedWatched(Object episode) {
    return '$episode: látottként jelölve';
  }

  @override
  String get markWatched => 'Megjelölés látottként';

  @override
  String get markedWatched => 'Látottként jelölve';

  @override
  String get watchedRewind => 'Megnézve. Ne felejtsd el visszatekerni.';

  @override
  String get tape => 'Kazetta';

  @override
  String get tapeHint => 'Koppints kétszer a megtekintéshez';

  @override
  String get tapeTurnHint => 'Kazetta. Húzd oldalra a forgatáshoz.';

  @override
  String get tapeTurned => 'Elforgatva';

  @override
  String get tapeFront => 'Előlap';

  @override
  String get tapeSpine => 'Gerinc';

  @override
  String get tapeOpenSide => 'Nyitott oldal, a kazetta címkéje';

  @override
  String get tapeBack => 'Hátlap';

  @override
  String tapeDegrees(Object n) {
    return '$n fok';
  }

  @override
  String tapeNext(Object episode) {
    return 'következik: $episode';
  }

  @override
  String get favourites => 'Kedvencek';

  @override
  String get favouritesEmpty =>
      'Koppints egy sorozat vagy film szívére, és a kazettája a polcra kerül.';

  @override
  String get about => 'Infó';

  @override
  String get episodes => 'Részek';

  @override
  String get more => 'Továbbiak';

  @override
  String get startWatching => 'Nézés elkezdése';

  @override
  String get customize => 'Testreszabás';

  @override
  String get takeOffShelf => 'Levétel a polcról';

  @override
  String get addToShelf => 'Fel a kedvencek polcára';

  @override
  String get stopWatching => 'Nézés abbahagyása';

  @override
  String get removeShow => 'Sorozat eltávolítása';

  @override
  String get removeMovie => 'Film eltávolítása';

  @override
  String shareTitle(Object title) {
    return '$title – a NextCue-ban követem';
  }

  @override
  String get copied => 'Vágólapra másolva';

  @override
  String get changePoster => 'Poszter cseréje';

  @override
  String get changeBanner => 'Borítókép cseréje';

  @override
  String get cast => 'Szereplők';

  @override
  String get peopleAlsoWatched => 'Mások ezt is nézték';

  @override
  String get whereToWatch => 'Hol nézhető';

  @override
  String get lookingUp => 'Keresés…';

  @override
  String get offersFailed => 'Most nem ellenőrizhető. Próbáld később.';

  @override
  String notOnJustWatch(Object country) {
    return 'Nincs a JustWatch listáján itt: $country';
  }

  @override
  String get dataFromJustWatch => 'Adatok: JustWatch';

  @override
  String get offerStream => 'Stream';

  @override
  String get offerFree => 'Ingyenes';

  @override
  String get offerRent => 'Kölcsönzés';

  @override
  String get offerBuy => 'Vásárlás';

  @override
  String get offerYours => 'A tiéd';

  @override
  String get offerYourService => 'a te szolgáltatásod';

  @override
  String get askInterestShow => 'Mi érdekel leginkább ebben a sorozatban?';

  @override
  String get askInterestMovie => 'Mi érdekel leginkább ebben a filmben?';

  @override
  String get pickAny => 'Többet is választhatsz';

  @override
  String get interestCast => 'A szereplők';

  @override
  String get interestPremise => 'Az alapötlet';

  @override
  String get interestCreators => 'Az alkotók';

  @override
  String get interestNetwork => 'A csatorna/platform';

  @override
  String get interestStudio => 'A stúdió';

  @override
  String get interestFranchise => 'A széria vagy univerzum';

  @override
  String get interestReviews => 'A kritikák';

  @override
  String get interestFriend => 'Egy barát ajánlotta';

  @override
  String get askRecommend => 'Ajánlanád másnak?';

  @override
  String get yes => 'Igen';

  @override
  String get maybe => 'Talán';

  @override
  String get no => 'Nem';

  @override
  String get showInfo => 'A sorozatról';

  @override
  String get movieInfo => 'A filmről';

  @override
  String addedByShow(Object n) {
    return '$n ember adta hozzá ezt a sorozatot';
  }

  @override
  String addedByMovie(Object n) {
    return '$n ember adta hozzá ezt a filmet';
  }

  @override
  String traktRating(Object rating, Object votes) {
    return 'Trakt-értékelés: 10-ből $rating, $votes szavazat';
  }

  @override
  String get continueTracking => 'Követés folytatása';

  @override
  String get allEpisodes => 'Összes rész';

  @override
  String markedUnwatchedX(Object what) {
    return '$what: nem látottként jelölve';
  }

  @override
  String markedWatchedX(Object what) {
    return '$what: látottként jelölve';
  }

  @override
  String get whereWatched => 'Hol nézted?';

  @override
  String get whereTheater => 'Mozi';

  @override
  String get whereOther => 'Máshol';

  @override
  String get whereUnofficial => 'Nem hivatalos';

  @override
  String get rateShow => 'Értékeld a sorozatot';

  @override
  String get rateMovie => 'Értékeld a filmet';

  @override
  String get showRating => 'A sorozat értékelése';

  @override
  String get movieRating => 'A film értékelése';

  @override
  String get noArtwork => 'Nincs másik kép.';

  @override
  String get posterUpdated => 'Poszter lecserélve';

  @override
  String get bannerUpdated => 'Borítókép lecserélve';

  @override
  String get selected => 'Kiválasztva';

  @override
  String get spoilersAhead => 'Vigyázat, spoiler';

  @override
  String get spoilersBody =>
      'Ezt a részt még nem jelölted látottként, a beszélgetésben pedig minden szóba kerül, ami benne történik.\n\nElőbb jelöld látottként, vagy less be saját felelősségre.';

  @override
  String get notYet => 'Még nem';

  @override
  String get peekAnyway => 'Azért belesek';

  @override
  String get markAsWatched => 'Megjelölés látottként';

  @override
  String get watched => 'Láttam';

  @override
  String get notWatched => 'Nem láttam';

  @override
  String get markToRate =>
      'Jelöld a részt látottként, hogy értékelhesd, reagálhass és kedvencet választhass.';

  @override
  String get watchedOn => 'Ezen néztem';

  @override
  String get devicePhone => 'Telefon';

  @override
  String get deviceTablet => 'Tablet';

  @override
  String get deviceLaptop => 'Laptop';

  @override
  String get rateBad => 'Rossz';

  @override
  String get rateOk => 'OK';

  @override
  String get rateGood => 'Jó';

  @override
  String get rateGreat => 'Szuper';

  @override
  String get rateWow => 'Hűha';

  @override
  String get rateEpisode => 'Értékeld ezt a részt';

  @override
  String get episodeRating => 'A rész értékelése';

  @override
  String get rating => 'Értékelés';

  @override
  String get notRated => 'nincs értékelve';

  @override
  String starsOf(Object n) {
    return '5-ből $n csillag';
  }

  @override
  String get howFeel => 'Milyen érzés volt?';

  @override
  String get feelShocked => 'Döbbenet';

  @override
  String get feelFrustrated => 'Bosszúság';

  @override
  String get feelSad => 'Szomorúság';

  @override
  String get feelReflective => 'Merengés';

  @override
  String get feelTouched => 'Meghatottság';

  @override
  String get feelAmused => 'Derű';

  @override
  String get feelScared => 'Félelem';

  @override
  String get feelBored => 'Unalom';

  @override
  String get feelUnderstood => 'Megértés';

  @override
  String get feelThrilled => 'Izgalom';

  @override
  String get feelConfused => 'Zavar';

  @override
  String get feelTense => 'Feszültség';

  @override
  String get favoriteQ => 'Ki volt a kedvenced?';

  @override
  String get episodeInfo => 'A részről';

  @override
  String get noSynopsis => 'Még nincs leírás.';

  @override
  String get pullForDiscussion => 'Húzd fel a beszélgetéshez';

  @override
  String get discussionLocked => 'A beszélgetés zárolva';

  @override
  String get discussionLockedHint =>
      'Előbb nézd végig a részt, itt spoilerek vannak.';

  @override
  String get unlockDiscussion => 'Beszélgetés feloldása';

  @override
  String get discussion => 'Beszélgetés';

  @override
  String get write => 'Írok';

  @override
  String get commentsFailed =>
      'Nem sikerült betölteni a hozzászólásokat. Próbáld később.';

  @override
  String get noEpisodeComments => 'Ehhez a részhez még nincs hozzászólás.';

  @override
  String get commentMinWords => 'Írj legalább 5 szót.';

  @override
  String get commentDemo =>
      'A hozzászóláshoz saját fiók kell. A demófiók csak nézelődésre való.';

  @override
  String get commentConnectTitle => 'Kapcsold össze a Traktot, és szólj hozzá';

  @override
  String get commentConnectBody =>
      'A hozzászólások, válaszok és kedvelések a Trakt-fiókoddal jelennek meg. Kapcsold össze egyszer a Beállításokban.';

  @override
  String get notNow => 'Most nem';

  @override
  String get openSettings => 'Beállítások megnyitása';

  @override
  String get postFailed => 'Nem sikerült közzétenni. Próbáld újra.';

  @override
  String get addComment => 'Hozzászólás írása';

  @override
  String replyTo(Object user) {
    return 'Válasz neki: $user';
  }

  @override
  String get commentRules => 'A Trakton jelenik meg, angolul. Legalább 5 szó.';

  @override
  String get commentHint => 'Mit gondolsz róla?';

  @override
  String commentReview(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n szó',
    );
    return '$_temp0: a Trakt kritikaként teszi közzé.';
  }

  @override
  String get containsSpoilers => 'Spoilert tartalmaz';

  @override
  String get containsSpoilersHint => 'Mások csak koppintás után látják.';

  @override
  String get posting => 'Közzététel…';

  @override
  String get post => 'Közzététel';

  @override
  String get fromTrakt => 'a Traktról';

  @override
  String get writeComment => 'Hozzászólás írása';

  @override
  String get sortBy => 'Rendezés';

  @override
  String get popular => 'Népszerű';

  @override
  String get newest => 'Legújabb';

  @override
  String get noComments => 'Még nincs hozzászólás.';

  @override
  String get spoilerTap => 'Spoiler · koppints a megjelenítéshez';

  @override
  String get review => 'Kritika';

  @override
  String ratedOf(Object n) {
    return 'értékelés: $n/10';
  }

  @override
  String get like => 'Tetszik';

  @override
  String get unlike => 'Mégsem tetszik';

  @override
  String get reply => 'Válasz';

  @override
  String get repliesFailed => 'Nem sikerült betölteni a válaszokat.';

  @override
  String repliesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n válasz',
    );
    return '$_temp0';
  }

  @override
  String get traktUser => 'Trakt-felhasználó';

  @override
  String get feed => 'Hírfolyam';

  @override
  String get discover => 'Ajánlatok';

  @override
  String get activity => 'Aktivitás';

  @override
  String get search => 'Keresés';

  @override
  String get searchShowsMovies => 'Sorozatok és filmek keresése';

  @override
  String get showsAndMovies => 'Sorozatok és filmek';

  @override
  String get users => 'Felhasználók';

  @override
  String get groups => 'Csoportok';

  @override
  String get keepTyping => 'Írj tovább…';

  @override
  String get sorry => 'Sajnáljuk!';

  @override
  String noMatchesFor(Object query) {
    return 'Nincs találat erre: „$query”';
  }

  @override
  String get noMatches => 'Nincs találat';

  @override
  String get trendingFallback =>
      'Egy felkapott cím a NextCue-ban ezen a héten.';

  @override
  String get tasteProfile => 'Az ízlésed';

  @override
  String get tastePersonalise => 'Személyes ajánlatok';

  @override
  String get tasteIn30s => 'Mondd el 30 másodperc alatt, mit szeretsz';

  @override
  String favouritesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kedvenc',
    );
    return '$_temp0';
  }

  @override
  String get topShowsForYou => 'A legjobb sorozatok neked';

  @override
  String get moviesForYou => 'Filmek neked';

  @override
  String get mostAnticipated => 'A legjobban várt sorozatok';

  @override
  String get trendingMovies => 'Felkapott filmek';

  @override
  String get decideForMe => 'Nem tudsz dönteni? Döntünk helyetted';

  @override
  String decideCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Sorsolj a $n sorozatodból',
    );
    return '$_temp0';
  }

  @override
  String get decideNeedsTwo => 'Tegyél legalább 2 sorozatot a listádra';

  @override
  String watchedByCount(Object n) {
    return '$n ember látta';
  }

  @override
  String get browse => 'Böngészés';

  @override
  String get tvShows => 'Sorozatok';

  @override
  String get browseFailed => 'Nem sikerült betölteni a címeket.';

  @override
  String get browseEmpty => 'Most nincs itt semmi.';

  @override
  String get decide => 'Sorsolás';

  @override
  String get decideEmpty => 'Tegyél legalább 2 sorozatot\na listádra.';

  @override
  String get flipAgain => 'Új dobás';

  @override
  String get spinAgain => 'Új pörgetés';

  @override
  String get rollAgain => 'Új sorsolás';

  @override
  String get pickIs => 'A győztes pedig…';

  @override
  String get spinning => 'Pörög…';

  @override
  String get flickWheel => 'Lökd meg a kereket, vagy koppints a Pörgetésre';

  @override
  String get spin => 'Pörgetés';

  @override
  String showsInDrum(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sorozat a dobban',
    );
    return '$_temp0';
  }

  @override
  String get rolling => 'Sorsolás…';

  @override
  String get roll => 'Sorsolás';

  @override
  String get flipping => 'Dobás…';

  @override
  String get flip => 'Érmedobás';

  @override
  String get tonightWatching => 'Ma este ezt nézed';

  @override
  String get collection => 'Gyűjtemény';

  @override
  String get noTapes => 'Még nincs kazetta';

  @override
  String get noTapesHint =>
      'Kövess sorozatokat és filmeket, hogy megteljenek a polcaid.';

  @override
  String tapesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kazetta',
    );
    return '$_temp0';
  }

  @override
  String shelfRange(Object from, Object to, Object total) {
    return '$from–$to / $total';
  }

  @override
  String selectedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kiválasztva',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Kijelölés törlése';

  @override
  String get listView => 'Listanézet';

  @override
  String get tileView => 'Csempenézet';

  @override
  String get noShowsYet => 'Még nincs sorozat';

  @override
  String get noMoviesYet => 'Még nincs film';

  @override
  String get addShowsHint =>
      'Adj hozzá sorozatokat a Felfedezésben, és itt megjelennek.';

  @override
  String get addMoviesHint =>
      'Adj hozzá filmeket a Felfedezésben, és itt megjelennek.';

  @override
  String removeTitles(Object titles) {
    return 'Eltávolítás: $titles';
  }

  @override
  String get selectForRemoval => 'Kijelölés eltávolításhoz';

  @override
  String watchedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n megnézve',
    );
    return '$_temp0';
  }

  @override
  String get next => 'Tovább';

  @override
  String get showMyPicks => 'Mutasd az ajánlataimat';

  @override
  String get quizGenresTitle => 'Mit szeretsz nézni?';

  @override
  String get quizGenresHint =>
      'Válassz, amennyit csak akarsz. Ez alapján ajánl a NextCue.';

  @override
  String get quizPlenty => 'Ennyi bőven elég. Már ismerjük az ízlésed.';

  @override
  String get quizTap => 'Koppints egy címre, és ajánlunk pár hasonlót.';

  @override
  String quizProgress(Object percent) {
    return 'Ízlésprofil: $percent%. Folytasd, vagy fejezd be bármikor.';
  }

  @override
  String get quizTitlesTitle => 'Válassz pár kedvencet';

  @override
  String get quizTitlesHint =>
      'Koppints a sorozatokra és filmekre, amelyek tetszettek.';

  @override
  String get quizThreeBest => 'Három vagy több a legjobb.';

  @override
  String quizPicked(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kiválasztva.',
    );
    return '$_temp0';
  }

  @override
  String likeTitle(Object title) {
    return 'Hasonló, mint: $title';
  }

  @override
  String get tasteIntro =>
      'A NextCue abból tanul, amit szeretsz, értékelsz és nézel. Itt finomíthatod; a Felfedezés ajánlatai azonnal változnak.';

  @override
  String get tasteWeThink => 'Szerintünk ezt szereted';

  @override
  String get tasteGenres => 'A műfajaid';

  @override
  String get tasteLoved => 'Címek, amelyeket imádsz';

  @override
  String get tasteLovedEmpty =>
      'Adj hozzá kedvenc címeket, és keresünk hasonlókat.';

  @override
  String get tasteNotForYou => 'Nem neked való';

  @override
  String get tasteNotForYouEmpty =>
      'Az itteni és a hozzájuk hasonló címek ritkábban jelennek meg.';

  @override
  String get tasteAlso => 'Ebből is tanulunk';

  @override
  String tasteSourceRated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n cím, amelyet 8-ra vagy többre értékeltél',
    );
    return '$_temp0';
  }

  @override
  String get tasteSourceWatched => 'A legtöbbet nézett sorozataid';

  @override
  String get tasteSourceTrakt =>
      'A Trakt személyes javaslatai, ha össze van kapcsolva';

  @override
  String get tasteStart => 'A kezdéshez válassz lent pár műfajt vagy címet.';

  @override
  String tasteLess(Object genres) {
    return 'Kevésbé érdekel: $genres';
  }

  @override
  String removeTitle(Object title) {
    return '$title eltávolítása';
  }

  @override
  String get tasteAddLoved => 'Egy sorozat vagy film, amelyet imádsz';

  @override
  String get tasteAddNot => 'Egy sorozat vagy film, amely nem neked való';

  @override
  String get guest => 'Vendég';

  @override
  String get tvTime => 'Sorozatidő';

  @override
  String get episodesWatched => 'Megnézett részek';

  @override
  String get movieTime => 'Filmidő';

  @override
  String get moviesWatched => 'Megnézett filmek';

  @override
  String get favouritesShelf => 'Kedvencek polca';

  @override
  String get stats => 'Statisztika';

  @override
  String get trackShowsHint => 'Kövess sorozatokat, és itt látod őket';

  @override
  String get trackMoviesHint => 'Kövess filmeket, és itt látod őket';

  @override
  String get edit => 'Szerkesztés';

  @override
  String get inviteText => 'Kövess sorozatokat velem a NextCue-ban!';

  @override
  String get inviteCopied => 'Meghívó másolva';

  @override
  String get helpCenter => 'Súgó';

  @override
  String get helpText =>
      '• Koppints a pipára egy rész mellett, hogy látottként jelöld.\n• Tarts nyomva egy sorozatot vagy filmet a gyors műveletekhez.\n• Húzd le a listádat, hogy lásd az előzményeket, és visszavond a tévedéseket.\n• A Felfedezés + gombjával egy címet a megnézendők közé teszel.';

  @override
  String get helpCredit => 'Az adatokat a TheTVDB biztosítja.';

  @override
  String get gotIt => 'Értem';

  @override
  String get following => 'Követett';

  @override
  String get followers => 'Követő';

  @override
  String get months => 'Hónap';

  @override
  String get daysAmount => 'Nap';

  @override
  String get hours => 'Óra';

  @override
  String get searchFollowing => 'Keresés a követettek között';

  @override
  String get peopleYouFollow => 'Akiket követsz';

  @override
  String get followsYou => 'Követ téged';

  @override
  String get follow => 'Követés';

  @override
  String get notifications => 'Értesítések';

  @override
  String get editProfile => 'Profil szerkesztése';

  @override
  String get female => 'Nő';

  @override
  String get male => 'Férfi';

  @override
  String get nonBinary => 'Nembináris';

  @override
  String get otherGender => 'Egyéb';

  @override
  String get preferNotToSay => 'Inkább nem adom meg';

  @override
  String get birthYear => 'Születési év';

  @override
  String get gender => 'Nem';

  @override
  String get personalInfo => 'Személyes adatok';

  @override
  String get onlyYouSee => 'Ezeket csak te látod.';

  @override
  String get saving => 'Mentés…';

  @override
  String get removing => 'Eltávolítás…';

  @override
  String get coverUpdated => 'Borítókép lecserélve';

  @override
  String get demoReadOnly => 'A demóprofil nem szerkeszthető.';

  @override
  String get demoReadOnlyHint =>
      'Hozz létre ingyenes fiókot a saját képedhez és borítódhoz.';

  @override
  String get coverPhoto => 'Borítókép';

  @override
  String get coverSet => 'Kép az egyik címedből';

  @override
  String get coverHint => 'Válassz képet a sorozataidból és filmjeidből';

  @override
  String get searchCountries => 'Országok keresése';

  @override
  String get chooseTitle => 'Válassz címet';

  @override
  String get coverNeedsTitles =>
      'Előbb adj hozzá sorozatokat vagy filmeket: a borítók az ő képeikből vannak.';

  @override
  String get noTvdbArtwork => 'A TVDB-n még nincs kép ehhez a címhez.';

  @override
  String artworkN(Object n) {
    return '$n. kép';
  }

  @override
  String get profilePhoto => 'Profilkép';

  @override
  String get yourPhoto => 'A fotód';

  @override
  String get changePicture => 'Profilkép cseréje';

  @override
  String get photoHintWeb =>
      'Válassz fájlt, húzd ide, vagy illeszd be (Ctrl+V)';

  @override
  String get photoHintPhone => 'Válassz a fotóid közül';

  @override
  String get pictureUpdated => 'Profilkép lecserélve';

  @override
  String get photosFailed => 'Nem sikerült megnyitni a fotóidat.';

  @override
  String get checkingPicture => 'Ellenőrizzük a képedet…';

  @override
  String get pictureRules =>
      'Bármilyen kép jó: te, az állatod, egy szereplő, egy poszter. Tilos: meztelenség, szexuális vagy sokkoló tartalom, önsértés, gyűlölet és szélsőséges jelképek.';

  @override
  String get pictureChecked =>
      'Minden képet automatikusan ellenőriz a Cloudflare, mielőtt megjelenik. A Cloudflare nem őrzi meg.';

  @override
  String get pictureRefused => 'A képet nem fogadtuk el';

  @override
  String get pictureRefusedNotice =>
      'Az automatikus ellenőrzés nem tökéletes. Ha szerinted tévedett, egy ember is megnézheti.';

  @override
  String get askForReview => 'Kérek kézi ellenőrzést';

  @override
  String get sendingForReview => 'Küldés ellenőrzésre…';

  @override
  String get sentForReview => 'Elküldve ellenőrzésre';

  @override
  String get sentForReviewBody =>
      'Elküldve ellenőrzésre. Ha jóváhagyjuk, ez lesz a profilképed; az eredményt a Profilkép résznél látod.';

  @override
  String get reviewPending => 'Az utolsó képed kézi ellenőrzésre vár.';

  @override
  String get reviewRejected =>
      'A képedet egy ember megnézte, és nem hagyta jóvá.';

  @override
  String get dropPicture => 'Húzz ide egy képet\nvagy illeszd be: Ctrl+V';

  @override
  String get noFilePicker =>
      'Ez a böngésző nem tud fájlválasztót megnyitni. Húzz ide egy képet, vagy illeszd be: Ctrl+V.';

  @override
  String get chooseAnother => 'Másik választása';

  @override
  String get chooseFile => 'Fájl választása';

  @override
  String get refusedSexual => 'Ez a kép túl kihívónak vagy szexuálisnak tűnik.';

  @override
  String get refusedGore => 'Ez a kép sokkolónak vagy véresnek tűnik.';

  @override
  String get refusedHate => 'Ezen a képen szélsőséges jelkép látszik.';

  @override
  String get refusedOther => 'Ez a kép nem használható profilképként.';

  @override
  String get pictureUnreadable => 'Ez a fájl nem olvasható kép.';

  @override
  String get pictureTooLarge => 'Ez a kép túl nagy.';

  @override
  String get pictureTooMany => 'Túl sok új kép. Próbáld holnap.';

  @override
  String get pictureCheckDown =>
      'Most nem tudjuk ellenőrizni a képeket. Próbáld később.';

  @override
  String get pictureGone => 'Ez a kép már nem elérhető. Töltsd fel újra.';

  @override
  String get profileNeedsOnline => 'A profil szerkesztéséhez online fiók kell.';

  @override
  String get nextCueUnreachable =>
      'A NextCue nem elérhető. Ellenőrizd a kapcsolatot.';

  @override
  String get account => 'Fiók';

  @override
  String get app => 'Alkalmazás';

  @override
  String get identification => 'Azonosítás';

  @override
  String get userId => 'Felhasználói azonosító';

  @override
  String get changePassword => 'Jelszó módosítása';

  @override
  String get currentPassword => 'Jelenlegi jelszó';

  @override
  String get newPassword => 'Új jelszó';

  @override
  String get passwordChanged => 'Jelszó módosítva';

  @override
  String get connectedApps => 'Összekapcsolt alkalmazások';

  @override
  String get traktDemo =>
      'A Trakt a demófiókban nem elérhető. Az összekapcsoláshoz hozz létre saját fiókot.';

  @override
  String get importFromApps => 'Importálás más alkalmazásokból';

  @override
  String get importFromAppsHint =>
      'Hozd át az előzményeidet a TV Time, Letterboxd, IMDb és más alkalmazásokból a Trakton keresztül';

  @override
  String get traktOff => 'A Trakt ebben a verzióban nincs beállítva.';

  @override
  String get streamingServices => 'Streamingszolgáltatások';

  @override
  String get myServices => 'Szolgáltatásaim';

  @override
  String get pickServices => 'Válaszd ki, mid van';

  @override
  String get readPrivacy => 'Adatvédelem és jogi tudnivalók';

  @override
  String get privateProfile => 'Privát profil';

  @override
  String get privateProfileHint =>
      'Privát profilnál jóvá kell hagynod a követési kéréseket. Az aktivitásodat csak a követőid látják.';

  @override
  String get logOut => 'Kijelentkezés';

  @override
  String get deleteAccount => 'Fiók törlése';

  @override
  String get deleteAccountQ => 'Törlöd a fiókot?';

  @override
  String get deleteAccountBody =>
      'A fiókod, az előzményeid, a listáid és az értékeléseid minden eszközről végleg törlődnek. Ez nem vonható vissza.';

  @override
  String get passwordToConfirm => 'Jelszó a megerősítéshez';

  @override
  String get deleteFailed => 'Nem sikerült törölni a fiókot. Próbáld újra.';

  @override
  String get deleteForever => 'Végleges törlés';

  @override
  String get language => 'Nyelv';

  @override
  String get languageDevice => 'Az eszköz nyelve';

  @override
  String get languageHint =>
      'A címek angolul maradnak. A leírások a te nyelveden jelennek meg, ha a TheTVDB-n megvannak.';

  @override
  String get commentLanguages => 'Hozzászólások nyelve';

  @override
  String get commentLanguagesHint =>
      'Alapból angolul és az eszköz nyelvén látod a hozzászólásokat';

  @override
  String get theme => 'Téma';

  @override
  String get themeSystem => 'Az eszköz beállítása szerint';

  @override
  String get themeLight => 'Világos mód';

  @override
  String get themeDark => 'Sötét mód';

  @override
  String get accentColour => 'Kiemelőszín';

  @override
  String get purple => 'Lila';

  @override
  String get red => 'Piros';

  @override
  String get blue => 'Kék';

  @override
  String get green => 'Zöld';

  @override
  String get yellow => 'Sárga';

  @override
  String get orange => 'Narancs';

  @override
  String get pink => 'Rózsaszín';

  @override
  String get teal => 'Türkiz';

  @override
  String get recommendations => 'Ajánlások';

  @override
  String get manageDisliked => 'Nem kedvelt sorozatok és filmek kezelése';

  @override
  String get clearCache => 'Gyorsítótár ürítése';

  @override
  String get cacheCleared => 'Gyorsítótár kiürítve';

  @override
  String get tvDataCredit => 'Sorozatadatok: TheTVDB';

  @override
  String get episodesToDisplay => 'Megjelenített részek';

  @override
  String get showingAllNetworks => 'Minden csatorna látszik';

  @override
  String hidingNetworks(Object networks) {
    return 'Rejtve: $networks';
  }

  @override
  String get hideWatched => 'Megnézett részek elrejtése';

  @override
  String get hideWatchedHint =>
      'A látottként jelölt részek eltűnnek a Hamarosan fülről';

  @override
  String get notAvailableYet => 'Még nem elérhető, egy frissítéssel érkezik';

  @override
  String get showAll => 'Összes megjelenítése';

  @override
  String get noNetworks =>
      'Még nincs csatorna. Kövess pár sorozatot, és itt megjelennek a csatornáik.';

  @override
  String get networksHint =>
      'Kapcsolj ki egy csatornát, hogy a részei ne látszódjanak a Hamarosan fülön.';

  @override
  String get networkNothing => 'Semmi sem jön';

  @override
  String upcomingEpisodes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n közelgő rész',
    );
    return '$_temp0';
  }

  @override
  String get servicesFailed =>
      'Nem sikerült betölteni a szolgáltatásokat. Koppints az újrapróbáláshoz.';

  @override
  String servicesIntro(Object country) {
    return 'Válaszd ki, mire fizetsz elő vagy mit használsz. A Hol nézhető résznél ezek lesznek elöl. Ország: $country.';
  }

  @override
  String get notConnected => 'Nincs összekapcsolva';

  @override
  String get traktPerkSync =>
      'Kétirányú szinkron: előzmények, értékelések, lista';

  @override
  String get traktPerkDevices =>
      'Egyszer kapcsolod össze, minden eszközödön működik';

  @override
  String get traktPerkComments => 'Olvass és írj hozzászólásokat minden címhez';

  @override
  String get traktPerkTaste => 'Jobb ajánlatok az ízlésed alapján';

  @override
  String get connectTrakt => 'Összekapcsolás a Trakttal';

  @override
  String get traktConnected => 'A Trakt összekapcsolva.';

  @override
  String traktConnectedAs(Object name) {
    return 'Összekapcsolva: $name';
  }

  @override
  String get traktYourAccount => 'a Trakt-fiókod';

  @override
  String get syncingNow => 'Szinkronizálás…';

  @override
  String get notSyncedYet => 'Még nincs szinkronizálva';

  @override
  String syncedAgo(Object ago) {
    return 'Szinkronizálva: $ago';
  }

  @override
  String get syncNow => 'Szinkronizálás most';

  @override
  String changesWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n módosítás vár küldésre',
    );
    return '$_temp0';
  }

  @override
  String get autoSync => 'Automatikus szinkron';

  @override
  String get autoSyncOn =>
      'A módosítások másodpercek alatt átmennek, a Traktot pedig megnyitáskor és 15 percenként ellenőrizzük';

  @override
  String get autoSyncOff =>
      'Semmi sem szinkronizálódik, amíg nem koppintasz erre: Szinkronizálás most';

  @override
  String get whatToSync => 'Mit szinkronizáljunk';

  @override
  String get syncHistory => 'Részek és filmek, amelyeket láttál';

  @override
  String get ratings => 'Értékelések';

  @override
  String get syncRatings => 'A csillagaid (a Trakton 1–10)';

  @override
  String get watchlist => 'Megnézendők';

  @override
  String get syncWatchlist => 'Sorozatok és filmek későbbre';

  @override
  String get stoppedShows => 'Abbahagyott sorozatok';

  @override
  String get syncStopped => 'A Trakton „dropped” néven';

  @override
  String get syncFavourites => 'A kedvenceid a Trakton';

  @override
  String get disconnectTrakt => 'Trakt leválasztása';

  @override
  String get disconnectTraktQ => 'Leválasztod a Traktot?';

  @override
  String get disconnectTraktBody =>
      'A NextCue egyik eszközödön sem használja tovább a Trakt-fiókodat. Az előzményeid a Trakton megmaradnak.';

  @override
  String get disconnect => 'Leválasztás';

  @override
  String get traktDisconnected => 'A Trakt leválasztva.';

  @override
  String get traktLimitTitle => 'Elérted a Trakt alkalmazáskorlátját';

  @override
  String get traktLimitBody =>
      'A Trakt-fiókodhoz már annyi alkalmazás kapcsolódik, amennyit az ingyenes fiók enged, ezért a Trakt nem engedte a NextCue-t.';

  @override
  String get traktLimitYouCan => 'A NextCue összekapcsolásához ezt teheted:';

  @override
  String get traktLimitDisconnect =>
      'Válassz le a trakt.tv oldalon egy már nem használt alkalmazást, majd koppints újra erre: Összekapcsolás a Trakttal.';

  @override
  String get traktLimitVip =>
      'Vagy válaszd a Trakt VIP-et, amellyel több alkalmazást kapcsolhatsz össze.';

  @override
  String get manageApps => 'Összekapcsolt alkalmazások kezelése';

  @override
  String get learnVip => 'Bővebben a Trakt VIP-ről';

  @override
  String get traktSupport =>
      'Szeretnéd a NextCue-t e korlát nélkül? A támogatásod segít kifizetni a Trakt API-ját, amellyel a korlát mindenkinek megszűnik. Köszönjük a támogatást és a megértést!';

  @override
  String get traktCodeExpired => 'A kód lejárt. Próbáld újra.';

  @override
  String get traktDenied => 'A hozzáférést a Trakton elutasították.';

  @override
  String get traktConnectTitle => 'Trakt összekapcsolása';

  @override
  String traktOpenAndEnter(Object url) {
    return 'Nyisd meg: $url, és írd be ezt a kódot:';
  }

  @override
  String get traktWindowCloses => 'Ez az ablak a jóváhagyás után bezárul.';

  @override
  String get traktCopyAndOpen => 'Kód másolása és a Trakt megnyitása';

  @override
  String get traktFailed => 'Nem sikerült a Trakt-bejelentkezés.';

  @override
  String get traktCancelled => 'A Trakt-bejelentkezés megszakítva.';

  @override
  String get traktMismatch =>
      'A Trakt-bejelentkezés nem egyezik. Próbáld újra.';

  @override
  String get traktNotSetUp => 'A Trakt nincs beállítva.';

  @override
  String get traktConnectFirst => 'Előbb kapcsold össze a Traktot.';

  @override
  String get traktBusy => 'A Trakt túlterhelt. Próbáld kicsit később.';

  @override
  String get traktExpired =>
      'A Trakt-bejelentkezés lejárt. Kapcsold össze újra.';

  @override
  String traktHttp(Object code) {
    return 'A Trakt hibát jelzett ($code).';
  }

  @override
  String get traktUnreachable =>
      'A Trakt most nem elérhető. Próbáld kicsit később.';

  @override
  String get traktAccountLimit =>
      'A Trakt-fiókod itt elérte a korlátját. A Trakt VIP megemeli.';

  @override
  String get traktAppsLimit =>
      'A Trakt-fiókod elérte az összekapcsolt alkalmazások korlátját.';

  @override
  String get traktUnknownTitle => 'A Trakt még nem ismeri ezt a címet.';

  @override
  String get syncTooMany =>
      'Most túl sok a kérés. A szinkron hamarosan újraindul.';

  @override
  String get syncProblem =>
      'Hiba történt a szinkronban. Automatikusan újraindul.';

  @override
  String get importTitle => 'Hozd magaddal az előzményeidet';

  @override
  String get importIntro =>
      'Három lépés, nagyjából öt perc. Az importot a Trakt végzi, a NextCue onnan veszi át.';

  @override
  String get importStep1 => 'Exportáld az adataidat a régi alkalmazásból';

  @override
  String get importStep1Body =>
      'A legtöbb alkalmazásból letöltheted az előzményeidet fájlként. Válaszd ki lent a tiédet, és megmutatjuk, hol.';

  @override
  String get importStep2 => 'Importáld a fájlt a Trakton';

  @override
  String get importStep2Body =>
      'Jelentkezz be a trakt.tv oldalon, nyisd meg: Settings, majd Data, és az Import alatt válaszd a régi alkalmazásod. A Trakt párosítja a sorozatokat és filmeket.';

  @override
  String get importOpenTrakt => 'Trakt-import megnyitása';

  @override
  String get importStep3Sync => 'Szinkronizáld a NextCue-t';

  @override
  String get importStep3Connect => 'Kapcsold össze a Traktot a NextCue-ban';

  @override
  String get importStep3SyncBody =>
      'Gyere vissza, és koppints erre: Szinkronizálás most. A NextCue egyesíti a Trakt-előzményeidet, értékeléseidet és listádat azzal, amit itt már követsz. Semmi sem törlődik.';

  @override
  String get importStep3ConnectBody =>
      'Kapcsold össze a Traktot a Beállításokban. Első alkalommal a Trakt-előzményeid, értékeléseid és listád egyesülnek azzal, amit itt már követsz. Semmi sem törlődik.';

  @override
  String get importNote =>
      'A nagy importok eltarthatnak egy ideig. Ha valami hiányzik, szinkronizálj később újra.';

  @override
  String get importSyncing => 'Szinkronizálás a Trakttal…';

  @override
  String get importGoConnect => 'Ugrás a Trakt összekapcsolásához';

  @override
  String get importExportData => 'Adataim exportálása';

  @override
  String get importSaved => 'history.csv elmentve';

  @override
  String get importApps => 'Alkalmazások';

  @override
  String get importData => 'Adatok';

  @override
  String get importWord => 'Importálás';

  @override
  String get connected => 'Összekapcsolva';

  @override
  String get importTvTime =>
      'Kérd el a TV Time-tól az adataid másolatát (a beállításokban vagy a súgóoldalukon, „download my data”). E-mailben küldenek egy fájlt.';

  @override
  String get importLetterboxd =>
      'Settings, majd Import & Export, majd Export your data.';

  @override
  String get importImdb => 'Ratings vagy Watchlist, majd a menü, majd Export.';

  @override
  String get importNetflix =>
      'Account, Profile, Viewing activity, majd Download all (az oldal alján).';

  @override
  String get statEpisodeTime => 'Részekkel töltött idő';

  @override
  String get statEpisodes => 'Összes megnézett rész';

  @override
  String statAcross(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sorozatból',
    );
    return '$_temp0';
  }

  @override
  String get statMostWatched => 'Legtöbbet nézett sorozatok';

  @override
  String get statShowsByStatus => 'Sorozatok állapot szerint';

  @override
  String get statAddedShows => 'Hozzáadott sorozatok';

  @override
  String get statInLibrary => 'A könyvtáradban';

  @override
  String get statMovieTime => 'Filmekkel töltött idő';

  @override
  String statOfLibrary(Object n) {
    return '$n filmből a könyvtáradban';
  }

  @override
  String get statMoviesByStatus => 'Filmek állapot szerint';

  @override
  String get statNothing => 'Még nem követsz semmit.';

  @override
  String get advertisement => 'Hirdetés';

  @override
  String get sponsored => 'Szponzorált';
}
