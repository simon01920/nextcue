// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get cancel => 'Zrušit';

  @override
  String get close => 'Zavřít';

  @override
  String get save => 'Uložit';

  @override
  String get remove => 'Odebrat';

  @override
  String get undo => 'Vrátit';

  @override
  String get skip => 'Přeskočit';

  @override
  String get back => 'Zpět';

  @override
  String get add => 'Přidat';

  @override
  String get share => 'Sdílet';

  @override
  String get reload => 'Načíst znovu';

  @override
  String get loading => 'Načítá se…';

  @override
  String get notSet => 'Nenastaveno';

  @override
  String get loadingFailed => 'Načtení se nezdařilo.';

  @override
  String get errorTryAgain => 'Něco se pokazilo. Zkus to znovu.';

  @override
  String errorWithCode(Object code) {
    return 'Nepovedlo se to ($code). Zkus to znovu.';
  }

  @override
  String get unknown => 'Neznámé';

  @override
  String get show => 'Seriál';

  @override
  String get shows => 'Seriály';

  @override
  String get movie => 'Film';

  @override
  String get movies => 'Filmy';

  @override
  String get series => 'Seriál';

  @override
  String get explore => 'Objevovat';

  @override
  String get profile => 'Profil';

  @override
  String get settings => 'Nastavení';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Heslo';

  @override
  String get username => 'Uživatelské jméno';

  @override
  String get country => 'Země';

  @override
  String get comments => 'Komentáře';

  @override
  String get privacy => 'Soukromí';

  @override
  String get today => 'Dnes';

  @override
  String get yesterday => 'Včera';

  @override
  String get earlier => 'Dříve';

  @override
  String get justNow => 'právě teď';

  @override
  String minutesAgo(Object n) {
    return 'před $n min';
  }

  @override
  String hoursAgo(Object n) {
    return 'před $n h';
  }

  @override
  String daysAgo(Object n) {
    return 'před $n d';
  }

  @override
  String monthsAgo(Object n) {
    return 'před $n měs.';
  }

  @override
  String get nowShort => 'teď';

  @override
  String minutesShort(Object n) {
    return '$n min';
  }

  @override
  String hoursShort(Object n) {
    return '$n h';
  }

  @override
  String daysShort(Object n) {
    return '$n d';
  }

  @override
  String showsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n seriálů',
      few: '$n seriály',
      one: '$n seriál',
    );
    return '$_temp0';
  }

  @override
  String moviesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n filmů',
      few: '$n filmy',
      one: '$n film',
    );
    return '$_temp0';
  }

  @override
  String episodeN(Object n) {
    return '$n. díl';
  }

  @override
  String seasonN(Object n) {
    return '$n. řada';
  }

  @override
  String seasonsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n řad',
      few: '$n řady',
      one: '$n řada',
    );
    return '$_temp0';
  }

  @override
  String get watching => 'Sleduji';

  @override
  String get planToWatch => 'Chci vidět';

  @override
  String get completed => 'Dokoukáno';

  @override
  String get stopped => 'Přestal(a) jsem';

  @override
  String get notStarted => 'Nezačato';

  @override
  String get watchLater => 'Podívat se později';

  @override
  String get notAdded => 'Nepřidáno';

  @override
  String get newEpisode => 'Nový díl';

  @override
  String get statusEnded => 'Ukončeno';

  @override
  String get statusContinuing => 'Pokračuje';

  @override
  String get statusUpcoming => 'Připravuje se';

  @override
  String get statusReleased => 'Vydáno';

  @override
  String get statusAnnounced => 'Ohlášeno';

  @override
  String get statusInProduction => 'Ve výrobě';

  @override
  String get statusCancelled => 'Zrušeno';

  @override
  String get genreAction => 'Akční';

  @override
  String get genreAdventure => 'Dobrodružný';

  @override
  String get genreAnimation => 'Animovaný';

  @override
  String get genreAnime => 'Anime';

  @override
  String get genreChildren => 'Dětský';

  @override
  String get genreComedy => 'Komedie';

  @override
  String get genreCrime => 'Krimi';

  @override
  String get genreDocumentary => 'Dokument';

  @override
  String get genreDrama => 'Drama';

  @override
  String get genreFamily => 'Rodinný';

  @override
  String get genreFantasy => 'Fantasy';

  @override
  String get genreFood => 'Jídlo';

  @override
  String get genreGameShow => 'Soutěž';

  @override
  String get genreHistory => 'Historický';

  @override
  String get genreHorror => 'Horor';

  @override
  String get genreMartialArts => 'Bojová umění';

  @override
  String get genreMiniSeries => 'Minisérie';

  @override
  String get genreMusic => 'Hudební';

  @override
  String get genreMusical => 'Muzikál';

  @override
  String get genreMystery => 'Záhada';

  @override
  String get genreNews => 'Zpravodajství';

  @override
  String get genrePsychological => 'Psychologický';

  @override
  String get genreReality => 'Reality show';

  @override
  String get genreRomance => 'Romantika';

  @override
  String get genreSciFi => 'Sci-fi';

  @override
  String get genreSliceOfLife => 'Ze života';

  @override
  String get genreSoap => 'Telenovela';

  @override
  String get genreSport => 'Sport';

  @override
  String get genreSupernatural => 'Nadpřirozeno';

  @override
  String get genreSuspense => 'Napětí';

  @override
  String get genreTalkShow => 'Talkshow';

  @override
  String get genreThriller => 'Thriller';

  @override
  String get genreTravel => 'Cestování';

  @override
  String get genreWar => 'Válečný';

  @override
  String get genreWestern => 'Western';

  @override
  String get introTitle1a => 'Sleduj chytřeji.';

  @override
  String get introTitle1b => 'Víš, co je dál.';

  @override
  String get introBody1 =>
      'NextCue je domov pro tvoje seriály a filmy. Vždy přesně víš, který díl je na řadě.';

  @override
  String get introTitle2a => 'Přejeď. Viděno.';

  @override
  String get introTitle2b => 'Hotovo.';

  @override
  String get introBody2 =>
      'Jedním přejetím označíš díl jako viděný, přejetím zpět to vrátíš. Udržet si přehled nebylo nikdy rychlejší.';

  @override
  String get introTitle3a => 'Nemůžeš si vybrat?';

  @override
  String get introTitle3b => 'Roztoč to.';

  @override
  String get introBody3 =>
      'Nech kolo nebo minci vybrat dnešní seriál z tvého seznamu, ať se večer díváš, a ne hledáš.';

  @override
  String get introTitle4a => 'Tvoje police.';

  @override
  String get introTitle4b => 'Tvoje statistiky.';

  @override
  String get introBody4 =>
      'Dokoukané tituly se seřadí na sběratelské polici a každý díl, který uvidíš, dotváří tvoje osobní statistiky a grafy.';

  @override
  String get introContinue => 'Pokračovat';

  @override
  String get introJoin => 'Přidat se';

  @override
  String introLegal(Object terms, Object privacy) {
    return 'Pokračováním souhlasíš s dokumenty: $terms a $privacy.';
  }

  @override
  String get introTerms => 'Podmínky používání';

  @override
  String get introPrivacy => 'Zásady ochrany soukromí';

  @override
  String get tagline => 'Sleduj každý seriál. Nic ti neuteče.';

  @override
  String get displayName => 'Zobrazované jméno';

  @override
  String get logIn => 'Přihlásit se';

  @override
  String get register => 'Registrovat se';

  @override
  String get createAccount => 'Vytvořit účet';

  @override
  String get continueWithApple => 'Pokračovat přes Apple';

  @override
  String get continueWithGoogle => 'Pokračovat přes Google';

  @override
  String get forgotPassword => 'Zapomenuté heslo?';

  @override
  String get enterEmailFirst => 'Zadej výše svůj e-mail a klepni znovu.';

  @override
  String resetLinkSent(Object email) {
    return 'Pokud pro $email existuje účet, odkaz na obnovení hesla je na cestě.';
  }

  @override
  String get haveAccount => 'Už máš účet?';

  @override
  String get noAccount => 'Nemáš účet?';

  @override
  String get tryDemo => 'Vyzkoušet demo';

  @override
  String get tryDemoHint => 'Připravený účet se seriály na prozkoumání';

  @override
  String get hidePassword => 'Skrýt heslo';

  @override
  String get showPassword => 'Zobrazit heslo';

  @override
  String get ruleLength => 'Aspoň 8 znaků';

  @override
  String get ruleUpper => 'Velké písmeno';

  @override
  String get ruleLower => 'Malé písmeno';

  @override
  String get ruleNumber => 'Číslice';

  @override
  String get ruleNoName => 'Žádná část tvého jména ani e-mailu';

  @override
  String passwordNeeds(Object rules) {
    return 'Heslo musí splňovat: $rules.';
  }

  @override
  String get authNeedsOnline => 'Na tohle potřebuješ online účet.';

  @override
  String get authCancelled => 'Přihlášení bylo zrušeno.';

  @override
  String get authInvalidEmail => 'Zadej platnou e-mailovou adresu.';

  @override
  String get authShortPassword => 'Heslo musí mít aspoň 6 znaků.';

  @override
  String get authEmailTaken => 'Účet s tímto e-mailem už existuje.';

  @override
  String get authNoAccount =>
      'Pro tento e-mail jsme nenašli účet, nejdřív se zaregistruj.';

  @override
  String get authWrongPassword => 'Nesprávné heslo.';

  @override
  String get authNotSignedIn => 'Nejsi přihlášen(a).';

  @override
  String get authGoogleFailed =>
      'Přihlášení přes Google se nezdařilo. Zkus to znovu.';

  @override
  String get authNotAllowedHere => 'Z této adresy se nedá přihlásit.';

  @override
  String get authWeakPassword => 'Tohle heslo je příliš slabé.';

  @override
  String get authLinkUsed =>
      'Platnost odkazu vypršela nebo už byl použit. Vyžádej si nový e-mail.';

  @override
  String get authLoginAgain =>
      'Z bezpečnostních důvodů se odhlas, znovu přihlas a pak to zkus znovu.';

  @override
  String get authEmailSentRecently =>
      'E-mail jsme ti poslali nedávno. Podívej se do schránky, nebo minutu počkej.';

  @override
  String get authWrongLogin => 'Nesprávný e-mail nebo heslo.';

  @override
  String get authDisabled => 'Tento účet byl zablokován.';

  @override
  String get authTooManyTries =>
      'Příliš mnoho pokusů. Chvíli počkej a zkus to znovu.';

  @override
  String get authNoConnection =>
      'Žádné připojení. Zkontroluj síť a zkus to znovu.';

  @override
  String get authMethodOff =>
      'Tento způsob přihlášení zatím není v aplikaci zapnutý.';

  @override
  String get authUsePassword => 'Tento e-mail už má účet. Přihlas se heslem.';

  @override
  String get authAllowPopups =>
      'Povol pro tuto stránku vyskakovací okna a zkus to znovu.';

  @override
  String get authEmailConfirmed =>
      'E-mail je potvrzený. Přihlas se a můžeš pokračovat.';

  @override
  String get authNameLength => 'Jméno může mít 1 až 40 znaků.';

  @override
  String get authSessionExpired =>
      'Tvoje přihlášení vypršelo. Přihlas se znovu.';

  @override
  String get emailNotSent => 'E-mail se nepodařilo odeslat. Zkus to znovu.';

  @override
  String get codeNotSent => 'Kód se nepodařilo odeslat.';

  @override
  String get codeNotChecked => 'Kód se nepodařilo ověřit. Zkus to znovu.';

  @override
  String codeWait(Object seconds) {
    return 'Než si vyžádáš další kód, počkej $seconds s.';
  }

  @override
  String get codeTooManyToday =>
      'Na dnešek už bylo vyžádáno příliš mnoho kódů. Zkus to zítra.';

  @override
  String get codeAskFirst => 'Nejdřív si vyžádej nový kód.';

  @override
  String get codeExpiredAsk => 'Platnost kódu vypršela. Vyžádej si nový.';

  @override
  String get codeTooManyTries =>
      'Příliš mnoho špatných pokusů. Vyžádej si nový kód.';

  @override
  String codeWrong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Kód není správný. Zbývá $n pokusů.',
      few: 'Kód není správný. Zbývají $n pokusy.',
      one: 'Kód není správný. Zbývá $n pokus.',
    );
    return '$_temp0';
  }

  @override
  String get verifyTitle => 'Potvrď svůj e-mail';

  @override
  String get verifySixDigits => 'Zadej všech 6 číslic kódu.';

  @override
  String get verifyYourAddress => 'tvou adresu';

  @override
  String verifyCodeResent(Object email) {
    return 'Nový kód jsme poslali na $email.';
  }

  @override
  String verifyLinkResent(Object email, Object button) {
    return 'Potvrzovací odkaz jsme poslali na $email. Otevři ho a pak klepni na „$button“.';
  }

  @override
  String verifyLinkIntro(Object email) {
    return 'Potvrzovací odkaz jsme poslali na $email. Otevři ho na tomto zařízení a pak se vrať sem. Pokud ho nevidíš, podívej se do spamu.';
  }

  @override
  String verifyCodeIntro(Object email) {
    return 'Šestimístný kód jsme poslali na $email. Zadej ho níže. Pokud ho nevidíš, podívej se do spamu.';
  }

  @override
  String get verifyOpenedLink => 'Odkaz mám otevřený';

  @override
  String get verifyNotYet =>
      'Zatím nepotvrzeno. Nejdřív otevři odkaz v e-mailu.';

  @override
  String get confirm => 'Potvrdit';

  @override
  String verifySendAgainIn(Object seconds) {
    return 'Znovu odeslat za $seconds s';
  }

  @override
  String get verifySendAgain => 'Odeslat e-mail znovu';

  @override
  String get verifyOtherAccount => 'Použít jiný účet';

  @override
  String get watchList => 'Seznam';

  @override
  String get upcoming => 'Chystá se';

  @override
  String get watchlistEmpty => 'Tvůj seznam je prázdný!';

  @override
  String get watchlistEmptyHint => 'Přidej seriály, které chceš vidět.';

  @override
  String get browseAllShows => 'Procházet všechny seriály';

  @override
  String get browseAllMovies => 'Procházet všechny filmy';

  @override
  String get continueWatching => 'Pokračovat ve sledování';

  @override
  String get staleShows => 'Dlouho nesledované';

  @override
  String get allFiltered => 'Filtr skryl všechno';

  @override
  String get allFilteredHint => 'Změň filtr stanic v Nastavení > Chystá se.';

  @override
  String get filterNetworks => 'Filtrovat stanice';

  @override
  String get nothingUpcoming => 'Zatím nic nového!';

  @override
  String get nothingUpcomingHint =>
      'Tady se objeví díly seriálů, které sleduješ.';

  @override
  String get thisWeek => 'Tento týden';

  @override
  String get later => 'Později';

  @override
  String get scrollUpForHistory => 'Posuň nahoru a uvidíš naposledy zhlédnuté';

  @override
  String get nothingAiring => 'V tento den se nic nevysílá.';

  @override
  String caughtUpCount(Object n) {
    return 'Všechno zhlédnuto ($n)';
  }

  @override
  String get allCaughtUp => 'Všechno zhlédnuto';

  @override
  String unwatchedSnack(Object title, Object episode) {
    return '$title $episode: označeno jako neviděné';
  }

  @override
  String watchedSnack(Object title, Object episode) {
    return '$title $episode: označeno jako viděné';
  }

  @override
  String get latest => 'Nejnovější';

  @override
  String get days => 'Dní';

  @override
  String get unwatch => 'Neviděno';

  @override
  String get upcomingMoviesEmpty => 'Seznam chystaných filmů je prázdný!';

  @override
  String get upcomingMoviesHint => 'Přidej filmy, které chceš vidět.';

  @override
  String get watchNext => 'Na řadě';

  @override
  String get watchHistory => 'Historie sledování';

  @override
  String get historyEmpty =>
      'Zatím nic zhlédnutého.\nTady se objeví odškrtnuté díly, aby šly omyly vrátit.';

  @override
  String historyLast(Object n) {
    return 'Poslední díly: $n';
  }

  @override
  String get historyAll => 'To je všechno, co máš zhlédnuté';

  @override
  String historySeeAll(Object n) {
    return 'Celá historie ($n)';
  }

  @override
  String watchedAgo(Object ago) {
    return 'Zhlédnuto $ago';
  }

  @override
  String get markNotWatched => 'Označit jako neviděné';

  @override
  String get markedNotWatched => 'Označeno jako neviděné';

  @override
  String markEpisodeWatched(Object episode) {
    return 'Označit $episode jako viděný';
  }

  @override
  String get unwatchLast => 'Vrátit poslední díl';

  @override
  String markAllWatched(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Označit všech $n dílů jako viděné',
      few: 'Označit všechny $n díly jako viděné',
      one: 'Označit $n díl jako viděný',
    );
    return '$_temp0';
  }

  @override
  String get clearHistoryOfTitle => 'Vymazat historii tohoto titulu';

  @override
  String get addFavourite => 'Přidat k oblíbeným';

  @override
  String get removeFavourite => 'Odebrat z oblíbených';

  @override
  String shelfFull(Object n) {
    return 'Police oblíbených je plná ($n). Nejdřív z ní něco sundej.';
  }

  @override
  String get openDetails => 'Otevřít detail';

  @override
  String get removeFromLists => 'Odebrat z mých seznamů';

  @override
  String episodesOf(Object watched, Object total) {
    return '$watched z $total dílů';
  }

  @override
  String episodesWatchedOf(Object watched, Object total) {
    return 'Zhlédnuté díly: $watched z $total';
  }

  @override
  String get status => 'Stav';

  @override
  String removedFromLists(Object title) {
    return '$title: odebráno z tvých seznamů';
  }

  @override
  String addedToPlan(Object title) {
    return '$title: přidáno do Chci vidět';
  }

  @override
  String get removeShowQ => 'Odebrat tento seriál?';

  @override
  String get removeMovieQ => 'Odebrat tento film?';

  @override
  String removeManyQ(Object titles) {
    return 'Odebrat $titles?';
  }

  @override
  String removeSure(Object titles) {
    return 'Opravdu chceš odebrat $titles ze své knihovny?';
  }

  @override
  String removeKeepQ(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Zhlédnutých je $n dílů.',
      few: 'Zhlédnuté jsou $n díly.',
      one: 'Zhlédnutý je $n díl.',
    );
    return '$_temp0 Nechat je v historii a statistikách, nebo je také smazat?';
  }

  @override
  String get keepHistory => 'Nechat historii';

  @override
  String get deleteEpisodes => 'Smazat díly';

  @override
  String removedTitles(Object titles) {
    return 'Odebráno: $titles';
  }

  @override
  String removedTitlesHistory(Object titles) {
    return 'Odebráno i se zhlédnutými díly: $titles';
  }

  @override
  String get upNext => 'Na řadě';

  @override
  String episodeMarkedWatched(Object episode) {
    return '$episode: označeno jako viděné';
  }

  @override
  String get markWatched => 'Označit jako viděné';

  @override
  String get markedWatched => 'Označeno jako viděné';

  @override
  String get watchedRewind => 'Zhlédnuto. Nezapomeň převinout na začátek.';

  @override
  String get tape => 'Kazeta';

  @override
  String get tapeHint => 'Dvakrát klepni a prohlédni si ji';

  @override
  String get tapeTurnHint => 'Kazeta. Potáhni do strany a otočí se.';

  @override
  String get tapeTurned => 'Otočeno';

  @override
  String get tapeFront => 'Přední strana';

  @override
  String get tapeSpine => 'Hřbet';

  @override
  String get tapeOpenSide => 'Otevřená strana, štítek kazety';

  @override
  String get tapeBack => 'Zadní strana';

  @override
  String tapeDegrees(Object n) {
    return '$n stupňů';
  }

  @override
  String tapeNext(Object episode) {
    return 'dále $episode';
  }

  @override
  String get favourites => 'Oblíbené';

  @override
  String get favouritesEmpty =>
      'Klepni na srdce u seriálu nebo filmu a jeho kazeta přibude na polici.';

  @override
  String get about => 'Informace';

  @override
  String get episodes => 'Díly';

  @override
  String get more => 'Více';

  @override
  String get startWatching => 'Začít sledovat';

  @override
  String get customize => 'Přizpůsobit';

  @override
  String get takeOffShelf => 'Sundat z police';

  @override
  String get addToShelf => 'Přidat na polici oblíbených';

  @override
  String get stopWatching => 'Přestat sledovat';

  @override
  String get removeShow => 'Odebrat seriál';

  @override
  String get removeMovie => 'Odebrat film';

  @override
  String shareTitle(Object title) {
    return '$title – sleduji v NextCue';
  }

  @override
  String get copied => 'Zkopírováno do schránky';

  @override
  String get changePoster => 'Změnit plakát';

  @override
  String get changeBanner => 'Změnit pozadí';

  @override
  String get cast => 'Obsazení';

  @override
  String get peopleAlsoWatched => 'Lidé viděli také';

  @override
  String get whereToWatch => 'Kde se dívat';

  @override
  String get lookingUp => 'Hledáme…';

  @override
  String get offersFailed => 'Teď to nejde ověřit. Zkus to později.';

  @override
  String notOnJustWatch(Object country) {
    return 'Na JustWatch to pro zemi $country není';
  }

  @override
  String get dataFromJustWatch => 'Data z JustWatch';

  @override
  String get offerStream => 'Stream';

  @override
  String get offerFree => 'Zdarma';

  @override
  String get offerRent => 'Půjčit';

  @override
  String get offerBuy => 'Koupit';

  @override
  String get offerYours => 'Tvoje';

  @override
  String get offerYourService => 'tvoje služba';

  @override
  String get askInterestShow => 'Co tě na tomto seriálu nejvíc zajímá?';

  @override
  String get askInterestMovie => 'Co tě na tomto filmu nejvíc zajímá?';

  @override
  String get pickAny => 'Vyber cokoliv';

  @override
  String get interestCast => 'Obsazení';

  @override
  String get interestPremise => 'Námět';

  @override
  String get interestCreators => 'Tvůrci';

  @override
  String get interestNetwork => 'Stanice/platforma';

  @override
  String get interestStudio => 'Studio';

  @override
  String get interestFranchise => 'Série nebo univerzum';

  @override
  String get interestReviews => 'Recenze';

  @override
  String get interestFriend => 'Doporučení od kamarádů';

  @override
  String get askRecommend => 'Doporučil(a) bys to?';

  @override
  String get yes => 'Ano';

  @override
  String get maybe => 'Možná';

  @override
  String get no => 'Ne';

  @override
  String get showInfo => 'O seriálu';

  @override
  String get movieInfo => 'O filmu';

  @override
  String addedByShow(Object n) {
    return 'Tento seriál si přidalo $n lidí';
  }

  @override
  String addedByMovie(Object n) {
    return 'Tento film si přidalo $n lidí';
  }

  @override
  String traktRating(Object rating, Object votes) {
    return 'Hodnocení na Traktu $rating z 10, hlasů: $votes';
  }

  @override
  String get continueTracking => 'Pokračovat ve sledování';

  @override
  String get allEpisodes => 'Všechny díly';

  @override
  String markedUnwatchedX(Object what) {
    return '$what: označeno jako neviděné';
  }

  @override
  String markedWatchedX(Object what) {
    return '$what: označeno jako viděné';
  }

  @override
  String get whereWatched => 'Kde ses díval(a)?';

  @override
  String get whereTheater => 'V kině';

  @override
  String get whereOther => 'Jinde';

  @override
  String get whereUnofficial => 'Neoficiálně';

  @override
  String get rateShow => 'Ohodnoť tento seriál';

  @override
  String get rateMovie => 'Ohodnoť tento film';

  @override
  String get showRating => 'Hodnocení seriálu';

  @override
  String get movieRating => 'Hodnocení filmu';

  @override
  String get noArtwork => 'Jiné obrázky nejsou k dispozici.';

  @override
  String get posterUpdated => 'Plakát je změněný';

  @override
  String get bannerUpdated => 'Pozadí je změněné';

  @override
  String get selected => 'Vybráno';

  @override
  String get spoilersAhead => 'Pozor, spoilery';

  @override
  String get spoilersBody =>
      'Tento díl ještě nemáš označený jako viděný a v diskusi se rozebírá všechno, co se v něm stane.\n\nNejdřív ho označ jako viděný, nebo nakoukni na vlastní riziko.';

  @override
  String get notYet => 'Ještě ne';

  @override
  String get peekAnyway => 'Přesto nakouknout';

  @override
  String get markAsWatched => 'Označit jako viděný';

  @override
  String get watched => 'Viděno';

  @override
  String get notWatched => 'Neviděno';

  @override
  String get markToRate =>
      'Označ díl jako viděný a pak ho ohodnoť, zareaguj a vyber si oblíbenou postavu.';

  @override
  String get watchedOn => 'Zhlédnuto na';

  @override
  String get devicePhone => 'Telefon';

  @override
  String get deviceTablet => 'Tablet';

  @override
  String get deviceLaptop => 'Notebook';

  @override
  String get rateBad => 'Slabé';

  @override
  String get rateOk => 'OK';

  @override
  String get rateGood => 'Dobré';

  @override
  String get rateGreat => 'Skvělé';

  @override
  String get rateWow => 'Wow';

  @override
  String get rateEpisode => 'Ohodnoť tento díl';

  @override
  String get episodeRating => 'Hodnocení dílu';

  @override
  String get rating => 'Hodnocení';

  @override
  String get notRated => 'bez hodnocení';

  @override
  String starsOf(Object n) {
    return '$n z 5 hvězdiček';
  }

  @override
  String get howFeel => 'Jak se ti líbil?';

  @override
  String get feelShocked => 'Šok';

  @override
  String get feelFrustrated => 'Frustrace';

  @override
  String get feelSad => 'Smutek';

  @override
  String get feelReflective => 'Zamyšlení';

  @override
  String get feelTouched => 'Dojetí';

  @override
  String get feelAmused => 'Pobavení';

  @override
  String get feelScared => 'Strach';

  @override
  String get feelBored => 'Nuda';

  @override
  String get feelUnderstood => 'Pochopení';

  @override
  String get feelThrilled => 'Nadšení';

  @override
  String get feelConfused => 'Zmatek';

  @override
  String get feelTense => 'Napětí';

  @override
  String get favoriteQ => 'Kdo byl tvůj favorit?';

  @override
  String get episodeInfo => 'O dílu';

  @override
  String get noSynopsis => 'Zatím bez popisu.';

  @override
  String get pullForDiscussion => 'Potáhni nahoru a otevřeš diskusi';

  @override
  String get discussionLocked => 'Diskuse je zamčená';

  @override
  String get discussionLockedHint => 'Nejdřív díl dokoukej, jsou tu spoilery.';

  @override
  String get unlockDiscussion => 'Odemknout diskusi';

  @override
  String get discussion => 'Diskuse';

  @override
  String get write => 'Napsat';

  @override
  String get commentsFailed =>
      'Komentáře se nepodařilo načíst. Zkus to později.';

  @override
  String get noEpisodeComments => 'U tohoto dílu zatím nejsou komentáře.';

  @override
  String get commentMinWords => 'Napiš aspoň 5 slov.';

  @override
  String get commentDemo =>
      'Na komentování potřebuješ vlastní účet. Demo účet je jen na rozkoukání.';

  @override
  String get commentConnectTitle => 'Připoj Trakt a zapoj se';

  @override
  String get commentConnectBody =>
      'Komentáře, odpovědi a „líbí se mi“ se zveřejňují přes tvůj účet Trakt. Připoj ho jednou v Nastavení.';

  @override
  String get notNow => 'Teď ne';

  @override
  String get openSettings => 'Otevřít Nastavení';

  @override
  String get postFailed => 'Nepodařilo se odeslat. Zkus to znovu.';

  @override
  String get addComment => 'Přidat komentář';

  @override
  String replyTo(Object user) {
    return 'Odpovědět: $user';
  }

  @override
  String get commentRules => 'Zveřejní se na Traktu, anglicky. Aspoň 5 slov.';

  @override
  String get commentHint => 'Co na to říkáš?';

  @override
  String commentReview(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n slov',
      few: '$n slova',
      one: '$n slovo',
    );
    return '$_temp0: Trakt to zveřejní jako recenzi.';
  }

  @override
  String get containsSpoilers => 'Obsahuje spoilery';

  @override
  String get containsSpoilersHint => 'Ostatní ho uvidí až po klepnutí.';

  @override
  String get posting => 'Odesílá se…';

  @override
  String get post => 'Odeslat';

  @override
  String get fromTrakt => 'z Traktu';

  @override
  String get writeComment => 'Napsat komentář';

  @override
  String get sortBy => 'Seřadit podle';

  @override
  String get popular => 'Oblíbené';

  @override
  String get newest => 'Nejnovější';

  @override
  String get noComments => 'Zatím žádné komentáře.';

  @override
  String get spoilerTap => 'Spoiler · klepni a zobrazí se';

  @override
  String get review => 'Recenze';

  @override
  String ratedOf(Object n) {
    return 'hodnocení $n/10';
  }

  @override
  String get like => 'Líbí se mi';

  @override
  String get unlike => 'Už se mi nelíbí';

  @override
  String get reply => 'Odpovědět';

  @override
  String get repliesFailed => 'Odpovědi se nepodařilo načíst.';

  @override
  String repliesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n odpovědí',
      few: '$n odpovědi',
      one: '$n odpověď',
    );
    return '$_temp0';
  }

  @override
  String get traktUser => 'Uživatel Traktu';

  @override
  String get feed => 'Novinky';

  @override
  String get discover => 'Objevit';

  @override
  String get activity => 'Aktivita';

  @override
  String get search => 'Hledat';

  @override
  String get searchShowsMovies => 'Hledat seriály a filmy';

  @override
  String get showsAndMovies => 'Seriály a filmy';

  @override
  String get users => 'Uživatelé';

  @override
  String get groups => 'Skupiny';

  @override
  String get keepTyping => 'Piš dál…';

  @override
  String get sorry => 'Je nám líto!';

  @override
  String noMatchesFor(Object query) {
    return 'Pro „$query“ jsme nic nenašli';
  }

  @override
  String get noMatches => 'Nic se nenašlo';

  @override
  String get trendingFallback => 'Titul, který tento týden na NextCue letí.';

  @override
  String get tasteProfile => 'Tvůj vkus';

  @override
  String get tastePersonalise => 'Přizpůsob si doporučení';

  @override
  String get tasteIn30s => 'Za 30 sekund nám řekni, co máš rád(a)';

  @override
  String favouritesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n oblíbených',
      few: '$n oblíbené',
      one: '$n oblíbený',
    );
    return '$_temp0';
  }

  @override
  String get topShowsForYou => 'Top seriály pro tebe';

  @override
  String get moviesForYou => 'Filmy pro tebe';

  @override
  String get mostAnticipated => 'Nejočekávanější seriály';

  @override
  String get trendingMovies => 'Populární filmy';

  @override
  String get decideForMe => 'Nemůžeš si vybrat? Vybereme za tebe';

  @override
  String decideCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Vylosuj jeden ze svých $n seriálů',
      few: 'Vylosuj jeden ze svých $n seriálů',
      one: 'Vylosuj svůj $n seriál',
    );
    return '$_temp0';
  }

  @override
  String get decideNeedsTwo => 'Přidej si na seznam aspoň 2 seriály';

  @override
  String watchedByCount(Object n) {
    return 'Vidělo $n lidí';
  }

  @override
  String get browse => 'Procházet';

  @override
  String get tvShows => 'Seriály';

  @override
  String get browseFailed => 'Tituly se nepodařilo načíst.';

  @override
  String get browseEmpty => 'Teď tu nic není.';

  @override
  String get decide => 'Vyber mi';

  @override
  String get decideEmpty => 'Přidej si na seznam\naspoň 2 seriály.';

  @override
  String get flipAgain => 'Hodit znovu';

  @override
  String get spinAgain => 'Roztočit znovu';

  @override
  String get rollAgain => 'Losovat znovu';

  @override
  String get pickIs => 'A vítězem je…';

  @override
  String get spinning => 'Točí se…';

  @override
  String get flickWheel => 'Roztoč kolo nebo klepni na Roztočit';

  @override
  String get spin => 'Roztočit';

  @override
  String showsInDrum(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n seriálů v bubnu',
      few: '$n seriály v bubnu',
      one: '$n seriál v bubnu',
    );
    return '$_temp0';
  }

  @override
  String get rolling => 'Losuje se…';

  @override
  String get roll => 'Losovat';

  @override
  String get flipping => 'Hází se…';

  @override
  String get flip => 'Hodit mincí';

  @override
  String get tonightWatching => 'Dnes večer sleduješ';

  @override
  String get collection => 'Sbírka';

  @override
  String get noTapes => 'Zatím žádné kazety';

  @override
  String get noTapesHint => 'Sleduj seriály a filmy a police se začnou plnit.';

  @override
  String tapesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kazet',
      few: '$n kazety',
      one: '$n kazeta',
    );
    return '$_temp0';
  }

  @override
  String shelfRange(Object from, Object to, Object total) {
    return '$from–$to z $total';
  }

  @override
  String selectedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n vybraných',
      few: '$n vybrané',
      one: '$n vybraný',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Zrušit výběr';

  @override
  String get listView => 'Zobrazit jako seznam';

  @override
  String get tileView => 'Zobrazit jako dlaždice';

  @override
  String get noShowsYet => 'Zatím žádné seriály';

  @override
  String get noMoviesYet => 'Zatím žádné filmy';

  @override
  String get addShowsHint => 'Přidej seriály v Objevovat a ukážou se tady.';

  @override
  String get addMoviesHint => 'Přidej filmy v Objevovat a ukážou se tady.';

  @override
  String removeTitles(Object titles) {
    return 'Odebrat $titles';
  }

  @override
  String get selectForRemoval => 'Vybrat k odebrání';

  @override
  String watchedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n viděných',
      few: '$n viděné',
      one: '$n viděný',
    );
    return '$_temp0';
  }

  @override
  String get next => 'Další';

  @override
  String get showMyPicks => 'Ukázat moje tipy';

  @override
  String get quizGenresTitle => 'Na co se rád(a) díváš?';

  @override
  String get quizGenresHint =>
      'Vyber, kolik chceš. Podle toho ti NextCue doporučuje.';

  @override
  String get quizPlenty => 'To úplně stačí. Tvůj vkus už známe.';

  @override
  String get quizTap => 'Klepni na titul a navrhneme ti pár podobných.';

  @override
  String quizProgress(Object percent) {
    return 'Tvůj vkus: $percent %. Pokračuj, nebo kdykoliv skonči.';
  }

  @override
  String get quizTitlesTitle => 'Vyber pár oblíbených';

  @override
  String get quizTitlesHint => 'Klepni na seriály a filmy, které se ti líbily.';

  @override
  String get quizThreeBest => 'Nejlepší jsou tři a víc.';

  @override
  String quizPicked(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Vybraných $n.',
      few: 'Vybrané $n.',
      one: 'Vybraný $n.',
    );
    return '$_temp0';
  }

  @override
  String likeTitle(Object title) {
    return 'Podobné jako $title';
  }

  @override
  String get tasteIntro =>
      'NextCue se učí z toho, co máš rád(a), hodnotíš a sleduješ. Tady to doladíš a doporučení v Objevovat se hned změní.';

  @override
  String get tasteWeThink => 'Co se ti podle nás líbí';

  @override
  String get tasteGenres => 'Tvoje žánry';

  @override
  String get tasteLoved => 'Tituly, které máš rád(a)';

  @override
  String get tasteLovedEmpty =>
      'Přidej oblíbené tituly a najdeme další podobné.';

  @override
  String get tasteNotForYou => 'Není pro tebe';

  @override
  String get tasteNotForYouEmpty =>
      'Tituly odsud a jim podobné se budou ukazovat méně.';

  @override
  String get tasteAlso => 'Učíme se také z tohoto';

  @override
  String tasteSourceRated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n titulů s hodnocením 8 a víc',
      few: '$n tituly s hodnocením 8 a víc',
      one: '$n titul s hodnocením 8 a víc',
    );
    return '$_temp0';
  }

  @override
  String get tasteSourceWatched => 'Seriály, které sleduješ nejvíc';

  @override
  String get tasteSourceTrakt => 'Osobní návrhy z Traktu, když je připojený';

  @override
  String get tasteStart => 'Na začátek vyber níže pár žánrů nebo titulů.';

  @override
  String tasteLess(Object genres) {
    return 'Míň tě baví: $genres';
  }

  @override
  String removeTitle(Object title) {
    return 'Odebrat $title';
  }

  @override
  String get tasteAddLoved => 'Seriál nebo film, který máš rád(a)';

  @override
  String get tasteAddNot => 'Seriál nebo film, který není pro tebe';

  @override
  String get guest => 'Host';

  @override
  String get tvTime => 'Čas u seriálů';

  @override
  String get episodesWatched => 'Zhlédnuté díly';

  @override
  String get movieTime => 'Čas u filmů';

  @override
  String get moviesWatched => 'Zhlédnuté filmy';

  @override
  String get favouritesShelf => 'Police oblíbených';

  @override
  String get stats => 'Statistiky';

  @override
  String get trackShowsHint => 'Sleduj seriály a uvidíš je tady';

  @override
  String get trackMoviesHint => 'Sleduj filmy a uvidíš je tady';

  @override
  String get edit => 'Upravit';

  @override
  String get inviteText => 'Sleduj se mnou seriály na NextCue!';

  @override
  String get inviteCopied => 'Pozvánka je zkopírovaná';

  @override
  String get helpCenter => 'Nápověda';

  @override
  String get helpText =>
      '• Klepni na fajfku u dílu a označíš ho jako viděný.\n• Podrž prst na seriálu nebo filmu a zobrazí se rychlé akce.\n• Stáhni seznam dolů a uvidíš historii sledování, kde jde všechno vrátit.\n• Tlačítkem + v Objevovat přidáš titul do Chci vidět.';

  @override
  String get helpCredit => 'Data poskytuje TheTVDB.';

  @override
  String get gotIt => 'Rozumím';

  @override
  String get following => 'Sleduješ';

  @override
  String get followers => 'Sledující';

  @override
  String get months => 'Měsíce';

  @override
  String get daysAmount => 'Dní';

  @override
  String get hours => 'Hodiny';

  @override
  String get searchFollowing => 'Hledat mezi sledovanými';

  @override
  String get peopleYouFollow => 'Lidé, které sleduješ';

  @override
  String get followsYou => 'Sleduje tě';

  @override
  String get follow => 'Sledovat';

  @override
  String get notifications => 'Oznámení';

  @override
  String get editProfile => 'Upravit profil';

  @override
  String get female => 'Žena';

  @override
  String get male => 'Muž';

  @override
  String get nonBinary => 'Nebinární';

  @override
  String get otherGender => 'Jiné';

  @override
  String get preferNotToSay => 'Nechci uvést';

  @override
  String get birthYear => 'Rok narození';

  @override
  String get gender => 'Pohlaví';

  @override
  String get personalInfo => 'Osobní údaje';

  @override
  String get onlyYouSee => 'Vidíš je jen ty.';

  @override
  String get saving => 'Ukládá se…';

  @override
  String get removing => 'Odebírá se…';

  @override
  String get coverUpdated => 'Obálka je změněná';

  @override
  String get demoReadOnly => 'Demo profil nejde upravovat.';

  @override
  String get demoReadOnlyHint =>
      'Vytvoř si bezplatný účet a nastav si vlastní obrázek a obálku.';

  @override
  String get coverPhoto => 'Obálka profilu';

  @override
  String get coverSet => 'Obrázek z jednoho z tvých titulů';

  @override
  String get coverHint => 'Vyber obrázek ze svých seriálů a filmů';

  @override
  String get searchCountries => 'Hledat zemi';

  @override
  String get chooseTitle => 'Vyber titul';

  @override
  String get coverNeedsTitles =>
      'Nejdřív přidej seriály nebo filmy, obálky jsou z jejich obrázků.';

  @override
  String get noTvdbArtwork => 'TVDB zatím nemá pro tento titul obrázky.';

  @override
  String artworkN(Object n) {
    return 'Obrázek $n';
  }

  @override
  String get profilePhoto => 'Profilová fotka';

  @override
  String get yourPhoto => 'Tvoje fotka';

  @override
  String get changePicture => 'Změnit profilovou fotku';

  @override
  String get photoHintWeb => 'Vyber soubor, přetáhni ho sem nebo vlož (Ctrl+V)';

  @override
  String get photoHintPhone => 'Vyber ze svých fotek';

  @override
  String get pictureUpdated => 'Profilová fotka je změněná';

  @override
  String get photosFailed => 'Fotky se nepodařilo otevřít.';

  @override
  String get checkingPicture => 'Kontrolujeme tvůj obrázek…';

  @override
  String get pictureRules =>
      'Můžeš použít jakýkoliv obrázek: sebe, zvířátko, postavu, plakát. Zakázané jsou: nahota, sexuální nebo drastický obsah, sebepoškozování, nenávist a extremistické symboly.';

  @override
  String get pictureChecked =>
      'Každý obrázek před zobrazením automaticky zkontroluje Cloudflare. Neuchovává si ho.';

  @override
  String get pictureRefused => 'Obrázek neprošel';

  @override
  String get pictureRefusedNotice =>
      'Automatická kontrola není dokonalá. Pokud si myslíš, že se spletla, může se na obrázek podívat člověk.';

  @override
  String get askForReview => 'Požádat o ruční kontrolu';

  @override
  String get sendingForReview => 'Odesílá se ke kontrole…';

  @override
  String get sentForReview => 'Odesláno ke kontrole';

  @override
  String get sentForReviewBody =>
      'Odesláno ke kontrole. Pokud obrázek schválíme, stane se tvou profilovou fotkou. Výsledek uvidíš u položky Profilová fotka.';

  @override
  String get reviewPending => 'Tvůj poslední obrázek čeká na ruční kontrolu.';

  @override
  String get reviewRejected =>
      'Tvůj obrázek zkontroloval člověk a neschválil ho.';

  @override
  String get dropPicture => 'Přetáhni sem obrázek\nnebo ho vlož přes Ctrl+V';

  @override
  String get noFilePicker =>
      'Tento prohlížeč neumí otevřít výběr souborů. Přetáhni sem obrázek nebo ho vlož přes Ctrl+V.';

  @override
  String get chooseAnother => 'Vybrat jiný';

  @override
  String get chooseFile => 'Vybrat soubor';

  @override
  String get refusedSexual =>
      'Tento obrázek je příliš odhalující nebo sexuální.';

  @override
  String get refusedGore => 'Tento obrázek je příliš drastický nebo krvavý.';

  @override
  String get refusedHate => 'Na tomto obrázku je zřejmě extremistický symbol.';

  @override
  String get refusedOther =>
      'Tento obrázek nejde použít jako profilovou fotku.';

  @override
  String get pictureUnreadable =>
      'Tento soubor není obrázek, který umíme přečíst.';

  @override
  String get pictureTooLarge => 'Tento obrázek je příliš velký.';

  @override
  String get pictureTooMany => 'Příliš mnoho nových obrázků. Zkus to zítra.';

  @override
  String get pictureCheckDown =>
      'Obrázky teď nejde zkontrolovat. Zkus to později.';

  @override
  String get pictureGone =>
      'Tento obrázek už není k dispozici. Nahraj ho znovu.';

  @override
  String get profileNeedsOnline => 'K úpravě profilu potřebuješ online účet.';

  @override
  String get nextCueUnreachable =>
      'NextCue je nedostupný. Zkontroluj připojení.';

  @override
  String get account => 'Účet';

  @override
  String get app => 'Aplikace';

  @override
  String get identification => 'Identifikace';

  @override
  String get userId => 'ID uživatele';

  @override
  String get changePassword => 'Změnit heslo';

  @override
  String get currentPassword => 'Současné heslo';

  @override
  String get newPassword => 'Nové heslo';

  @override
  String get passwordChanged => 'Heslo je změněné';

  @override
  String get connectedApps => 'Propojené aplikace';

  @override
  String get traktDemo =>
      'Trakt není v demo účtu k dispozici. Pokud ho chceš připojit, vytvoř si vlastní účet.';

  @override
  String get importFromApps => 'Import z jiných aplikací';

  @override
  String get importFromAppsHint =>
      'Přenes si historii z TV Time, Letterboxd, IMDb a dalších přes Trakt';

  @override
  String get traktOff => 'Trakt není v této verzi nastavený.';

  @override
  String get streamingServices => 'Streamovací služby';

  @override
  String get myServices => 'Moje služby';

  @override
  String get pickServices => 'Vyber služby, které máš';

  @override
  String get readPrivacy => 'Přečíst si o soukromí a podmínkách';

  @override
  String get privateProfile => 'Soukromý profil';

  @override
  String get privateProfileHint =>
      'Pokud máš soukromý profil, žádosti o sledování musíš schválit. Tvou aktivitu uvidí jen sledující.';

  @override
  String get logOut => 'Odhlásit se';

  @override
  String get deleteAccount => 'Smazat účet';

  @override
  String get deleteAccountQ => 'Smazat účet?';

  @override
  String get deleteAccountBody =>
      'Natrvalo se smaže tvůj účet, historie sledování, seznamy a hodnocení na všech zařízeních. Nejde to vrátit.';

  @override
  String get passwordToConfirm => 'Pro potvrzení zadej heslo';

  @override
  String get deleteFailed => 'Účet se nepodařilo smazat. Zkus to znovu.';

  @override
  String get deleteForever => 'Smazat navždy';

  @override
  String get language => 'Jazyk';

  @override
  String get languageDevice => 'Podle zařízení';

  @override
  String get languageHint =>
      'Názvy zůstávají v angličtině. Popisy jsou ve tvém jazyce, pokud je TheTVDB má.';

  @override
  String get commentLanguages => 'Vybrat jazyky komentářů';

  @override
  String get commentLanguagesHint =>
      'Ve výchozím nastavení se komentáře zobrazují v angličtině a v jazyce zařízení';

  @override
  String get theme => 'Vzhled';

  @override
  String get themeSystem => 'Podle nastavení zařízení';

  @override
  String get themeLight => 'Světlý režim';

  @override
  String get themeDark => 'Tmavý režim';

  @override
  String get accentColour => 'Barva zvýraznění';

  @override
  String get purple => 'Fialová';

  @override
  String get red => 'Červená';

  @override
  String get blue => 'Modrá';

  @override
  String get green => 'Zelená';

  @override
  String get yellow => 'Žlutá';

  @override
  String get orange => 'Oranžová';

  @override
  String get pink => 'Růžová';

  @override
  String get teal => 'Tyrkysová';

  @override
  String get recommendations => 'Doporučení';

  @override
  String get manageDisliked => 'Spravovat neoblíbené seriály a filmy';

  @override
  String get clearCache => 'Vymazat mezipaměť';

  @override
  String get cacheCleared => 'Mezipaměť je vymazaná';

  @override
  String get tvDataCredit => 'Data o seriálech z TheTVDB';

  @override
  String get episodesToDisplay => 'Zobrazované díly';

  @override
  String get showingAllNetworks => 'Zobrazují se všechny stanice';

  @override
  String hidingNetworks(Object networks) {
    return 'Skryto: $networks';
  }

  @override
  String get hideWatched => 'Skrýt viděné díly';

  @override
  String get hideWatchedHint => 'Díly označené jako viděné zmizí z Chystá se';

  @override
  String get notAvailableYet => 'Zatím není k dispozici, přijde v aktualizaci';

  @override
  String get showAll => 'Zobrazit vše';

  @override
  String get noNetworks =>
      'Zatím žádné stanice. Začni sledovat seriály a jejich stanice se tu objeví.';

  @override
  String get networksHint =>
      'Vypni stanici a její díly se v Chystá se nezobrazí.';

  @override
  String get networkNothing => 'Nic se nechystá';

  @override
  String upcomingEpisodes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nadcházejících dílů',
      few: '$n nadcházející díly',
      one: '$n nadcházející díl',
    );
    return '$_temp0';
  }

  @override
  String get servicesFailed =>
      'Služby se nepodařilo načíst. Klepni a zkus to znovu.';

  @override
  String servicesIntro(Object country) {
    return 'Vyber služby, které platíš nebo používáš. V části Kde se dívat budou první. Služby v zemi: $country.';
  }

  @override
  String get notConnected => 'Nepřipojeno';

  @override
  String get traktPerkSync =>
      'Obousměrná synchronizace historie, hodnocení a seznamu';

  @override
  String get traktPerkDevices => 'Připojíš jednou, funguje na všech zařízeních';

  @override
  String get traktPerkComments => 'Čti a piš komentáře ke každému titulu';

  @override
  String get traktPerkTaste => 'Lepší doporučení podle tvého vkusu';

  @override
  String get connectTrakt => 'Připojit Trakt';

  @override
  String get traktConnected => 'Trakt je připojený.';

  @override
  String traktConnectedAs(Object name) {
    return 'Připojený účet: $name';
  }

  @override
  String get traktYourAccount => 'tvůj účet Trakt';

  @override
  String get syncingNow => 'Synchronizuje se…';

  @override
  String get notSyncedYet => 'Zatím nesynchronizováno';

  @override
  String syncedAgo(Object ago) {
    return 'Synchronizováno $ago';
  }

  @override
  String get syncNow => 'Synchronizovat teď';

  @override
  String changesWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n změn čeká na odeslání',
      few: '$n změny čekají na odeslání',
      one: '$n změna čeká na odeslání',
    );
    return '$_temp0';
  }

  @override
  String get autoSync => 'Automatická synchronizace';

  @override
  String get autoSyncOn =>
      'Změny se synchronizují během pár sekund a Trakt se kontroluje při otevření aplikace a každých 15 minut';

  @override
  String get autoSyncOff =>
      'Nic se nesynchronizuje, dokud neklepneš na Synchronizovat teď';

  @override
  String get whatToSync => 'Co synchronizovat';

  @override
  String get syncHistory => 'Díly a filmy, které máš zhlédnuté';

  @override
  String get ratings => 'Hodnocení';

  @override
  String get syncRatings => 'Tvoje hvězdičky (na Traktu 1–10)';

  @override
  String get watchlist => 'Seznam na později';

  @override
  String get syncWatchlist => 'Seriály a filmy na později';

  @override
  String get stoppedShows => 'Nedokoukané seriály';

  @override
  String get syncStopped => 'Na Traktu jako „dropped“';

  @override
  String get syncFavourites => 'Tvoje oblíbené na Traktu';

  @override
  String get disconnectTrakt => 'Odpojit Trakt';

  @override
  String get disconnectTraktQ => 'Odpojit Trakt?';

  @override
  String get disconnectTraktBody =>
      'NextCue přestane používat tvůj účet Trakt na všech zařízeních. Historie na Traktu zůstane.';

  @override
  String get disconnect => 'Odpojit';

  @override
  String get traktDisconnected => 'Trakt je odpojený.';

  @override
  String get traktLimitTitle => 'Limit aplikací na Traktu';

  @override
  String get traktLimitBody =>
      'Tvůj účet Trakt už má připojeno tolik aplikací, kolik dovoluje účet zdarma, a proto Trakt nedovolil připojit NextCue.';

  @override
  String get traktLimitYouCan => 'NextCue připojíš takto:';

  @override
  String get traktLimitDisconnect =>
      'Na trakt.tv odpoj aplikaci, kterou už nepoužíváš, a pak znovu klepni na Připojit Trakt.';

  @override
  String get traktLimitVip =>
      'Nebo si pořiď Trakt VIP, se kterým připojíš víc aplikací.';

  @override
  String get manageApps => 'Spravovat propojené aplikace';

  @override
  String get learnVip => 'Více o Trakt VIP';

  @override
  String get traktSupport =>
      'Chceš NextCue bez tohoto limitu? Tvoje podpora nám pomáhá platit Trakt API, díky čemuž limit zmizí pro všechny. Děkujeme za podporu a pochopení!';

  @override
  String get traktCodeExpired => 'Platnost kódu vypršela. Zkus to znovu.';

  @override
  String get traktDenied => 'Přístup byl na Traktu zamítnut.';

  @override
  String get traktConnectTitle => 'Připojit Trakt';

  @override
  String traktOpenAndEnter(Object url) {
    return 'Otevři $url a zadej tento kód:';
  }

  @override
  String get traktWindowCloses => 'Toto okno se po schválení samo zavře.';

  @override
  String get traktCopyAndOpen => 'Zkopírovat kód a otevřít Trakt';

  @override
  String get traktFailed => 'Přihlášení k Traktu se nezdařilo.';

  @override
  String get traktCancelled => 'Přihlášení k Traktu bylo zrušeno.';

  @override
  String get traktMismatch => 'Přihlášení k Traktu nesedí. Zkus to znovu.';

  @override
  String get traktNotSetUp => 'Trakt není nastavený.';

  @override
  String get traktConnectFirst => 'Nejdřív připoj Trakt.';

  @override
  String get traktBusy => 'Trakt je vytížený. Zkus to za chvíli.';

  @override
  String get traktExpired => 'Přihlášení k Traktu vypršelo. Připoj ho znovu.';

  @override
  String traktHttp(Object code) {
    return 'Trakt vrátil chybu ($code).';
  }

  @override
  String get traktUnreachable => 'Trakt je teď nedostupný. Zkus to za chvíli.';

  @override
  String get traktAccountLimit =>
      'Tvůj účet Trakt tu dosáhl svého limitu. Trakt VIP ho zvyšuje.';

  @override
  String get traktAppsLimit =>
      'Tvůj účet Trakt dosáhl limitu připojených aplikací.';

  @override
  String get traktUnknownTitle => 'Trakt tento titul zatím nezná.';

  @override
  String get syncTooMany =>
      'Teď je příliš mnoho požadavků. Synchronizace se brzy zopakuje.';

  @override
  String get syncProblem =>
      'Synchronizace narazila na problém. Zopakuje se automaticky.';

  @override
  String get importTitle => 'Přenes si historii sledování';

  @override
  String get importIntro =>
      'Tři kroky, asi pět minut. Import udělá Trakt a NextCue si ho z něj převezme.';

  @override
  String get importStep1 => 'Exportuj data ze staré aplikace';

  @override
  String get importStep1Body =>
      'Většina aplikací ti dovolí stáhnout historii jako soubor. Vyber níže svou a uvidíš, kde ho najdeš.';

  @override
  String get importStep2 => 'Importuj soubor na Traktu';

  @override
  String get importStep2Body =>
      'Přihlas se na trakt.tv, otevři Settings, pak Data a v části Import vyber svou starou aplikaci. Trakt seriály a filmy přiřadí za tebe.';

  @override
  String get importOpenTrakt => 'Otevřít import na Traktu';

  @override
  String get importStep3Sync => 'Synchronizuj NextCue';

  @override
  String get importStep3Connect => 'Připoj Trakt v NextCue';

  @override
  String get importStep3SyncBody =>
      'Vrať se sem a klepni na Synchronizovat teď. NextCue spojí historii, hodnocení a seznam z Traktu s tím, co tu už sleduješ. Nic se nesmaže.';

  @override
  String get importStep3ConnectBody =>
      'Připoj Trakt v Nastavení. Při prvním připojení se historie, hodnocení a seznam z Traktu spojí s tím, co tu už sleduješ. Nic se nesmaže.';

  @override
  String get importNote =>
      'Velké importy mohou Traktu chvíli trvat. Pokud něco chybí, synchronizuj později znovu.';

  @override
  String get importSyncing => 'Synchronizuje se s Traktem…';

  @override
  String get importGoConnect => 'Přejít na připojení Traktu';

  @override
  String get importExportData => 'Exportovat moje data';

  @override
  String get importSaved => 'history.csv je uložený';

  @override
  String get importApps => 'Aplikace';

  @override
  String get importData => 'Data';

  @override
  String get importWord => 'Import';

  @override
  String get connected => 'Připojeno';

  @override
  String get importTvTime =>
      'Požádej TV Time o kopii svých dat (v nastavení nebo na stránce podpory, „download my data“). Pošlou ti soubor e-mailem.';

  @override
  String get importLetterboxd =>
      'Settings, pak Import & Export, pak Export your data.';

  @override
  String get importImdb =>
      'Tvoje Ratings nebo Watchlist, pak menu, pak Export.';

  @override
  String get importNetflix =>
      'Account, Profile, Viewing activity, pak Download all (dole na stránce).';

  @override
  String get statEpisodeTime => 'Čas strávený u dílů';

  @override
  String get statEpisodes => 'Zhlédnuté díly celkem';

  @override
  String statAcross(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'V $n seriálech',
      few: 'Ve $n seriálech',
      one: 'V $n seriálu',
    );
    return '$_temp0';
  }

  @override
  String get statMostWatched => 'Nejsledovanější seriály';

  @override
  String get statShowsByStatus => 'Seriály podle stavu';

  @override
  String get statAddedShows => 'Přidané seriály';

  @override
  String get statInLibrary => 'V tvé knihovně';

  @override
  String get statMovieTime => 'Čas strávený u filmů';

  @override
  String statOfLibrary(Object n) {
    return 'Z $n v tvé knihovně';
  }

  @override
  String get statMoviesByStatus => 'Filmy podle stavu';

  @override
  String get statNothing => 'Zatím nic nesleduješ.';

  @override
  String get advertisement => 'Reklama';

  @override
  String get sponsored => 'Sponzorováno';
}
