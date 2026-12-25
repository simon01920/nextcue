// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get cancel => 'Zrušiť';

  @override
  String get close => 'Zavrieť';

  @override
  String get save => 'Uložiť';

  @override
  String get remove => 'Odstrániť';

  @override
  String get undo => 'Vrátiť';

  @override
  String get skip => 'Preskočiť';

  @override
  String get back => 'Späť';

  @override
  String get add => 'Pridať';

  @override
  String get share => 'Zdieľať';

  @override
  String get reload => 'Načítať znova';

  @override
  String get loading => 'Načítava sa…';

  @override
  String get notSet => 'Nenastavené';

  @override
  String get loadingFailed => 'Načítanie zlyhalo.';

  @override
  String get errorTryAgain => 'Niečo sa pokazilo. Skús to znova.';

  @override
  String errorWithCode(Object code) {
    return 'Nepodarilo sa to ($code). Skús to znova.';
  }

  @override
  String get unknown => 'Neznáme';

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
  String get explore => 'Objavovať';

  @override
  String get profile => 'Profil';

  @override
  String get settings => 'Nastavenia';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Heslo';

  @override
  String get username => 'Používateľské meno';

  @override
  String get country => 'Krajina';

  @override
  String get comments => 'Komentáre';

  @override
  String get privacy => 'Súkromie';

  @override
  String get today => 'Dnes';

  @override
  String get yesterday => 'Včera';

  @override
  String get earlier => 'Skôr';

  @override
  String get justNow => 'práve teraz';

  @override
  String minutesAgo(Object n) {
    return 'pred $n min';
  }

  @override
  String hoursAgo(Object n) {
    return 'pred $n h';
  }

  @override
  String daysAgo(Object n) {
    return 'pred $n d';
  }

  @override
  String monthsAgo(Object n) {
    return 'pred $n mes.';
  }

  @override
  String get nowShort => 'teraz';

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
      other: '$n seriálov',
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
      other: '$n filmov',
      few: '$n filmy',
      one: '$n film',
    );
    return '$_temp0';
  }

  @override
  String episodeN(Object n) {
    return 'Epizóda $n';
  }

  @override
  String seasonN(Object n) {
    return '$n. séria';
  }

  @override
  String seasonsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sérií',
      few: '$n série',
      one: '$n séria',
    );
    return '$_temp0';
  }

  @override
  String get watching => 'Pozerám';

  @override
  String get planToWatch => 'Chcem vidieť';

  @override
  String get completed => 'Dopozerané';

  @override
  String get stopped => 'Prestal(a) som';

  @override
  String get notStarted => 'Nezačaté';

  @override
  String get watchLater => 'Pozrieť neskôr';

  @override
  String get notAdded => 'Nepridané';

  @override
  String get newEpisode => 'Nová epizóda';

  @override
  String get statusEnded => 'Ukončené';

  @override
  String get statusContinuing => 'Pokračuje';

  @override
  String get statusUpcoming => 'Pripravuje sa';

  @override
  String get statusReleased => 'Vydané';

  @override
  String get statusAnnounced => 'Ohlásené';

  @override
  String get statusInProduction => 'Vo výrobe';

  @override
  String get statusCancelled => 'Zrušené';

  @override
  String get genreAction => 'Akčný';

  @override
  String get genreAdventure => 'Dobrodružný';

  @override
  String get genreAnimation => 'Animovaný';

  @override
  String get genreAnime => 'Anime';

  @override
  String get genreChildren => 'Detský';

  @override
  String get genreComedy => 'Komédia';

  @override
  String get genreCrime => 'Krimi';

  @override
  String get genreDocumentary => 'Dokument';

  @override
  String get genreDrama => 'Dráma';

  @override
  String get genreFamily => 'Rodinný';

  @override
  String get genreFantasy => 'Fantasy';

  @override
  String get genreFood => 'Jedlo';

  @override
  String get genreGameShow => 'Súťaž';

  @override
  String get genreHistory => 'Historický';

  @override
  String get genreHorror => 'Horor';

  @override
  String get genreMartialArts => 'Bojové umenia';

  @override
  String get genreMiniSeries => 'Minisérie';

  @override
  String get genreMusic => 'Hudobný';

  @override
  String get genreMusical => 'Muzikál';

  @override
  String get genreMystery => 'Záhada';

  @override
  String get genreNews => 'Spravodajstvo';

  @override
  String get genrePsychological => 'Psychologický';

  @override
  String get genreReality => 'Reality šou';

  @override
  String get genreRomance => 'Romantika';

  @override
  String get genreSciFi => 'Sci-fi';

  @override
  String get genreSliceOfLife => 'Zo života';

  @override
  String get genreSoap => 'Telenovela';

  @override
  String get genreSport => 'Šport';

  @override
  String get genreSupernatural => 'Nadprirodzeno';

  @override
  String get genreSuspense => 'Napätie';

  @override
  String get genreTalkShow => 'Talkšou';

  @override
  String get genreThriller => 'Triler';

  @override
  String get genreTravel => 'Cestovanie';

  @override
  String get genreWar => 'Vojnový';

  @override
  String get genreWestern => 'Western';

  @override
  String get introTitle1a => 'Sleduj múdrejšie.';

  @override
  String get introTitle1b => 'Vieš, čo je ďalej.';

  @override
  String get introBody1 =>
      'NextCue je domov pre tvoje seriály a filmy. Vždy presne vieš, ktorá epizóda je na rade.';

  @override
  String get introTitle2a => 'Potiahni. Videné.';

  @override
  String get introTitle2b => 'Hotovo.';

  @override
  String get introBody2 =>
      'Jedným potiahnutím označíš epizódu ako videnú, potiahnutím späť to vrátiš. Udržať si prehľad nebolo nikdy rýchlejšie.';

  @override
  String get introTitle3a => 'Nevieš si vybrať?';

  @override
  String get introTitle3b => 'Roztoč to.';

  @override
  String get introBody3 =>
      'Nechaj koleso alebo mincu vybrať dnešný seriál z tvojho zoznamu, nech večer pozeráš, a nie hľadáš.';

  @override
  String get introTitle4a => 'Tvoja polica.';

  @override
  String get introTitle4b => 'Tvoje štatistiky.';

  @override
  String get introBody4 =>
      'Dopozerané tituly sa zoradia na zberateľskej polici a každá epizóda, ktorú vidíš, dotvára tvoje osobné štatistiky a grafy.';

  @override
  String get introContinue => 'Pokračovať';

  @override
  String get introJoin => 'Pridať sa';

  @override
  String introLegal(Object terms, Object privacy) {
    return 'Pokračovaním súhlasíš s dokumentmi: $terms a $privacy.';
  }

  @override
  String get introTerms => 'Podmienky používania';

  @override
  String get introPrivacy => 'Zásady ochrany súkromia';

  @override
  String get tagline => 'Sleduj každý seriál. Nič ti neujde.';

  @override
  String get displayName => 'Zobrazované meno';

  @override
  String get logIn => 'Prihlásiť sa';

  @override
  String get register => 'Registrovať sa';

  @override
  String get createAccount => 'Vytvoriť účet';

  @override
  String get continueWithApple => 'Pokračovať cez Apple';

  @override
  String get continueWithGoogle => 'Pokračovať cez Google';

  @override
  String get forgotPassword => 'Zabudnuté heslo?';

  @override
  String get enterEmailFirst => 'Zadaj vyššie svoj e-mail a ťukni znova.';

  @override
  String resetLinkSent(Object email) {
    return 'Ak pre $email existuje účet, odkaz na obnovenie hesla je na ceste.';
  }

  @override
  String get haveAccount => 'Už máš účet?';

  @override
  String get noAccount => 'Nemáš účet?';

  @override
  String get tryDemo => 'Vyskúšať demo';

  @override
  String get tryDemoHint => 'Pripravený účet so seriálmi na preskúmanie';

  @override
  String get hidePassword => 'Skryť heslo';

  @override
  String get showPassword => 'Zobraziť heslo';

  @override
  String get ruleLength => 'Aspoň 8 znakov';

  @override
  String get ruleUpper => 'Veľké písmeno';

  @override
  String get ruleLower => 'Malé písmeno';

  @override
  String get ruleNumber => 'Číslica';

  @override
  String get ruleNoName => 'Žiadna časť tvojho mena ani e-mailu';

  @override
  String passwordNeeds(Object rules) {
    return 'Heslo musí spĺňať: $rules.';
  }

  @override
  String get authNeedsOnline => 'Na toto potrebuješ online účet.';

  @override
  String get authCancelled => 'Prihlásenie bolo zrušené.';

  @override
  String get authInvalidEmail => 'Zadaj platnú e-mailovú adresu.';

  @override
  String get authShortPassword => 'Heslo musí mať aspoň 6 znakov.';

  @override
  String get authEmailTaken => 'Účet s týmto e-mailom už existuje.';

  @override
  String get authNoAccount =>
      'Pre tento e-mail sme nenašli účet, najprv sa zaregistruj.';

  @override
  String get authWrongPassword => 'Nesprávne heslo.';

  @override
  String get authNotSignedIn => 'Nie si prihlásený/á.';

  @override
  String get authGoogleFailed =>
      'Prihlásenie cez Google zlyhalo. Skús to znova.';

  @override
  String get authNotAllowedHere => 'Z tejto adresy sa nedá prihlásiť.';

  @override
  String get authWeakPassword => 'Toto heslo je príliš slabé.';

  @override
  String get authLinkUsed =>
      'Platnosť odkazu vypršala alebo už bol použitý. Vyžiadaj si nový e-mail.';

  @override
  String get authLoginAgain =>
      'Z bezpečnostných dôvodov sa odhlás, znova prihlás a potom to skús znova.';

  @override
  String get authEmailSentRecently =>
      'E-mail sme ti poslali len nedávno. Pozri si schránku alebo minútu počkaj.';

  @override
  String get authWrongLogin => 'Nesprávny e-mail alebo heslo.';

  @override
  String get authDisabled => 'Tento účet bol zablokovaný.';

  @override
  String get authTooManyTries =>
      'Príliš veľa pokusov. Chvíľu počkaj a skús to znova.';

  @override
  String get authNoConnection =>
      'Žiadne pripojenie. Skontroluj sieť a skús to znova.';

  @override
  String get authMethodOff =>
      'Tento spôsob prihlásenia ešte nie je v aplikácii zapnutý.';

  @override
  String get authUsePassword => 'Tento e-mail už má účet. Prihlás sa heslom.';

  @override
  String get authAllowPopups =>
      'Povoľ pre túto stránku vyskakovacie okná a skús to znova.';

  @override
  String get authEmailConfirmed =>
      'E-mail je potvrdený. Prihlás sa a môžeš pokračovať.';

  @override
  String get authNameLength => 'Meno môže mať 1 až 40 znakov.';

  @override
  String get authSessionExpired =>
      'Tvoje prihlásenie vypršalo. Prihlás sa znova.';

  @override
  String get emailNotSent => 'E-mail sa nepodarilo odoslať. Skús to znova.';

  @override
  String get codeNotSent => 'Kód sa nepodarilo odoslať.';

  @override
  String get codeNotChecked => 'Kód sa nepodarilo overiť. Skús to znova.';

  @override
  String codeWait(Object seconds) {
    return 'Pred vyžiadaním ďalšieho kódu počkaj $seconds s.';
  }

  @override
  String get codeTooManyToday =>
      'Na dnes už bolo vyžiadaných príliš veľa kódov. Skús to zajtra.';

  @override
  String get codeAskFirst => 'Najprv si vyžiadaj nový kód.';

  @override
  String get codeExpiredAsk => 'Platnosť kódu vypršala. Vyžiadaj si nový.';

  @override
  String get codeTooManyTries =>
      'Príliš veľa nesprávnych pokusov. Vyžiadaj si nový kód.';

  @override
  String codeWrong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Kód nie je správny. Zostáva $n pokusov.',
      few: 'Kód nie je správny. Zostávajú $n pokusy.',
      one: 'Kód nie je správny. Zostáva $n pokus.',
    );
    return '$_temp0';
  }

  @override
  String get verifyTitle => 'Potvrď svoj e-mail';

  @override
  String get verifySixDigits => 'Zadaj všetkých 6 číslic kódu.';

  @override
  String get verifyYourAddress => 'tvoju adresu';

  @override
  String verifyCodeResent(Object email) {
    return 'Nový kód sme poslali na $email.';
  }

  @override
  String verifyLinkResent(Object email, Object button) {
    return 'Potvrdzovací odkaz sme poslali na $email. Otvor ho a potom ťukni na „$button“.';
  }

  @override
  String verifyLinkIntro(Object email) {
    return 'Potvrdzovací odkaz sme poslali na $email. Otvor ho na tomto zariadení a potom sa vráť sem. Ak ho nevidíš, pozri si spam.';
  }

  @override
  String verifyCodeIntro(Object email) {
    return 'Šesťmiestny kód sme poslali na $email. Zadaj ho nižšie. Ak ho nevidíš, pozri si spam.';
  }

  @override
  String get verifyOpenedLink => 'Odkaz mám otvorený';

  @override
  String get verifyNotYet =>
      'Zatiaľ nepotvrdené. Najprv otvor odkaz v e-maile.';

  @override
  String get confirm => 'Potvrdiť';

  @override
  String verifySendAgainIn(Object seconds) {
    return 'Znova odoslať o $seconds s';
  }

  @override
  String get verifySendAgain => 'Odoslať e-mail znova';

  @override
  String get verifyOtherAccount => 'Použiť iný účet';

  @override
  String get watchList => 'Zoznam';

  @override
  String get upcoming => 'Čoskoro';

  @override
  String get watchlistEmpty => 'Tvoj zoznam je prázdny!';

  @override
  String get watchlistEmptyHint => 'Pridaj seriály, ktoré chceš vidieť.';

  @override
  String get browseAllShows => 'Prezrieť všetky seriály';

  @override
  String get browseAllMovies => 'Prezrieť všetky filmy';

  @override
  String get continueWatching => 'Pokračovať v pozeraní';

  @override
  String get staleShows => 'Dlho nepozerané';

  @override
  String get allFiltered => 'Filter skryl všetko';

  @override
  String get allFilteredHint => 'Zmeň filter staníc v Nastavenia > Čoskoro.';

  @override
  String get filterNetworks => 'Filtrovať stanice';

  @override
  String get nothingUpcoming => 'Zatiaľ nič nového!';

  @override
  String get nothingUpcomingHint =>
      'Tu sa zobrazia epizódy seriálov, ktoré sleduješ.';

  @override
  String get thisWeek => 'Tento týždeň';

  @override
  String get later => 'Neskôr';

  @override
  String get scrollUpForHistory => 'Posuň hore a uvidíš naposledy pozreté';

  @override
  String get nothingAiring => 'V tento deň sa nič nevysiela.';

  @override
  String caughtUpCount(Object n) {
    return 'Všetko pozreté ($n)';
  }

  @override
  String get allCaughtUp => 'Všetko pozreté';

  @override
  String unwatchedSnack(Object title, Object episode) {
    return '$title $episode: označené ako nevidené';
  }

  @override
  String watchedSnack(Object title, Object episode) {
    return '$title $episode: označené ako videné';
  }

  @override
  String get latest => 'Najnovšie';

  @override
  String get days => 'Dní';

  @override
  String get unwatch => 'Nevidené';

  @override
  String get upcomingMoviesEmpty => 'Zoznam čakajúcich filmov je prázdny!';

  @override
  String get upcomingMoviesHint => 'Pridaj filmy, ktoré chceš vidieť.';

  @override
  String get watchNext => 'Na rade';

  @override
  String get watchHistory => 'História pozerania';

  @override
  String get historyEmpty =>
      'Zatiaľ si nič nepozrel(a).\nTu sa zobrazia odškrtnuté epizódy, aby sa dali omyly vrátiť.';

  @override
  String historyLast(Object n) {
    return 'Posledné epizódy: $n';
  }

  @override
  String get historyAll => 'To je všetko, čo máš pozreté';

  @override
  String historySeeAll(Object n) {
    return 'Celá história ($n)';
  }

  @override
  String watchedAgo(Object ago) {
    return 'Pozreté $ago';
  }

  @override
  String get markNotWatched => 'Označiť ako nevidené';

  @override
  String get markedNotWatched => 'Označené ako nevidené';

  @override
  String markEpisodeWatched(Object episode) {
    return 'Označiť $episode ako videnú';
  }

  @override
  String get unwatchLast => 'Vrátiť poslednú epizódu';

  @override
  String markAllWatched(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Označiť všetkých $n epizód ako videné',
      few: 'Označiť všetky $n epizódy ako videné',
      one: 'Označiť $n epizódu ako videnú',
    );
    return '$_temp0';
  }

  @override
  String get clearHistoryOfTitle => 'Vymazať históriu tohto titulu';

  @override
  String get addFavourite => 'Pridať k obľúbeným';

  @override
  String get removeFavourite => 'Odstrániť z obľúbených';

  @override
  String shelfFull(Object n) {
    return 'Polica obľúbených je plná ($n). Najprv z nej niečo zlož.';
  }

  @override
  String get openDetails => 'Otvoriť detail';

  @override
  String get removeFromLists => 'Odstrániť z mojich zoznamov';

  @override
  String episodesOf(Object watched, Object total) {
    return '$watched z $total epizód';
  }

  @override
  String episodesWatchedOf(Object watched, Object total) {
    return 'Pozreté epizódy: $watched z $total';
  }

  @override
  String get status => 'Stav';

  @override
  String removedFromLists(Object title) {
    return '$title: odstránené z tvojich zoznamov';
  }

  @override
  String addedToPlan(Object title) {
    return '$title: pridané do Chcem vidieť';
  }

  @override
  String get removeShowQ => 'Odstrániť tento seriál?';

  @override
  String get removeMovieQ => 'Odstrániť tento film?';

  @override
  String removeManyQ(Object titles) {
    return 'Odstrániť $titles?';
  }

  @override
  String removeSure(Object titles) {
    return 'Naozaj chceš odstrániť $titles zo svojej knižnice?';
  }

  @override
  String removeKeepQ(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Pozretých je $n epizód.',
      few: 'Pozreté sú $n epizódy.',
      one: 'Pozretá je $n epizóda.',
    );
    return '$_temp0 Nechať ich v histórii a štatistikách, alebo ich tiež vymazať?';
  }

  @override
  String get keepHistory => 'Nechať históriu';

  @override
  String get deleteEpisodes => 'Vymazať epizódy';

  @override
  String removedTitles(Object titles) {
    return 'Odstránené: $titles';
  }

  @override
  String removedTitlesHistory(Object titles) {
    return 'Odstránené aj s pozretými epizódami: $titles';
  }

  @override
  String get upNext => 'Na rade';

  @override
  String episodeMarkedWatched(Object episode) {
    return '$episode: označené ako videné';
  }

  @override
  String get markWatched => 'Označiť ako videné';

  @override
  String get markedWatched => 'Označené ako videné';

  @override
  String get watchedRewind => 'Pozreté. Nezabudni pretočiť na začiatok.';

  @override
  String get tape => 'Kazeta';

  @override
  String get tapeHint => 'Dvakrát ťukni a prezri si ju';

  @override
  String get tapeTurnHint => 'Kazeta. Potiahni do strany a otočí sa.';

  @override
  String get tapeTurned => 'Otočené';

  @override
  String get tapeFront => 'Predná strana';

  @override
  String get tapeSpine => 'Chrbát';

  @override
  String get tapeOpenSide => 'Otvorená strana, štítok kazety';

  @override
  String get tapeBack => 'Zadná strana';

  @override
  String tapeDegrees(Object n) {
    return '$n stupňov';
  }

  @override
  String tapeNext(Object episode) {
    return 'ďalej $episode';
  }

  @override
  String get favourites => 'Obľúbené';

  @override
  String get favouritesEmpty =>
      'Ťukni na srdce pri seriáli alebo filme a jeho kazeta pribudne na polici.';

  @override
  String get about => 'Informácie';

  @override
  String get episodes => 'Epizódy';

  @override
  String get more => 'Viac';

  @override
  String get startWatching => 'Začať pozerať';

  @override
  String get customize => 'Prispôsobiť';

  @override
  String get takeOffShelf => 'Zložiť z police';

  @override
  String get addToShelf => 'Pridať na policu obľúbených';

  @override
  String get stopWatching => 'Prestať pozerať';

  @override
  String get removeShow => 'Odstrániť seriál';

  @override
  String get removeMovie => 'Odstrániť film';

  @override
  String shareTitle(Object title) {
    return '$title – sledujem v NextCue';
  }

  @override
  String get copied => 'Skopírované do schránky';

  @override
  String get changePoster => 'Zmeniť plagát';

  @override
  String get changeBanner => 'Zmeniť pozadie';

  @override
  String get cast => 'Obsadenie';

  @override
  String get peopleAlsoWatched => 'Ľudia si pozreli aj';

  @override
  String get whereToWatch => 'Kde pozerať';

  @override
  String get lookingUp => 'Hľadáme…';

  @override
  String get offersFailed => 'Teraz sa to nedá overiť. Skús to neskôr.';

  @override
  String notOnJustWatch(Object country) {
    return 'Na JustWatch to pre krajinu $country nie je';
  }

  @override
  String get dataFromJustWatch => 'Údaje z JustWatch';

  @override
  String get offerStream => 'Stream';

  @override
  String get offerFree => 'Zdarma';

  @override
  String get offerRent => 'Požičať';

  @override
  String get offerBuy => 'Kúpiť';

  @override
  String get offerYours => 'Tvoja';

  @override
  String get offerYourService => 'tvoja služba';

  @override
  String get askInterestShow => 'Čo ťa na tomto seriáli najviac zaujíma?';

  @override
  String get askInterestMovie => 'Čo ťa na tomto filme najviac zaujíma?';

  @override
  String get pickAny => 'Vyber čokoľvek';

  @override
  String get interestCast => 'Obsadenie';

  @override
  String get interestPremise => 'Námet';

  @override
  String get interestCreators => 'Tvorcovia';

  @override
  String get interestNetwork => 'Stanica/platforma';

  @override
  String get interestStudio => 'Štúdio';

  @override
  String get interestFranchise => 'Séria alebo univerzum';

  @override
  String get interestReviews => 'Recenzie';

  @override
  String get interestFriend => 'Odporúčanie od kamošov';

  @override
  String get askRecommend => 'Odporučil(a) by si to?';

  @override
  String get yes => 'Áno';

  @override
  String get maybe => 'Možno';

  @override
  String get no => 'Nie';

  @override
  String get showInfo => 'O seriáli';

  @override
  String get movieInfo => 'O filme';

  @override
  String addedByShow(Object n) {
    return 'Tento seriál si pridalo $n ľudí';
  }

  @override
  String addedByMovie(Object n) {
    return 'Tento film si pridalo $n ľudí';
  }

  @override
  String traktRating(Object rating, Object votes) {
    return 'Hodnotenie na Trakte $rating z 10, hlasov: $votes';
  }

  @override
  String get continueTracking => 'Pokračovať v sledovaní';

  @override
  String get allEpisodes => 'Všetky epizódy';

  @override
  String markedUnwatchedX(Object what) {
    return '$what: označené ako nevidené';
  }

  @override
  String markedWatchedX(Object what) {
    return '$what: označené ako videné';
  }

  @override
  String get whereWatched => 'Kde si to pozeral(a)?';

  @override
  String get whereTheater => 'V kine';

  @override
  String get whereOther => 'Inde';

  @override
  String get whereUnofficial => 'Neoficiálne';

  @override
  String get rateShow => 'Ohodnoť tento seriál';

  @override
  String get rateMovie => 'Ohodnoť tento film';

  @override
  String get showRating => 'Hodnotenie seriálu';

  @override
  String get movieRating => 'Hodnotenie filmu';

  @override
  String get noArtwork => 'Iné obrázky nie sú k dispozícii.';

  @override
  String get posterUpdated => 'Plagát je zmenený';

  @override
  String get bannerUpdated => 'Pozadie je zmenené';

  @override
  String get selected => 'Vybrané';

  @override
  String get spoilersAhead => 'Pozor, spoilery';

  @override
  String get spoilersBody =>
      'Túto epizódu ešte nemáš označenú ako videnú a v diskusii sa rozoberá všetko, čo sa v nej stane.\n\nNajprv ju označ ako videnú, alebo nazri na vlastné riziko.';

  @override
  String get notYet => 'Ešte nie';

  @override
  String get peekAnyway => 'Aj tak nazrieť';

  @override
  String get markAsWatched => 'Označiť ako videnú';

  @override
  String get watched => 'Videné';

  @override
  String get notWatched => 'Nevidené';

  @override
  String get markToRate =>
      'Označ epizódu ako videnú a potom ju ohodnoť, zareaguj a vyber si obľúbenú postavu.';

  @override
  String get watchedOn => 'Pozreté na';

  @override
  String get devicePhone => 'Telefón';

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
  String get rateGreat => 'Skvelé';

  @override
  String get rateWow => 'Wow';

  @override
  String get rateEpisode => 'Ohodnoť túto epizódu';

  @override
  String get episodeRating => 'Hodnotenie epizódy';

  @override
  String get rating => 'Hodnotenie';

  @override
  String get notRated => 'bez hodnotenia';

  @override
  String starsOf(Object n) {
    return '$n z 5 hviezdičiek';
  }

  @override
  String get howFeel => 'Ako sa ti páčila?';

  @override
  String get feelShocked => 'Šok';

  @override
  String get feelFrustrated => 'Frustrácia';

  @override
  String get feelSad => 'Smútok';

  @override
  String get feelReflective => 'Zamyslenie';

  @override
  String get feelTouched => 'Dojatie';

  @override
  String get feelAmused => 'Pobavenie';

  @override
  String get feelScared => 'Strach';

  @override
  String get feelBored => 'Nuda';

  @override
  String get feelUnderstood => 'Pochopenie';

  @override
  String get feelThrilled => 'Nadšenie';

  @override
  String get feelConfused => 'Zmätok';

  @override
  String get feelTense => 'Napätie';

  @override
  String get favoriteQ => 'Kto bol tvoj favorit?';

  @override
  String get episodeInfo => 'O epizóde';

  @override
  String get noSynopsis => 'Zatiaľ bez popisu.';

  @override
  String get pullForDiscussion => 'Potiahni hore a otvoríš diskusiu';

  @override
  String get discussionLocked => 'Diskusia je zamknutá';

  @override
  String get discussionLockedHint =>
      'Najprv dopozeraj epizódu, sú tu spoilery.';

  @override
  String get unlockDiscussion => 'Odomknúť diskusiu';

  @override
  String get discussion => 'Diskusia';

  @override
  String get write => 'Napísať';

  @override
  String get commentsFailed =>
      'Komentáre sa nepodarilo načítať. Skús to neskôr.';

  @override
  String get noEpisodeComments => 'Pri tejto epizóde zatiaľ nie sú komentáre.';

  @override
  String get commentMinWords => 'Napíš aspoň 5 slov.';

  @override
  String get commentDemo =>
      'Na komentovanie potrebuješ vlastný účet. Demo účet slúži len na poobzeranie.';

  @override
  String get commentConnectTitle => 'Pripoj Trakt a zapoj sa';

  @override
  String get commentConnectBody =>
      'Komentáre, odpovede a páči sa mi sa zverejňujú cez tvoj účet Trakt. Pripoj ho raz v Nastaveniach.';

  @override
  String get notNow => 'Teraz nie';

  @override
  String get openSettings => 'Otvoriť Nastavenia';

  @override
  String get postFailed => 'Nepodarilo sa odoslať. Skús to znova.';

  @override
  String get addComment => 'Pridať komentár';

  @override
  String replyTo(Object user) {
    return 'Odpovedať: $user';
  }

  @override
  String get commentRules =>
      'Zverejní sa na Trakte, po anglicky. Aspoň 5 slov.';

  @override
  String get commentHint => 'Čo na to hovoríš?';

  @override
  String commentReview(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n slov',
      few: '$n slová',
      one: '$n slovo',
    );
    return '$_temp0: Trakt to zverejní ako recenziu.';
  }

  @override
  String get containsSpoilers => 'Obsahuje spoilery';

  @override
  String get containsSpoilersHint => 'Ostatní ho uvidia až po ťuknutí.';

  @override
  String get posting => 'Odosiela sa…';

  @override
  String get post => 'Odoslať';

  @override
  String get fromTrakt => 'z Traktu';

  @override
  String get writeComment => 'Napísať komentár';

  @override
  String get sortBy => 'Zoradiť podľa';

  @override
  String get popular => 'Obľúbené';

  @override
  String get newest => 'Najnovšie';

  @override
  String get noComments => 'Zatiaľ žiadne komentáre.';

  @override
  String get spoilerTap => 'Spoiler · ťukni a zobrazí sa';

  @override
  String get review => 'Recenzia';

  @override
  String ratedOf(Object n) {
    return 'hodnotenie $n/10';
  }

  @override
  String get like => 'Páči sa mi';

  @override
  String get unlike => 'Už sa mi nepáči';

  @override
  String get reply => 'Odpovedať';

  @override
  String get repliesFailed => 'Odpovede sa nepodarilo načítať.';

  @override
  String repliesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n odpovedí',
      few: '$n odpovede',
      one: '$n odpoveď',
    );
    return '$_temp0';
  }

  @override
  String get traktUser => 'Používateľ Traktu';

  @override
  String get feed => 'Novinky';

  @override
  String get discover => 'Objaviť';

  @override
  String get activity => 'Aktivita';

  @override
  String get search => 'Hľadať';

  @override
  String get searchShowsMovies => 'Hľadať seriály a filmy';

  @override
  String get showsAndMovies => 'Seriály a filmy';

  @override
  String get users => 'Používatelia';

  @override
  String get groups => 'Skupiny';

  @override
  String get keepTyping => 'Píš ďalej…';

  @override
  String get sorry => 'Ľutujeme!';

  @override
  String noMatchesFor(Object query) {
    return 'Pre „$query“ sme nič nenašli';
  }

  @override
  String get noMatches => 'Nič sa nenašlo';

  @override
  String get trendingFallback => 'Titul, ktorý tento týždeň na NextCue letí.';

  @override
  String get tasteProfile => 'Tvoj vkus';

  @override
  String get tastePersonalise => 'Prispôsob si odporúčania';

  @override
  String get tasteIn30s => 'Za 30 sekúnd nám povedz, čo máš rád/rada';

  @override
  String favouritesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n obľúbených',
      few: '$n obľúbené',
      one: '$n obľúbený',
    );
    return '$_temp0';
  }

  @override
  String get topShowsForYou => 'Top seriály pre teba';

  @override
  String get moviesForYou => 'Filmy pre teba';

  @override
  String get mostAnticipated => 'Najočakávanejšie seriály';

  @override
  String get trendingMovies => 'Populárne filmy';

  @override
  String get decideForMe => 'Nevieš si vybrať? Vyberieme za teba';

  @override
  String decideCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Vyžrebuj jeden zo svojich $n seriálov',
      few: 'Vyžrebuj jeden zo svojich $n seriálov',
      one: 'Vyžrebuj svoj $n seriál',
    );
    return '$_temp0';
  }

  @override
  String get decideNeedsTwo => 'Pridaj si do zoznamu aspoň 2 seriály';

  @override
  String watchedByCount(Object n) {
    return 'Pozrelo $n ľudí';
  }

  @override
  String get browse => 'Prehľadávať';

  @override
  String get tvShows => 'Seriály';

  @override
  String get browseFailed => 'Tituly sa nepodarilo načítať.';

  @override
  String get browseEmpty => 'Teraz tu nič nie je.';

  @override
  String get decide => 'Vyber mi';

  @override
  String get decideEmpty => 'Pridaj si do zoznamu\naspoň 2 seriály.';

  @override
  String get flipAgain => 'Hodiť znova';

  @override
  String get spinAgain => 'Roztočiť znova';

  @override
  String get rollAgain => 'Losovať znova';

  @override
  String get pickIs => 'A víťazom je…';

  @override
  String get spinning => 'Točí sa…';

  @override
  String get flickWheel => 'Potiahni koleso alebo ťukni na Roztočiť';

  @override
  String get spin => 'Roztočiť';

  @override
  String showsInDrum(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n seriálov v bubne',
      few: '$n seriály v bubne',
      one: '$n seriál v bubne',
    );
    return '$_temp0';
  }

  @override
  String get rolling => 'Losuje sa…';

  @override
  String get roll => 'Losovať';

  @override
  String get flipping => 'Hádže sa…';

  @override
  String get flip => 'Hodiť mincou';

  @override
  String get tonightWatching => 'Dnes večer pozeráš';

  @override
  String get collection => 'Zbierka';

  @override
  String get noTapes => 'Zatiaľ žiadne kazety';

  @override
  String get noTapesHint => 'Sleduj seriály a filmy a police sa začnú plniť.';

  @override
  String tapesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kaziet',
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
  String get clearSelection => 'Zrušiť výber';

  @override
  String get listView => 'Zobraziť ako zoznam';

  @override
  String get tileView => 'Zobraziť ako dlaždice';

  @override
  String get noShowsYet => 'Zatiaľ žiadne seriály';

  @override
  String get noMoviesYet => 'Zatiaľ žiadne filmy';

  @override
  String get addShowsHint => 'Pridaj seriály v Objavovať a ukážu sa tu.';

  @override
  String get addMoviesHint => 'Pridaj filmy v Objavovať a ukážu sa tu.';

  @override
  String removeTitles(Object titles) {
    return 'Odstrániť $titles';
  }

  @override
  String get selectForRemoval => 'Vybrať na odstránenie';

  @override
  String watchedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n videných',
      few: '$n videné',
      one: '$n videná',
    );
    return '$_temp0';
  }

  @override
  String get next => 'Ďalej';

  @override
  String get showMyPicks => 'Ukázať moje tipy';

  @override
  String get quizGenresTitle => 'Čo rád/rada pozeráš?';

  @override
  String get quizGenresHint =>
      'Vyber si, koľko chceš. Podľa toho ti NextCue odporúča.';

  @override
  String get quizPlenty => 'To úplne stačí. Tvoj vkus už poznáme.';

  @override
  String get quizTap => 'Ťukni na titul a navrhneme ti pár podobných.';

  @override
  String quizProgress(Object percent) {
    return 'Tvoj vkus: $percent %. Pokračuj alebo kedykoľvek skonči.';
  }

  @override
  String get quizTitlesTitle => 'Vyber pár obľúbených';

  @override
  String get quizTitlesHint => 'Ťukni na seriály a filmy, ktoré sa ti páčili.';

  @override
  String get quizThreeBest => 'Najlepšie tri a viac.';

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
    return 'Podobné ako $title';
  }

  @override
  String get tasteIntro =>
      'NextCue sa učí z toho, čo máš rád/rada, hodnotíš a pozeráš. Tu to doladíš a odporúčania v Objavovať sa hneď zmenia.';

  @override
  String get tasteWeThink => 'Čo sa ti podľa nás páči';

  @override
  String get tasteGenres => 'Tvoje žánre';

  @override
  String get tasteLoved => 'Tituly, ktoré máš rád/rada';

  @override
  String get tasteLovedEmpty =>
      'Pridaj obľúbené tituly a nájdeme ďalšie podobné.';

  @override
  String get tasteNotForYou => 'Nie je pre teba';

  @override
  String get tasteNotForYouEmpty =>
      'Tituly odtiaľto a im podobné sa budú ukazovať menej.';

  @override
  String get tasteAlso => 'Učíme sa aj z tohto';

  @override
  String tasteSourceRated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n titulov s hodnotením 8 a viac',
      few: '$n tituly s hodnotením 8 a viac',
      one: '$n titul s hodnotením 8 a viac',
    );
    return '$_temp0';
  }

  @override
  String get tasteSourceWatched => 'Seriály, ktoré pozeráš najviac';

  @override
  String get tasteSourceTrakt => 'Osobné návrhy z Traktu, ak je pripojený';

  @override
  String get tasteStart => 'Na začiatok vyber nižšie pár žánrov alebo titulov.';

  @override
  String tasteLess(Object genres) {
    return 'Menej ťa baví: $genres';
  }

  @override
  String removeTitle(Object title) {
    return 'Odstrániť $title';
  }

  @override
  String get tasteAddLoved => 'Seriál alebo film, ktorý máš rád/rada';

  @override
  String get tasteAddNot => 'Seriál alebo film, ktorý nie je pre teba';

  @override
  String get guest => 'Hosť';

  @override
  String get tvTime => 'Čas pri seriáloch';

  @override
  String get episodesWatched => 'Pozreté epizódy';

  @override
  String get movieTime => 'Čas pri filmoch';

  @override
  String get moviesWatched => 'Pozreté filmy';

  @override
  String get favouritesShelf => 'Polica obľúbených';

  @override
  String get stats => 'Štatistiky';

  @override
  String get trackShowsHint => 'Sleduj seriály a uvidíš ich tu';

  @override
  String get trackMoviesHint => 'Sleduj filmy a uvidíš ich tu';

  @override
  String get edit => 'Upraviť';

  @override
  String get inviteText => 'Sleduj so mnou seriály na NextCue!';

  @override
  String get inviteCopied => 'Pozvánka je skopírovaná';

  @override
  String get helpCenter => 'Pomoc';

  @override
  String get helpText =>
      '• Ťukni na fajku pri epizóde a označíš ju ako videnú.\n• Podrž prst na seriáli alebo filme a zobrazia sa rýchle akcie.\n• Potiahni zoznam nadol a uvidíš históriu pozerania, kde sa dá všetko vrátiť.\n• Tlačidlom + v Objavovať pridáš titul do Chcem vidieť.';

  @override
  String get helpCredit => 'Údaje poskytuje TheTVDB.';

  @override
  String get gotIt => 'Rozumiem';

  @override
  String get following => 'Sleduješ';

  @override
  String get followers => 'Sledujúci';

  @override
  String get months => 'Mesiace';

  @override
  String get daysAmount => 'Dní';

  @override
  String get hours => 'Hodiny';

  @override
  String get searchFollowing => 'Hľadať medzi sledovanými';

  @override
  String get peopleYouFollow => 'Ľudia, ktorých sleduješ';

  @override
  String get followsYou => 'Sleduje ťa';

  @override
  String get follow => 'Sledovať';

  @override
  String get notifications => 'Upozornenia';

  @override
  String get editProfile => 'Upraviť profil';

  @override
  String get female => 'Žena';

  @override
  String get male => 'Muž';

  @override
  String get nonBinary => 'Nebinárne';

  @override
  String get otherGender => 'Iné';

  @override
  String get preferNotToSay => 'Nechcem uviesť';

  @override
  String get birthYear => 'Rok narodenia';

  @override
  String get gender => 'Pohlavie';

  @override
  String get personalInfo => 'Osobné údaje';

  @override
  String get onlyYouSee => 'Vidíš ich iba ty.';

  @override
  String get saving => 'Ukladá sa…';

  @override
  String get removing => 'Odstraňuje sa…';

  @override
  String get coverUpdated => 'Obálka je zmenená';

  @override
  String get demoReadOnly => 'Demo profil sa nedá upravovať.';

  @override
  String get demoReadOnlyHint =>
      'Vytvor si bezplatný účet a nastav si vlastný obrázok a obálku.';

  @override
  String get coverPhoto => 'Obálka profilu';

  @override
  String get coverSet => 'Obrázok z jedného z tvojich titulov';

  @override
  String get coverHint => 'Vyber obrázok zo svojich seriálov a filmov';

  @override
  String get searchCountries => 'Hľadať krajinu';

  @override
  String get chooseTitle => 'Vyber titul';

  @override
  String get coverNeedsTitles =>
      'Najprv pridaj seriály alebo filmy, obálky sú z ich obrázkov.';

  @override
  String get noTvdbArtwork => 'TVDB zatiaľ nemá pre tento titul obrázky.';

  @override
  String artworkN(Object n) {
    return 'Obrázok $n';
  }

  @override
  String get profilePhoto => 'Profilová fotka';

  @override
  String get yourPhoto => 'Tvoja fotka';

  @override
  String get changePicture => 'Zmeniť profilovú fotku';

  @override
  String get photoHintWeb =>
      'Vyber súbor, pretiahni ho sem alebo vlož (Ctrl+V)';

  @override
  String get photoHintPhone => 'Vyber zo svojich fotiek';

  @override
  String get pictureUpdated => 'Profilová fotka je zmenená';

  @override
  String get photosFailed => 'Fotky sa nepodarilo otvoriť.';

  @override
  String get checkingPicture => 'Kontrolujeme tvoj obrázok…';

  @override
  String get pictureRules =>
      'Môžeš použiť akýkoľvek obrázok: seba, zvieratko, postavu, plagát. Zakázané sú: nahota, sexuálny alebo drastický obsah, sebapoškodzovanie, nenávisť a extrémistické symboly.';

  @override
  String get pictureChecked =>
      'Každý obrázok pred zobrazením automaticky skontroluje Cloudflare. Neuchováva si ho.';

  @override
  String get pictureRefused => 'Obrázok neprešiel';

  @override
  String get pictureRefusedNotice =>
      'Automatická kontrola nie je dokonalá. Ak si myslíš, že sa pomýlila, môže sa na obrázok pozrieť človek.';

  @override
  String get askForReview => 'Požiadať o ručnú kontrolu';

  @override
  String get sendingForReview => 'Odosiela sa na kontrolu…';

  @override
  String get sentForReview => 'Odoslané na kontrolu';

  @override
  String get sentForReviewBody =>
      'Odoslané na kontrolu. Ak obrázok schválime, stane sa tvojou profilovou fotkou. Výsledok uvidíš pri položke Profilová fotka.';

  @override
  String get reviewPending => 'Tvoj posledný obrázok čaká na ručnú kontrolu.';

  @override
  String get reviewRejected =>
      'Tvoj obrázok skontroloval človek a neschválil ho.';

  @override
  String get dropPicture => 'Pretiahni sem obrázok\nalebo ho vlož cez Ctrl+V';

  @override
  String get noFilePicker =>
      'Tento prehliadač nevie otvoriť výber súborov. Pretiahni sem obrázok alebo ho vlož cez Ctrl+V.';

  @override
  String get chooseAnother => 'Vybrať iný';

  @override
  String get chooseFile => 'Vybrať súbor';

  @override
  String get refusedSexual =>
      'Tento obrázok je príliš odhaľujúci alebo sexuálny.';

  @override
  String get refusedGore => 'Tento obrázok je príliš drastický alebo krvavý.';

  @override
  String get refusedHate => 'Na tomto obrázku je zrejme extrémistický symbol.';

  @override
  String get refusedOther =>
      'Tento obrázok sa nedá použiť ako profilová fotka.';

  @override
  String get pictureUnreadable =>
      'Tento súbor nie je obrázok, ktorý vieme prečítať.';

  @override
  String get pictureTooLarge => 'Tento obrázok je príliš veľký.';

  @override
  String get pictureTooMany => 'Príliš veľa nových obrázkov. Skús to zajtra.';

  @override
  String get pictureCheckDown =>
      'Obrázky sa teraz nedajú skontrolovať. Skús to neskôr.';

  @override
  String get pictureGone =>
      'Tento obrázok už nie je k dispozícii. Nahraj ho znova.';

  @override
  String get profileNeedsOnline => 'Na úpravu profilu potrebuješ online účet.';

  @override
  String get nextCueUnreachable =>
      'NextCue je nedostupný. Skontroluj pripojenie.';

  @override
  String get account => 'Účet';

  @override
  String get app => 'Aplikácia';

  @override
  String get identification => 'Identifikácia';

  @override
  String get userId => 'ID používateľa';

  @override
  String get changePassword => 'Zmeniť heslo';

  @override
  String get currentPassword => 'Súčasné heslo';

  @override
  String get newPassword => 'Nové heslo';

  @override
  String get passwordChanged => 'Heslo je zmenené';

  @override
  String get connectedApps => 'Prepojené aplikácie';

  @override
  String get traktDemo =>
      'Trakt nie je v demo účte k dispozícii. Ak ho chceš pripojiť, vytvor si vlastný účet.';

  @override
  String get importFromApps => 'Import z iných aplikácií';

  @override
  String get importFromAppsHint =>
      'Prenes si históriu z TV Time, Letterboxd, IMDb a ďalších cez Trakt';

  @override
  String get traktOff => 'Trakt nie je v tejto verzii nastavený.';

  @override
  String get streamingServices => 'Streamovacie služby';

  @override
  String get myServices => 'Moje služby';

  @override
  String get pickServices => 'Vyber služby, ktoré máš';

  @override
  String get readPrivacy => 'Prečítať si o súkromí a podmienkach';

  @override
  String get privateProfile => 'Súkromný profil';

  @override
  String get privateProfileHint =>
      'Ak máš súkromný profil, žiadosti o sledovanie musíš schváliť. Tvoju aktivitu uvidia len sledujúci.';

  @override
  String get logOut => 'Odhlásiť sa';

  @override
  String get deleteAccount => 'Vymazať účet';

  @override
  String get deleteAccountQ => 'Vymazať účet?';

  @override
  String get deleteAccountBody =>
      'Natrvalo sa vymaže tvoj účet, história pozerania, zoznamy a hodnotenia na všetkých zariadeniach. Nedá sa to vrátiť.';

  @override
  String get passwordToConfirm => 'Na potvrdenie zadaj heslo';

  @override
  String get deleteFailed => 'Účet sa nepodarilo vymazať. Skús to znova.';

  @override
  String get deleteForever => 'Vymazať navždy';

  @override
  String get language => 'Jazyk';

  @override
  String get languageDevice => 'Podľa zariadenia';

  @override
  String get languageHint =>
      'Názvy zostávajú v angličtine. Popisy sú v tvojom jazyku, ak ich TheTVDB má.';

  @override
  String get commentLanguages => 'Vybrať jazyky komentárov';

  @override
  String get commentLanguagesHint =>
      'Predvolene sa komentáre zobrazujú v angličtine a v jazyku zariadenia';

  @override
  String get theme => 'Vzhľad';

  @override
  String get themeSystem => 'Podľa nastavenia zariadenia';

  @override
  String get themeLight => 'Svetlý režim';

  @override
  String get themeDark => 'Tmavý režim';

  @override
  String get accentColour => 'Farba zvýraznenia';

  @override
  String get purple => 'Fialová';

  @override
  String get red => 'Červená';

  @override
  String get blue => 'Modrá';

  @override
  String get green => 'Zelená';

  @override
  String get yellow => 'Žltá';

  @override
  String get orange => 'Oranžová';

  @override
  String get pink => 'Ružová';

  @override
  String get teal => 'Tyrkysová';

  @override
  String get recommendations => 'Odporúčania';

  @override
  String get manageDisliked => 'Spravovať neobľúbené seriály a filmy';

  @override
  String get clearCache => 'Vymazať vyrovnávaciu pamäť';

  @override
  String get cacheCleared => 'Vyrovnávacia pamäť je vymazaná';

  @override
  String get tvDataCredit => 'Údaje o seriáloch z TheTVDB';

  @override
  String get episodesToDisplay => 'Zobrazované epizódy';

  @override
  String get showingAllNetworks => 'Zobrazujú sa všetky stanice';

  @override
  String hidingNetworks(Object networks) {
    return 'Skryté: $networks';
  }

  @override
  String get hideWatched => 'Skryť videné epizódy';

  @override
  String get hideWatchedHint => 'Epizódy označené ako videné zmiznú z Čoskoro';

  @override
  String get notAvailableYet =>
      'Zatiaľ nie je k dispozícii, príde v aktualizácii';

  @override
  String get showAll => 'Zobraziť všetko';

  @override
  String get noNetworks =>
      'Zatiaľ žiadne stanice. Začni sledovať seriály a ich stanice sa tu ukážu.';

  @override
  String get networksHint =>
      'Vypni stanicu a jej epizódy sa v Čoskoro nezobrazia.';

  @override
  String get networkNothing => 'Nič sa nechystá';

  @override
  String upcomingEpisodes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nadchádzajúcich epizód',
      few: '$n nadchádzajúce epizódy',
      one: '$n nadchádzajúca epizóda',
    );
    return '$_temp0';
  }

  @override
  String get servicesFailed =>
      'Služby sa nepodarilo načítať. Ťukni a skús to znova.';

  @override
  String servicesIntro(Object country) {
    return 'Vyber služby, ktoré platíš alebo používaš. V časti Kde pozerať budú prvé. Služby v krajine: $country.';
  }

  @override
  String get notConnected => 'Nepripojené';

  @override
  String get traktPerkSync =>
      'Obojsmerná synchronizácia histórie, hodnotení a zoznamu';

  @override
  String get traktPerkDevices =>
      'Pripojíš raz, funguje na všetkých zariadeniach';

  @override
  String get traktPerkComments => 'Čítaj a píš komentáre ku každému titulu';

  @override
  String get traktPerkTaste => 'Lepšie odporúčania podľa tvojho vkusu';

  @override
  String get connectTrakt => 'Pripojiť Trakt';

  @override
  String get traktConnected => 'Trakt je pripojený.';

  @override
  String traktConnectedAs(Object name) {
    return 'Pripojený účet: $name';
  }

  @override
  String get traktYourAccount => 'tvoj účet Trakt';

  @override
  String get syncingNow => 'Synchronizuje sa…';

  @override
  String get notSyncedYet => 'Zatiaľ nesynchronizované';

  @override
  String syncedAgo(Object ago) {
    return 'Synchronizované $ago';
  }

  @override
  String get syncNow => 'Synchronizovať teraz';

  @override
  String changesWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n zmien čaká na odoslanie',
      few: '$n zmeny čakajú na odoslanie',
      one: '$n zmena čaká na odoslanie',
    );
    return '$_temp0';
  }

  @override
  String get autoSync => 'Automatická synchronizácia';

  @override
  String get autoSyncOn =>
      'Zmeny sa synchronizujú do pár sekúnd a Trakt sa kontroluje pri otvorení aplikácie a každých 15 minút';

  @override
  String get autoSyncOff =>
      'Nič sa nesynchronizuje, kým neťukneš na Synchronizovať teraz';

  @override
  String get whatToSync => 'Čo synchronizovať';

  @override
  String get syncHistory => 'Epizódy a filmy, ktoré máš pozreté';

  @override
  String get ratings => 'Hodnotenia';

  @override
  String get syncRatings => 'Tvoje hviezdičky (na Trakte 1 – 10)';

  @override
  String get watchlist => 'Zoznam na pozretie';

  @override
  String get syncWatchlist => 'Seriály a filmy na neskôr';

  @override
  String get stoppedShows => 'Nedopozerané seriály';

  @override
  String get syncStopped => 'Na Trakte ako „dropped“';

  @override
  String get syncFavourites => 'Tvoje obľúbené na Trakte';

  @override
  String get disconnectTrakt => 'Odpojiť Trakt';

  @override
  String get disconnectTraktQ => 'Odpojiť Trakt?';

  @override
  String get disconnectTraktBody =>
      'NextCue prestane používať tvoj účet Trakt na všetkých zariadeniach. História na Trakte zostane.';

  @override
  String get disconnect => 'Odpojiť';

  @override
  String get traktDisconnected => 'Trakt je odpojený.';

  @override
  String get traktLimitTitle => 'Limit aplikácií na Trakte';

  @override
  String get traktLimitBody =>
      'Tvoj účet Trakt už má pripojených toľko aplikácií, koľko dovoľuje účet zdarma, a preto Trakt nedovolil pripojiť NextCue.';

  @override
  String get traktLimitYouCan => 'NextCue pripojíš takto:';

  @override
  String get traktLimitDisconnect =>
      'Na trakt.tv odpoj aplikáciu, ktorú už nepoužívaš, a potom znova ťukni na Pripojiť Trakt.';

  @override
  String get traktLimitVip =>
      'Alebo si zaobstaraj Trakt VIP, s ktorým pripojíš viac aplikácií.';

  @override
  String get manageApps => 'Spravovať prepojené aplikácie';

  @override
  String get learnVip => 'Viac o Trakt VIP';

  @override
  String get traktSupport =>
      'Chceš NextCue bez tohto limitu? Tvoja podpora nám pomáha platiť Trakt API, vďaka čomu limit zmizne pre všetkých. Ďakujeme za podporu a pochopenie!';

  @override
  String get traktCodeExpired => 'Platnosť kódu vypršala. Skús to znova.';

  @override
  String get traktDenied => 'Prístup bol na Trakte zamietnutý.';

  @override
  String get traktConnectTitle => 'Pripojiť Trakt';

  @override
  String traktOpenAndEnter(Object url) {
    return 'Otvor $url a zadaj tento kód:';
  }

  @override
  String get traktWindowCloses => 'Toto okno sa po schválení samo zavrie.';

  @override
  String get traktCopyAndOpen => 'Skopírovať kód a otvoriť Trakt';

  @override
  String get traktFailed => 'Prihlásenie do Traktu zlyhalo.';

  @override
  String get traktCancelled => 'Prihlásenie do Traktu bolo zrušené.';

  @override
  String get traktMismatch => 'Prihlásenie do Traktu nesedí. Skús to znova.';

  @override
  String get traktNotSetUp => 'Trakt nie je nastavený.';

  @override
  String get traktConnectFirst => 'Najprv pripoj Trakt.';

  @override
  String get traktBusy => 'Trakt je vyťažený. Skús to o chvíľu.';

  @override
  String get traktExpired => 'Prihlásenie do Traktu vypršalo. Pripoj ho znova.';

  @override
  String traktHttp(Object code) {
    return 'Trakt vrátil chybu ($code).';
  }

  @override
  String get traktUnreachable => 'Trakt je teraz nedostupný. Skús to o chvíľu.';

  @override
  String get traktAccountLimit =>
      'Tvoj účet Trakt tu dosiahol svoj limit. Trakt VIP ho zvyšuje.';

  @override
  String get traktAppsLimit =>
      'Tvoj účet Trakt dosiahol limit pripojených aplikácií.';

  @override
  String get traktUnknownTitle => 'Trakt tento titul zatiaľ nepozná.';

  @override
  String get syncTooMany =>
      'Teraz je príliš veľa požiadaviek. Synchronizácia sa čoskoro zopakuje.';

  @override
  String get syncProblem =>
      'Synchronizácia narazila na problém. Zopakuje sa automaticky.';

  @override
  String get importTitle => 'Prenes si históriu pozerania';

  @override
  String get importIntro =>
      'Tri kroky, asi päť minút. Import urobí Trakt a NextCue si ho z neho prevezme.';

  @override
  String get importStep1 => 'Exportuj údaje zo starej aplikácie';

  @override
  String get importStep1Body =>
      'Väčšina aplikácií ti dovolí stiahnuť históriu ako súbor. Vyber nižšie svoju a uvidíš, kde ho nájdeš.';

  @override
  String get importStep2 => 'Importuj súbor na Trakte';

  @override
  String get importStep2Body =>
      'Prihlás sa na trakt.tv, otvor Settings, potom Data a v časti Import vyber svoju starú aplikáciu. Trakt seriály a filmy priradí za teba.';

  @override
  String get importOpenTrakt => 'Otvoriť import na Trakte';

  @override
  String get importStep3Sync => 'Synchronizuj NextCue';

  @override
  String get importStep3Connect => 'Pripoj Trakt v NextCue';

  @override
  String get importStep3SyncBody =>
      'Vráť sa sem a ťukni na Synchronizovať teraz. NextCue spojí históriu, hodnotenia a zoznam z Traktu s tým, čo tu už sleduješ. Nič sa nevymaže.';

  @override
  String get importStep3ConnectBody =>
      'Pripoj Trakt v Nastaveniach. Pri prvom pripojení sa história, hodnotenia a zoznam z Traktu spoja s tým, čo tu už sleduješ. Nič sa nevymaže.';

  @override
  String get importNote =>
      'Veľké importy môžu Traktu chvíľu trvať. Ak niečo chýba, synchronizuj neskôr znova.';

  @override
  String get importSyncing => 'Synchronizuje sa s Traktom…';

  @override
  String get importGoConnect => 'Prejsť na pripojenie Traktu';

  @override
  String get importExportData => 'Exportovať moje údaje';

  @override
  String get importSaved => 'history.csv je uložený';

  @override
  String get importApps => 'Aplikácie';

  @override
  String get importData => 'Údaje';

  @override
  String get importWord => 'Import';

  @override
  String get connected => 'Pripojené';

  @override
  String get importTvTime =>
      'Požiadaj TV Time o kópiu svojich údajov (v nastaveniach alebo na stránke podpory, „download my data“). Pošlú ti súbor e-mailom.';

  @override
  String get importLetterboxd =>
      'Settings, potom Import & Export, potom Export your data.';

  @override
  String get importImdb =>
      'Tvoje Ratings alebo Watchlist, potom menu, potom Export.';

  @override
  String get importNetflix =>
      'Account, Profile, Viewing activity, potom Download all (dole na stránke).';

  @override
  String get statEpisodeTime => 'Čas strávený pri epizódach';

  @override
  String get statEpisodes => 'Pozreté epizódy spolu';

  @override
  String statAcross(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'V $n seriáloch',
      few: 'V $n seriáloch',
      one: 'V $n seriáli',
    );
    return '$_temp0';
  }

  @override
  String get statMostWatched => 'Najpozeranejšie seriály';

  @override
  String get statShowsByStatus => 'Seriály podľa stavu';

  @override
  String get statAddedShows => 'Pridané seriály';

  @override
  String get statInLibrary => 'V tvojej knižnici';

  @override
  String get statMovieTime => 'Čas strávený pri filmoch';

  @override
  String statOfLibrary(Object n) {
    return 'Z $n v tvojej knižnici';
  }

  @override
  String get statMoviesByStatus => 'Filmy podľa stavu';

  @override
  String get statNothing => 'Zatiaľ nič nesleduješ.';

  @override
  String get advertisement => 'Reklama';

  @override
  String get sponsored => 'Sponzorované';
}
