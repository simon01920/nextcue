// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get cancel => 'Anulează';

  @override
  String get close => 'Închide';

  @override
  String get save => 'Salvează';

  @override
  String get remove => 'Elimină';

  @override
  String get undo => 'Anulează';

  @override
  String get skip => 'Sari peste';

  @override
  String get back => 'Înapoi';

  @override
  String get add => 'Adaugă';

  @override
  String get share => 'Distribuie';

  @override
  String get reload => 'Reîncarcă';

  @override
  String get loading => 'Se încarcă…';

  @override
  String get notSet => 'Nesetat';

  @override
  String get loadingFailed => 'Încărcarea a eșuat.';

  @override
  String get errorTryAgain => 'Ceva n-a mers bine. Încearcă din nou.';

  @override
  String errorWithCode(Object code) {
    return 'Nu a mers ($code). Încearcă din nou.';
  }

  @override
  String get unknown => 'Necunoscut';

  @override
  String get show => 'Serial';

  @override
  String get shows => 'Seriale';

  @override
  String get movie => 'Film';

  @override
  String get movies => 'Filme';

  @override
  String get series => 'Serial';

  @override
  String get explore => 'Explorează';

  @override
  String get profile => 'Profil';

  @override
  String get settings => 'Setări';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Parolă';

  @override
  String get username => 'Nume de utilizator';

  @override
  String get country => 'Țară';

  @override
  String get comments => 'Comentarii';

  @override
  String get privacy => 'Confidențialitate';

  @override
  String get today => 'Azi';

  @override
  String get yesterday => 'Ieri';

  @override
  String get earlier => 'Mai devreme';

  @override
  String get justNow => 'chiar acum';

  @override
  String minutesAgo(Object n) {
    return 'acum $n min';
  }

  @override
  String hoursAgo(Object n) {
    return 'acum $n h';
  }

  @override
  String daysAgo(Object n) {
    return 'acum $n z';
  }

  @override
  String monthsAgo(Object n) {
    return 'acum $n luni';
  }

  @override
  String get nowShort => 'acum';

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
    return '$n z';
  }

  @override
  String showsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de seriale',
      few: '$n seriale',
      one: '$n serial',
    );
    return '$_temp0';
  }

  @override
  String moviesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de filme',
      few: '$n filme',
      one: '$n film',
    );
    return '$_temp0';
  }

  @override
  String episodeN(Object n) {
    return 'Episodul $n';
  }

  @override
  String seasonN(Object n) {
    return 'Sezonul $n';
  }

  @override
  String seasonsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de sezoane',
      few: '$n sezoane',
      one: '$n sezon',
    );
    return '$_temp0';
  }

  @override
  String get watching => 'Urmăresc';

  @override
  String get planToWatch => 'Vreau să văd';

  @override
  String get completed => 'Terminat';

  @override
  String get stopped => 'Abandonat';

  @override
  String get notStarted => 'Neînceput';

  @override
  String get watchLater => 'Vezi mai târziu';

  @override
  String get notAdded => 'Neadăugat';

  @override
  String get newEpisode => 'Episod nou';

  @override
  String get statusEnded => 'Încheiat';

  @override
  String get statusContinuing => 'În difuzare';

  @override
  String get statusUpcoming => 'În curând';

  @override
  String get statusReleased => 'Lansat';

  @override
  String get statusAnnounced => 'Anunțat';

  @override
  String get statusInProduction => 'În producție';

  @override
  String get statusCancelled => 'Anulat';

  @override
  String get genreAction => 'Acțiune';

  @override
  String get genreAdventure => 'Aventură';

  @override
  String get genreAnimation => 'Animație';

  @override
  String get genreAnime => 'Anime';

  @override
  String get genreChildren => 'Copii';

  @override
  String get genreComedy => 'Comedie';

  @override
  String get genreCrime => 'Polițist';

  @override
  String get genreDocumentary => 'Documentar';

  @override
  String get genreDrama => 'Dramă';

  @override
  String get genreFamily => 'Familie';

  @override
  String get genreFantasy => 'Fantasy';

  @override
  String get genreFood => 'Gastronomie';

  @override
  String get genreGameShow => 'Concurs';

  @override
  String get genreHistory => 'Istorie';

  @override
  String get genreHorror => 'Horror';

  @override
  String get genreMartialArts => 'Arte marțiale';

  @override
  String get genreMiniSeries => 'Miniserie';

  @override
  String get genreMusic => 'Muzică';

  @override
  String get genreMusical => 'Musical';

  @override
  String get genreMystery => 'Mister';

  @override
  String get genreNews => 'Știri';

  @override
  String get genrePsychological => 'Psihologic';

  @override
  String get genreReality => 'Reality show';

  @override
  String get genreRomance => 'Dragoste';

  @override
  String get genreSciFi => 'SF';

  @override
  String get genreSliceOfLife => 'Viața de zi cu zi';

  @override
  String get genreSoap => 'Telenovelă';

  @override
  String get genreSport => 'Sport';

  @override
  String get genreSupernatural => 'Supranatural';

  @override
  String get genreSuspense => 'Suspans';

  @override
  String get genreTalkShow => 'Talk-show';

  @override
  String get genreThriller => 'Thriller';

  @override
  String get genreTravel => 'Călătorii';

  @override
  String get genreWar => 'Război';

  @override
  String get genreWestern => 'Western';

  @override
  String get introTitle1a => 'Urmărește mai bine.';

  @override
  String get introTitle1b => 'Știi ce urmează.';

  @override
  String get introBody1 =>
      'NextCue e casa serialelor și filmelor tale. Știi mereu exact ce episod urmează.';

  @override
  String get introTitle2a => 'Glisează. Văzut.';

  @override
  String get introTitle2b => 'Gata.';

  @override
  String get introBody2 =>
      'O glisare marchează episodul ca văzut, una înapoi anulează. Să fii la zi n-a fost niciodată mai rapid.';

  @override
  String get introTitle3a => 'Nu te hotărăști?';

  @override
  String get introTitle3b => 'Învârte roata.';

  @override
  String get introBody3 =>
      'Lasă roata sau o monedă să aleagă din lista ta ce vezi diseară, ca să-ți petreci seara privind, nu căutând.';

  @override
  String get introTitle4a => 'Raftul tău.';

  @override
  String get introTitle4b => 'Statisticile tale.';

  @override
  String get introBody4 =>
      'Titlurile terminate se aliniază pe un raft de colecție, iar fiecare episod văzut îți construiește statisticile și graficele.';

  @override
  String get introContinue => 'Continuă';

  @override
  String get introJoin => 'Alătură-te';

  @override
  String introLegal(Object terms, Object privacy) {
    return 'Dacă mergi mai departe, accepți documentele: $terms și $privacy.';
  }

  @override
  String get introTerms => 'Termeni';

  @override
  String get introPrivacy => 'Politica de confidențialitate';

  @override
  String get tagline => 'Urmărește fiecare serial. Nu pierde nimic.';

  @override
  String get displayName => 'Nume afișat';

  @override
  String get logIn => 'Conectează-te';

  @override
  String get register => 'Înregistrează-te';

  @override
  String get createAccount => 'Creează cont';

  @override
  String get continueWithApple => 'Continuă cu Apple';

  @override
  String get continueWithGoogle => 'Continuă cu Google';

  @override
  String get forgotPassword => 'Ai uitat parola?';

  @override
  String get enterEmailFirst =>
      'Scrie-ți e-mailul mai sus, apoi atinge din nou.';

  @override
  String resetLinkSent(Object email) {
    return 'Dacă există un cont pentru $email, linkul de resetare e pe drum.';
  }

  @override
  String get haveAccount => 'Ai deja cont?';

  @override
  String get noAccount => 'Nu ai cont?';

  @override
  String get tryDemo => 'Încearcă demo';

  @override
  String get tryDemoHint => 'Cont pregătit, cu seriale de explorat';

  @override
  String get hidePassword => 'Ascunde parola';

  @override
  String get showPassword => 'Arată parola';

  @override
  String get ruleLength => 'Cel puțin 8 caractere';

  @override
  String get ruleUpper => 'O literă mare';

  @override
  String get ruleLower => 'O literă mică';

  @override
  String get ruleNumber => 'O cifră';

  @override
  String get ruleNoName => 'Nicio parte din numele sau e-mailul tău';

  @override
  String passwordNeeds(Object rules) {
    return 'Parola are nevoie de: $rules.';
  }

  @override
  String get authNeedsOnline => 'Pentru asta ai nevoie de un cont online.';

  @override
  String get authCancelled => 'Conectare anulată.';

  @override
  String get authInvalidEmail => 'Scrie o adresă de e-mail validă.';

  @override
  String get authShortPassword =>
      'Parola trebuie să aibă cel puțin 6 caractere.';

  @override
  String get authEmailTaken => 'Există deja un cont cu acest e-mail.';

  @override
  String get authNoAccount =>
      'Nu există cont pentru acest e-mail. Mai întâi înregistrează-te.';

  @override
  String get authWrongPassword => 'Parolă greșită.';

  @override
  String get authNotSignedIn => 'Nu ești conectat.';

  @override
  String get authGoogleFailed =>
      'Conectarea cu Google a eșuat. Încearcă din nou.';

  @override
  String get authNotAllowedHere =>
      'Conectarea nu e permisă de la această adresă.';

  @override
  String get authWeakPassword => 'Parola e prea slabă.';

  @override
  String get authLinkUsed =>
      'Linkul a expirat sau a fost deja folosit. Cere un e-mail nou.';

  @override
  String get authLoginAgain =>
      'Din motive de siguranță, deconectează-te, conectează-te din nou și reîncearcă.';

  @override
  String get authEmailSentRecently =>
      'Ți-am trimis recent un e-mail. Verifică-ți căsuța sau așteaptă un minut.';

  @override
  String get authWrongLogin => 'E-mail sau parolă greșită.';

  @override
  String get authDisabled => 'Acest cont a fost dezactivat.';

  @override
  String get authTooManyTries =>
      'Prea multe încercări. Așteaptă puțin și încearcă din nou.';

  @override
  String get authNoConnection =>
      'Fără conexiune. Verifică rețeaua și încearcă din nou.';

  @override
  String get authMethodOff =>
      'Această metodă de conectare nu e încă activată în aplicație.';

  @override
  String get authUsePassword =>
      'Acest e-mail are deja un cont. Conectează-te cu parola.';

  @override
  String get authAllowPopups =>
      'Permite ferestrele pop-up pe acest site, apoi încearcă din nou.';

  @override
  String get authEmailConfirmed =>
      'E-mail confirmat. Conectează-te ca să continui.';

  @override
  String get authNameLength => 'Numele poate avea între 1 și 40 de caractere.';

  @override
  String get authSessionExpired =>
      'Sesiunea ta a expirat. Conectează-te din nou.';

  @override
  String get emailNotSent => 'E-mailul nu a putut fi trimis. Încearcă din nou.';

  @override
  String get codeNotSent => 'Codul nu a putut fi trimis.';

  @override
  String get codeNotChecked =>
      'Codul nu a putut fi verificat. Încearcă din nou.';

  @override
  String codeWait(Object seconds) {
    return 'Așteaptă $seconds s înainte să ceri alt cod.';
  }

  @override
  String get codeTooManyToday =>
      'Prea multe coduri cerute azi. Încearcă mâine.';

  @override
  String get codeAskFirst => 'Mai întâi cere un cod nou.';

  @override
  String get codeExpiredAsk => 'Codul a expirat. Cere unul nou.';

  @override
  String get codeTooManyTries =>
      'Prea multe încercări greșite. Cere un cod nou.';

  @override
  String codeWrong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Codul nu e corect. Au mai rămas $n de încercări.',
      few: 'Codul nu e corect. Au mai rămas $n încercări.',
      one: 'Codul nu e corect. A mai rămas $n încercare.',
    );
    return '$_temp0';
  }

  @override
  String get verifyTitle => 'Confirmă-ți e-mailul';

  @override
  String get verifySixDigits => 'Scrie toate cele 6 cifre ale codului.';

  @override
  String get verifyYourAddress => 'adresa ta';

  @override
  String verifyCodeResent(Object email) {
    return 'Am trimis un cod nou la $email.';
  }

  @override
  String verifyLinkResent(Object email, Object button) {
    return 'Am trimis un link de confirmare la $email. Deschide-l, apoi atinge „$button”.';
  }

  @override
  String verifyLinkIntro(Object email) {
    return 'Am trimis un link de confirmare la $email. Deschide-l pe acest dispozitiv, apoi revino aici. Dacă nu îl vezi, verifică în spam.';
  }

  @override
  String verifyCodeIntro(Object email) {
    return 'Am trimis un cod de 6 cifre la $email. Scrie-l mai jos. Dacă nu îl vezi, verifică în spam.';
  }

  @override
  String get verifyOpenedLink => 'Am deschis linkul';

  @override
  String get verifyNotYet =>
      'Neconfirmat încă. Mai întâi deschide linkul din e-mail.';

  @override
  String get confirm => 'Confirmă';

  @override
  String verifySendAgainIn(Object seconds) {
    return 'Retrimite în $seconds s';
  }

  @override
  String get verifySendAgain => 'Retrimite e-mailul';

  @override
  String get verifyOtherAccount => 'Folosește alt cont';

  @override
  String get watchList => 'Lista mea';

  @override
  String get upcoming => 'În curând';

  @override
  String get watchlistEmpty => 'Lista ta e goală!';

  @override
  String get watchlistEmptyHint => 'Adaugă serialele pe care vrei să le vezi.';

  @override
  String get browseAllShows => 'Răsfoiește toate serialele';

  @override
  String get browseAllMovies => 'Răsfoiește toate filmele';

  @override
  String get continueWatching => 'Continuă vizionarea';

  @override
  String get staleShows => 'Nevăzute de ceva timp';

  @override
  String get allFiltered => 'Filtrul a ascuns tot';

  @override
  String get allFilteredHint =>
      'Schimbă filtrul de posturi din Setări > În curând.';

  @override
  String get filterNetworks => 'Filtrează posturile';

  @override
  String get nothingUpcoming => 'Nimic în curând, deocamdată!';

  @override
  String get nothingUpcomingHint =>
      'Aici apar episoadele serialelor pe care le urmărești.';

  @override
  String get thisWeek => 'Săptămâna asta';

  @override
  String get later => 'Mai târziu';

  @override
  String get scrollUpForHistory => 'Derulează în sus pentru ce ai văzut recent';

  @override
  String get nothingAiring => 'Nimic în această zi.';

  @override
  String caughtUpCount(Object n) {
    return 'La zi ($n)';
  }

  @override
  String get allCaughtUp => 'La zi';

  @override
  String unwatchedSnack(Object title, Object episode) {
    return '$title $episode: marcat ca nevăzut';
  }

  @override
  String watchedSnack(Object title, Object episode) {
    return '$title $episode: marcat ca văzut';
  }

  @override
  String get latest => 'Cel mai nou';

  @override
  String get days => 'Zile';

  @override
  String get unwatch => 'Nevăzut';

  @override
  String get upcomingMoviesEmpty => 'Niciun film în curând!';

  @override
  String get upcomingMoviesHint => 'Adaugă filmele pe care vrei să le vezi.';

  @override
  String get watchNext => 'Urmează';

  @override
  String get watchHistory => 'Istoric';

  @override
  String get historyEmpty =>
      'Încă n-ai văzut nimic.\nEpisoadele bifate apar aici, ca să poți corecta greșelile.';

  @override
  String historyLast(Object n) {
    return 'Ultimele episoade: $n';
  }

  @override
  String get historyAll => 'Asta e tot ce ai văzut';

  @override
  String historySeeAll(Object n) {
    return 'Tot istoricul ($n)';
  }

  @override
  String watchedAgo(Object ago) {
    return 'Văzut $ago';
  }

  @override
  String get markNotWatched => 'Marchează ca nevăzut';

  @override
  String get markedNotWatched => 'Marcat ca nevăzut';

  @override
  String markEpisodeWatched(Object episode) {
    return 'Marchează $episode ca văzut';
  }

  @override
  String get unwatchLast => 'Anulează ultimul episod';

  @override
  String markAllWatched(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Marchează toate cele $n de episoade ca văzute',
      few: 'Marchează toate cele $n episoade ca văzute',
      one: 'Marchează $n episod ca văzut',
    );
    return '$_temp0';
  }

  @override
  String get clearHistoryOfTitle => 'Șterge istoricul acestui titlu';

  @override
  String get addFavourite => 'Adaugă la favorite';

  @override
  String get removeFavourite => 'Elimină de la favorite';

  @override
  String shelfFull(Object n) {
    return 'Raftul de favorite e plin ($n). Mai întâi ia ceva de pe el.';
  }

  @override
  String get openDetails => 'Deschide detaliile';

  @override
  String get removeFromLists => 'Elimină din listele mele';

  @override
  String episodesOf(Object watched, Object total) {
    return '$watched din $total episoade';
  }

  @override
  String episodesWatchedOf(Object watched, Object total) {
    return 'Episoade văzute: $watched din $total';
  }

  @override
  String get status => 'Stare';

  @override
  String removedFromLists(Object title) {
    return '$title: eliminat din listele tale';
  }

  @override
  String addedToPlan(Object title) {
    return '$title: adăugat la Vreau să văd';
  }

  @override
  String get removeShowQ => 'Elimini acest serial?';

  @override
  String get removeMovieQ => 'Elimini acest film?';

  @override
  String removeManyQ(Object titles) {
    return 'Elimini $titles?';
  }

  @override
  String removeSure(Object titles) {
    return 'Sigur vrei să elimini $titles din biblioteca ta?';
  }

  @override
  String removeKeepQ(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ai văzut $n de episoade.',
      few: 'Ai văzut $n episoade.',
      one: 'Ai văzut $n episod.',
    );
    return '$_temp0 Le păstrezi în istoric și statistici sau le ștergi și pe ele?';
  }

  @override
  String get keepHistory => 'Păstrează istoricul';

  @override
  String get deleteEpisodes => 'Șterge episoadele';

  @override
  String removedTitles(Object titles) {
    return 'Eliminat: $titles';
  }

  @override
  String removedTitlesHistory(Object titles) {
    return 'Eliminat împreună cu episoadele văzute: $titles';
  }

  @override
  String get upNext => 'Urmează';

  @override
  String episodeMarkedWatched(Object episode) {
    return '$episode: marcat ca văzut';
  }

  @override
  String get markWatched => 'Marchează ca văzut';

  @override
  String get markedWatched => 'Marcat ca văzut';

  @override
  String get watchedRewind => 'Văzut. Nu uita să derulezi banda.';

  @override
  String get tape => 'Casetă';

  @override
  String get tapeHint => 'Atinge de două ori ca s-o privești';

  @override
  String get tapeTurnHint => 'Casetă. Trage într-o parte ca s-o întorci.';

  @override
  String get tapeTurned => 'Întoarsă';

  @override
  String get tapeFront => 'Fața';

  @override
  String get tapeSpine => 'Cotorul';

  @override
  String get tapeOpenSide => 'Partea deschisă, eticheta casetei';

  @override
  String get tapeBack => 'Spatele';

  @override
  String tapeDegrees(Object n) {
    return '$n grade';
  }

  @override
  String tapeNext(Object episode) {
    return 'urmează $episode';
  }

  @override
  String get favourites => 'Favorite';

  @override
  String get favouritesEmpty =>
      'Atinge inima unui serial sau film ca să-i pui caseta pe raft.';

  @override
  String get about => 'Despre';

  @override
  String get episodes => 'Episoade';

  @override
  String get more => 'Mai mult';

  @override
  String get startWatching => 'Începe să urmărești';

  @override
  String get customize => 'Personalizează';

  @override
  String get takeOffShelf => 'Ia de pe raft';

  @override
  String get addToShelf => 'Pune pe raftul de favorite';

  @override
  String get stopWatching => 'Nu mai urmări';

  @override
  String get removeShow => 'Elimină serialul';

  @override
  String get removeMovie => 'Elimină filmul';

  @override
  String shareTitle(Object title) {
    return '$title: îl urmăresc pe NextCue';
  }

  @override
  String get copied => 'Copiat';

  @override
  String get changePoster => 'Schimbă posterul';

  @override
  String get changeBanner => 'Schimbă bannerul';

  @override
  String get cast => 'Distribuție';

  @override
  String get peopleAlsoWatched => 'Alții au văzut și';

  @override
  String get whereToWatch => 'Unde se vede';

  @override
  String get lookingUp => 'Căutăm…';

  @override
  String get offersFailed => 'Nu se poate verifica acum. Încearcă mai târziu.';

  @override
  String notOnJustWatch(Object country) {
    return 'Nu apare pe JustWatch pentru $country';
  }

  @override
  String get dataFromJustWatch => 'Date de la JustWatch';

  @override
  String get offerStream => 'Streaming';

  @override
  String get offerFree => 'Gratuit';

  @override
  String get offerRent => 'Închiriază';

  @override
  String get offerBuy => 'Cumpără';

  @override
  String get offerYours => 'Al tău';

  @override
  String get offerYourService => 'serviciul tău';

  @override
  String get askInterestShow =>
      'Ce te interesează cel mai mult la acest serial?';

  @override
  String get askInterestMovie =>
      'Ce te interesează cel mai mult la acest film?';

  @override
  String get pickAny => 'Alege oricâte';

  @override
  String get interestCast => 'Distribuția';

  @override
  String get interestPremise => 'Ideea';

  @override
  String get interestCreators => 'Creatorii';

  @override
  String get interestNetwork => 'Postul/platforma';

  @override
  String get interestStudio => 'Studioul';

  @override
  String get interestFranchise => 'Seria sau universul';

  @override
  String get interestReviews => 'Recenziile';

  @override
  String get interestFriend => 'Mi l-a recomandat un prieten';

  @override
  String get askRecommend => 'L-ai recomanda?';

  @override
  String get yes => 'Da';

  @override
  String get maybe => 'Poate';

  @override
  String get no => 'Nu';

  @override
  String get showInfo => 'Despre serial';

  @override
  String get movieInfo => 'Despre film';

  @override
  String addedByShow(Object n) {
    return '$n persoane au adăugat acest serial';
  }

  @override
  String addedByMovie(Object n) {
    return '$n persoane au adăugat acest film';
  }

  @override
  String traktRating(Object rating, Object votes) {
    return 'Nota pe Trakt: $rating din 10, voturi: $votes';
  }

  @override
  String get continueTracking => 'Continuă să urmărești';

  @override
  String get allEpisodes => 'Toate episoadele';

  @override
  String markedUnwatchedX(Object what) {
    return '$what: marcat ca nevăzut';
  }

  @override
  String markedWatchedX(Object what) {
    return '$what: marcat ca văzut';
  }

  @override
  String get whereWatched => 'Unde l-ai văzut?';

  @override
  String get whereTheater => 'Cinema';

  @override
  String get whereOther => 'Altundeva';

  @override
  String get whereUnofficial => 'Neoficial';

  @override
  String get rateShow => 'Notează acest serial';

  @override
  String get rateMovie => 'Notează acest film';

  @override
  String get showRating => 'Nota serialului';

  @override
  String get movieRating => 'Nota filmului';

  @override
  String get noArtwork => 'Nu există alte imagini.';

  @override
  String get posterUpdated => 'Poster schimbat';

  @override
  String get bannerUpdated => 'Banner schimbat';

  @override
  String get selected => 'Aleasă';

  @override
  String get spoilersAhead => 'Atenție, spoilere';

  @override
  String get spoilersBody =>
      'Încă n-ai marcat acest episod ca văzut, iar în discuție se vorbește despre tot ce se întâmplă în el.\n\nMarchează-l mai întâi ca văzut sau aruncă o privire pe riscul tău.';

  @override
  String get notYet => 'Încă nu';

  @override
  String get peekAnyway => 'Aruncă o privire';

  @override
  String get markAsWatched => 'Marchează ca văzut';

  @override
  String get watched => 'Văzut';

  @override
  String get notWatched => 'Nevăzut';

  @override
  String get markToRate =>
      'Marchează episodul ca văzut ca să-i dai notă, să reacționezi și să-ți alegi favoritul.';

  @override
  String get watchedOn => 'Văzut pe';

  @override
  String get devicePhone => 'Telefon';

  @override
  String get deviceTablet => 'Tabletă';

  @override
  String get deviceLaptop => 'Laptop';

  @override
  String get rateBad => 'Slab';

  @override
  String get rateOk => 'OK';

  @override
  String get rateGood => 'Bun';

  @override
  String get rateGreat => 'Grozav';

  @override
  String get rateWow => 'Uau';

  @override
  String get rateEpisode => 'Notează acest episod';

  @override
  String get episodeRating => 'Nota episodului';

  @override
  String get rating => 'Notă';

  @override
  String get notRated => 'fără notă';

  @override
  String starsOf(Object n) {
    return '$n din 5 stele';
  }

  @override
  String get howFeel => 'Cum te-ai simțit?';

  @override
  String get feelShocked => 'Șoc';

  @override
  String get feelFrustrated => 'Frustrare';

  @override
  String get feelSad => 'Tristețe';

  @override
  String get feelReflective => 'Gânditor';

  @override
  String get feelTouched => 'Emoție';

  @override
  String get feelAmused => 'Amuzament';

  @override
  String get feelScared => 'Teamă';

  @override
  String get feelBored => 'Plictiseală';

  @override
  String get feelUnderstood => 'Înțelegere';

  @override
  String get feelThrilled => 'Entuziasm';

  @override
  String get feelConfused => 'Confuzie';

  @override
  String get feelTense => 'Tensiune';

  @override
  String get favoriteQ => 'Cine a fost favoritul tău?';

  @override
  String get episodeInfo => 'Despre episod';

  @override
  String get noSynopsis => 'Încă fără descriere.';

  @override
  String get pullForDiscussion => 'Trage în sus pentru discuție';

  @override
  String get discussionLocked => 'Discuție blocată';

  @override
  String get discussionLockedHint =>
      'Mai întâi termină episodul, aici sunt spoilere.';

  @override
  String get unlockDiscussion => 'Deblochează discuția';

  @override
  String get discussion => 'Discuție';

  @override
  String get write => 'Scrie';

  @override
  String get commentsFailed =>
      'Comentariile nu s-au putut încărca. Încearcă mai târziu.';

  @override
  String get noEpisodeComments => 'Încă nu sunt comentarii la acest episod.';

  @override
  String get commentMinWords => 'Scrie cel puțin 5 cuvinte.';

  @override
  String get commentDemo =>
      'Ca să comentezi ai nevoie de propriul cont. Contul demo e doar pentru o primă privire.';

  @override
  String get commentConnectTitle => 'Conectează Trakt ca să participi';

  @override
  String get commentConnectBody =>
      'Comentariile, răspunsurile și aprecierile se publică prin contul tău Trakt. Conectează-l o dată din Setări.';

  @override
  String get notNow => 'Nu acum';

  @override
  String get openSettings => 'Deschide Setări';

  @override
  String get postFailed => 'Nu s-a putut publica. Încearcă din nou.';

  @override
  String get addComment => 'Adaugă un comentariu';

  @override
  String replyTo(Object user) {
    return 'Răspunde lui $user';
  }

  @override
  String get commentRules => 'Apare pe Trakt, în engleză. Cel puțin 5 cuvinte.';

  @override
  String get commentHint => 'Ce părere ai?';

  @override
  String commentReview(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de cuvinte',
      few: '$n cuvinte',
      one: '$n cuvânt',
    );
    return '$_temp0: Trakt îl va publica drept recenzie.';
  }

  @override
  String get containsSpoilers => 'Conține spoilere';

  @override
  String get containsSpoilersHint => 'Ceilalți îl văd ascuns până îl ating.';

  @override
  String get posting => 'Se publică…';

  @override
  String get post => 'Publică';

  @override
  String get fromTrakt => 'de pe Trakt';

  @override
  String get writeComment => 'Scrie un comentariu';

  @override
  String get sortBy => 'Sortează după';

  @override
  String get popular => 'Populare';

  @override
  String get newest => 'Recente';

  @override
  String get noComments => 'Încă nu sunt comentarii.';

  @override
  String get spoilerTap => 'Spoiler · atinge ca să vezi';

  @override
  String get review => 'Recenzie';

  @override
  String ratedOf(Object n) {
    return 'nota $n/10';
  }

  @override
  String get like => 'Îmi place';

  @override
  String get unlike => 'Nu-mi mai place';

  @override
  String get reply => 'Răspunde';

  @override
  String get repliesFailed => 'Răspunsurile nu s-au putut încărca.';

  @override
  String repliesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de răspunsuri',
      few: '$n răspunsuri',
      one: '$n răspuns',
    );
    return '$_temp0';
  }

  @override
  String get traktUser => 'Utilizator Trakt';

  @override
  String get feed => 'Noutăți';

  @override
  String get discover => 'Descoperă';

  @override
  String get activity => 'Activitate';

  @override
  String get search => 'Caută';

  @override
  String get searchShowsMovies => 'Caută seriale și filme';

  @override
  String get showsAndMovies => 'Seriale și filme';

  @override
  String get users => 'Utilizatori';

  @override
  String get groups => 'Grupuri';

  @override
  String get keepTyping => 'Continuă să scrii…';

  @override
  String get sorry => 'Ne pare rău!';

  @override
  String noMatchesFor(Object query) {
    return 'N-am găsit nimic pentru „$query”';
  }

  @override
  String get noMatches => 'Niciun rezultat';

  @override
  String get trendingFallback => 'Un titlu la modă pe NextCue săptămâna asta.';

  @override
  String get tasteProfile => 'Gusturile tale';

  @override
  String get tastePersonalise => 'Personalizează-ți recomandările';

  @override
  String get tasteIn30s => 'Spune-ne în 30 de secunde ce îți place';

  @override
  String favouritesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de favorite',
      few: '$n favorite',
      one: '$n favorit',
    );
    return '$_temp0';
  }

  @override
  String get topShowsForYou => 'Cele mai bune seriale pentru tine';

  @override
  String get moviesForYou => 'Filme pentru tine';

  @override
  String get mostAnticipated => 'Cele mai așteptate seriale';

  @override
  String get trendingMovies => 'Filme la modă';

  @override
  String get decideForMe => 'Nu te hotărăști? Alegem noi';

  @override
  String decideCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Trage la sorți unul dintre cele $n de seriale',
      few: 'Trage la sorți unul dintre cele $n seriale',
      one: 'Trage la sorți serialul tău ($n)',
    );
    return '$_temp0';
  }

  @override
  String get decideNeedsTwo => 'Adaugă cel puțin 2 seriale în lista ta';

  @override
  String watchedByCount(Object n) {
    return 'Văzut de $n persoane';
  }

  @override
  String get browse => 'Răsfoiește';

  @override
  String get tvShows => 'Seriale';

  @override
  String get browseFailed => 'Titlurile nu s-au putut încărca.';

  @override
  String get browseEmpty => 'Acum nu e nimic aici.';

  @override
  String get decide => 'Alege';

  @override
  String get decideEmpty => 'Adaugă cel puțin 2 seriale\nîn lista ta.';

  @override
  String get flipAgain => 'Aruncă din nou';

  @override
  String get spinAgain => 'Învârte din nou';

  @override
  String get rollAgain => 'Trage din nou';

  @override
  String get pickIs => 'Și alegerea e…';

  @override
  String get spinning => 'Se învârte…';

  @override
  String get flickWheel => 'Împinge roata sau atinge Învârte';

  @override
  String get spin => 'Învârte';

  @override
  String showsInDrum(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de seriale în tambur',
      few: '$n seriale în tambur',
      one: '$n serial în tambur',
    );
    return '$_temp0';
  }

  @override
  String get rolling => 'Se trage la sorți…';

  @override
  String get roll => 'Trage la sorți';

  @override
  String get flipping => 'Se aruncă…';

  @override
  String get flip => 'Aruncă moneda';

  @override
  String get tonightWatching => 'Diseară vezi';

  @override
  String get collection => 'Colecție';

  @override
  String get noTapes => 'Încă nicio casetă';

  @override
  String get noTapesHint =>
      'Urmărește seriale și filme ca să-ți umpli rafturile.';

  @override
  String tapesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de casete',
      few: '$n casete',
      one: '$n casetă',
    );
    return '$_temp0';
  }

  @override
  String shelfRange(Object from, Object to, Object total) {
    return '$from–$to din $total';
  }

  @override
  String selectedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n selectate',
      few: '$n selectate',
      one: '$n selectat',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Șterge selecția';

  @override
  String get listView => 'Vedere listă';

  @override
  String get tileView => 'Vedere grilă';

  @override
  String get noShowsYet => 'Încă niciun serial';

  @override
  String get noMoviesYet => 'Încă niciun film';

  @override
  String get addShowsHint =>
      'Adaugă seriale din Explorează și vor apărea aici.';

  @override
  String get addMoviesHint => 'Adaugă filme din Explorează și vor apărea aici.';

  @override
  String removeTitles(Object titles) {
    return 'Elimină $titles';
  }

  @override
  String get selectForRemoval => 'Selectează pentru eliminare';

  @override
  String watchedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n văzute',
      few: '$n văzute',
      one: '$n văzut',
    );
    return '$_temp0';
  }

  @override
  String get next => 'Înainte';

  @override
  String get showMyPicks => 'Arată-mi recomandările';

  @override
  String get quizGenresTitle => 'Ce îți place să vezi?';

  @override
  String get quizGenresHint =>
      'Alege oricâte vrei. Așa știe NextCue ce să-ți recomande.';

  @override
  String get quizPlenty => 'E destul. Ți-am prins gusturile.';

  @override
  String get quizTap => 'Atinge un titlu și îți sugerăm câteva asemănătoare.';

  @override
  String quizProgress(Object percent) {
    return 'Profilul gusturilor: $percent%. Continuă sau oprește-te oricând.';
  }

  @override
  String get quizTitlesTitle => 'Alege câteva preferate';

  @override
  String get quizTitlesHint => 'Atinge serialele și filmele care ți-au plăcut.';

  @override
  String get quizThreeBest => 'Cel mai bine trei sau mai multe.';

  @override
  String quizPicked(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n alese.',
      few: '$n alese.',
      one: '$n ales.',
    );
    return '$_temp0';
  }

  @override
  String likeTitle(Object title) {
    return 'Ca $title';
  }

  @override
  String get tasteIntro =>
      'NextCue învață din ce îți place, ce notezi și ce vezi. Ajustează aici; recomandările din Explorează se schimbă imediat.';

  @override
  String get tasteWeThink => 'Ce credem că îți place';

  @override
  String get tasteGenres => 'Genurile tale';

  @override
  String get tasteLoved => 'Titlurile preferate';

  @override
  String get tasteLovedEmpty =>
      'Adaugă titluri preferate și găsim altele asemănătoare.';

  @override
  String get tasteNotForYou => 'Nu e pentru tine';

  @override
  String get tasteNotForYouEmpty =>
      'Titlurile de aici și cele asemănătoare apar mai rar.';

  @override
  String get tasteAlso => 'Învățăm și din';

  @override
  String tasteSourceRated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de titluri cu nota 8 sau mai mare',
      few: '$n titluri cu nota 8 sau mai mare',
      one: '$n titlu cu nota 8 sau mai mare',
    );
    return '$_temp0';
  }

  @override
  String get tasteSourceWatched => 'Serialele pe care le vezi cel mai des';

  @override
  String get tasteSourceTrakt =>
      'Sugestiile personale de la Trakt, când e conectat';

  @override
  String get tasteStart =>
      'Alege mai jos câteva genuri sau titluri ca să începi.';

  @override
  String tasteLess(Object genres) {
    return 'Îți plac mai puțin: $genres';
  }

  @override
  String removeTitle(Object title) {
    return 'Elimină $title';
  }

  @override
  String get tasteAddLoved => 'Un serial sau film care îți place mult';

  @override
  String get tasteAddNot => 'Un serial sau film care nu e pentru tine';

  @override
  String get guest => 'Oaspete';

  @override
  String get tvTime => 'Timp cu seriale';

  @override
  String get episodesWatched => 'Episoade văzute';

  @override
  String get movieTime => 'Timp cu filme';

  @override
  String get moviesWatched => 'Filme văzute';

  @override
  String get favouritesShelf => 'Raftul de favorite';

  @override
  String get stats => 'Statistici';

  @override
  String get trackShowsHint => 'Urmărește seriale ca să le vezi aici';

  @override
  String get trackMoviesHint => 'Urmărește filme ca să le vezi aici';

  @override
  String get edit => 'Editează';

  @override
  String get inviteText => 'Urmărește seriale cu mine pe NextCue!';

  @override
  String get inviteCopied => 'Invitație copiată';

  @override
  String get helpCenter => 'Ajutor';

  @override
  String get helpText =>
      '• Atinge bifa de lângă un episod ca să-l marchezi ca văzut.\n• Ține apăsat pe un serial sau film pentru acțiuni rapide.\n• Trage lista în jos ca să vezi istoricul și să corectezi greșelile.\n• Butonul + din Explorează adaugă un titlu la Vreau să văd.';

  @override
  String get helpCredit => 'Date oferite de TheTVDB.';

  @override
  String get gotIt => 'Am înțeles';

  @override
  String get following => 'Urmărești';

  @override
  String get followers => 'Urmăritori';

  @override
  String get months => 'Luni';

  @override
  String get daysAmount => 'Zile';

  @override
  String get hours => 'Ore';

  @override
  String get searchFollowing => 'Caută printre cei urmăriți';

  @override
  String get peopleYouFollow => 'Persoane pe care le urmărești';

  @override
  String get followsYou => 'Te urmărește';

  @override
  String get follow => 'Urmărește';

  @override
  String get notifications => 'Notificări';

  @override
  String get editProfile => 'Editează profilul';

  @override
  String get female => 'Femeie';

  @override
  String get male => 'Bărbat';

  @override
  String get nonBinary => 'Non-binar';

  @override
  String get otherGender => 'Altul';

  @override
  String get preferNotToSay => 'Prefer să nu spun';

  @override
  String get birthYear => 'Anul nașterii';

  @override
  String get gender => 'Gen';

  @override
  String get personalInfo => 'Informații personale';

  @override
  String get onlyYouSee => 'Le vezi doar tu.';

  @override
  String get saving => 'Se salvează…';

  @override
  String get removing => 'Se elimină…';

  @override
  String get coverUpdated => 'Copertă schimbată';

  @override
  String get demoReadOnly => 'Profilul demo nu poate fi editat.';

  @override
  String get demoReadOnlyHint =>
      'Creează un cont gratuit ca să ai propria poză și copertă.';

  @override
  String get coverPhoto => 'Fotografie de copertă';

  @override
  String get coverSet => 'Imagine dintr-un titlu de-al tău';

  @override
  String get coverHint => 'Alege o imagine din serialele și filmele tale';

  @override
  String get searchCountries => 'Caută țări';

  @override
  String get chooseTitle => 'Alege un titlu';

  @override
  String get coverNeedsTitles =>
      'Mai întâi adaugă seriale sau filme: coperțile vin din imaginile lor.';

  @override
  String get noTvdbArtwork => 'TVDB nu are încă imagini pentru acest titlu.';

  @override
  String artworkN(Object n) {
    return 'Imaginea $n';
  }

  @override
  String get profilePhoto => 'Poză de profil';

  @override
  String get yourPhoto => 'Poza ta';

  @override
  String get changePicture => 'Schimbă poza de profil';

  @override
  String get photoHintWeb =>
      'Alege un fișier, trage-l aici sau lipește-l (Ctrl+V)';

  @override
  String get photoHintPhone => 'Alege din pozele tale';

  @override
  String get pictureUpdated => 'Poză de profil schimbată';

  @override
  String get photosFailed => 'Pozele tale nu s-au putut deschide.';

  @override
  String get checkingPicture => 'Îți verificăm poza…';

  @override
  String get pictureRules =>
      'Merge orice poză vrei: tu, animalul tău, un personaj, un poster. Nu sunt permise: nuditate, conținut sexual sau șocant, automutilare, ură și simboluri extremiste.';

  @override
  String get pictureChecked =>
      'Fiecare poză e verificată automat de Cloudflare înainte să apară. Cloudflare nu o păstrează.';

  @override
  String get pictureRefused => 'Poză neacceptată';

  @override
  String get pictureRefusedNotice =>
      'Verificarea automată nu e perfectă. Dacă crezi că a greșit, o persoană se poate uita.';

  @override
  String get askForReview => 'Cere o verificare manuală';

  @override
  String get sendingForReview => 'Se trimite la verificare…';

  @override
  String get sentForReview => 'Trimisă la verificare';

  @override
  String get sentForReviewBody =>
      'Trimisă la verificare. Dacă e aprobată, devine poza ta de profil; vezi rezultatul la Poză de profil.';

  @override
  String get reviewPending => 'Ultima ta poză așteaptă o verificare manuală.';

  @override
  String get reviewRejected =>
      'Poza ta a fost verificată de o persoană și nu a fost aprobată.';

  @override
  String get dropPicture => 'Pune o poză aici\nsau lipește-o cu Ctrl+V';

  @override
  String get noFilePicker =>
      'Acest browser nu poate deschide alegerea fișierelor. Trage o poză aici sau lipește-o cu Ctrl+V.';

  @override
  String get chooseAnother => 'Alege alta';

  @override
  String get chooseFile => 'Alege un fișier';

  @override
  String get refusedSexual => 'Această poză pare prea dezgolită sau sexuală.';

  @override
  String get refusedGore => 'Această poză pare șocantă sau sângeroasă.';

  @override
  String get refusedHate => 'Această poză pare să arate un simbol extremist.';

  @override
  String get refusedOther =>
      'Această poză nu poate fi folosită ca poză de profil.';

  @override
  String get pictureUnreadable =>
      'Fișierul nu e o imagine pe care o putem citi.';

  @override
  String get pictureTooLarge => 'Poza e prea mare.';

  @override
  String get pictureTooMany => 'Prea multe poze noi. Încearcă mâine.';

  @override
  String get pictureCheckDown =>
      'Pozele nu pot fi verificate acum. Încearcă mai târziu.';

  @override
  String get pictureGone => 'Poza nu mai e disponibilă. Încarc-o din nou.';

  @override
  String get profileNeedsOnline =>
      'Pentru editarea profilului ai nevoie de un cont online.';

  @override
  String get nextCueUnreachable =>
      'NextCue nu poate fi contactat. Verifică-ți conexiunea.';

  @override
  String get account => 'Cont';

  @override
  String get app => 'Aplicație';

  @override
  String get identification => 'Identificare';

  @override
  String get userId => 'ID utilizator';

  @override
  String get changePassword => 'Schimbă parola';

  @override
  String get currentPassword => 'Parola actuală';

  @override
  String get newPassword => 'Parola nouă';

  @override
  String get passwordChanged => 'Parolă schimbată';

  @override
  String get connectedApps => 'Aplicații conectate';

  @override
  String get traktDemo =>
      'Trakt nu e disponibil în contul demo. Creează-ți propriul cont ca să-l conectezi.';

  @override
  String get importFromApps => 'Importă din alte aplicații';

  @override
  String get importFromAppsHint =>
      'Adu-ți istoricul din TV Time, Letterboxd, IMDb și altele, prin Trakt';

  @override
  String get traktOff => 'Trakt nu e configurat în această versiune.';

  @override
  String get streamingServices => 'Servicii de streaming';

  @override
  String get myServices => 'Serviciile mele';

  @override
  String get pickServices => 'Alege serviciile pe care le ai';

  @override
  String get readPrivacy => 'Citește despre confidențialitate și termeni';

  @override
  String get privateProfile => 'Profil privat';

  @override
  String get privateProfileHint =>
      'Dacă profilul e privat, trebuie să aprobi cererile. Doar urmăritorii îți văd activitatea.';

  @override
  String get logOut => 'Deconectează-te';

  @override
  String get deleteAccount => 'Șterge contul';

  @override
  String get deleteAccountQ => 'Ștergi contul?';

  @override
  String get deleteAccountBody =>
      'Contul, istoricul, listele și notele tale vor fi șterse definitiv de pe toate dispozitivele. Nu se poate anula.';

  @override
  String get passwordToConfirm => 'Parola pentru confirmare';

  @override
  String get deleteFailed => 'Contul nu a putut fi șters. Încearcă din nou.';

  @override
  String get deleteForever => 'Șterge definitiv';

  @override
  String get language => 'Limbă';

  @override
  String get languageDevice => 'Ca pe acest dispozitiv';

  @override
  String get languageHint =>
      'Titlurile rămân în engleză. Descrierile sunt în limba ta când TheTVDB le are.';

  @override
  String get commentLanguages => 'Alege limbile comentariilor';

  @override
  String get commentLanguagesHint =>
      'Implicit, comentariile apar în engleză și în limba dispozitivului';

  @override
  String get theme => 'Temă';

  @override
  String get themeSystem => 'La fel ca dispozitivul';

  @override
  String get themeLight => 'Mod luminos';

  @override
  String get themeDark => 'Mod întunecat';

  @override
  String get accentColour => 'Culoare de accent';

  @override
  String get purple => 'Mov';

  @override
  String get red => 'Roșu';

  @override
  String get blue => 'Albastru';

  @override
  String get green => 'Verde';

  @override
  String get yellow => 'Galben';

  @override
  String get orange => 'Portocaliu';

  @override
  String get pink => 'Roz';

  @override
  String get teal => 'Turcoaz';

  @override
  String get recommendations => 'Recomandări';

  @override
  String get manageDisliked =>
      'Gestionează serialele și filmele care nu-ți plac';

  @override
  String get clearCache => 'Golește memoria cache';

  @override
  String get cacheCleared => 'Memoria cache a fost golită';

  @override
  String get tvDataCredit => 'Date despre seriale de la TheTVDB';

  @override
  String get episodesToDisplay => 'Episoade afișate';

  @override
  String get showingAllNetworks => 'Se afișează toate posturile';

  @override
  String hidingNetworks(Object networks) {
    return 'Ascunse: $networks';
  }

  @override
  String get hideWatched => 'Ascunde episoadele văzute';

  @override
  String get hideWatchedHint =>
      'Episoadele marcate ca văzute dispar din În curând';

  @override
  String get notAvailableYet => 'Încă indisponibil, vine într-o actualizare';

  @override
  String get showAll => 'Arată tot';

  @override
  String get noNetworks =>
      'Încă niciun post. Urmărește câteva seriale și posturile lor apar aici.';

  @override
  String get networksHint =>
      'Dezactivează un post ca să-i ascunzi episoadele din În curând.';

  @override
  String get networkNothing => 'Nimic în curând';

  @override
  String upcomingEpisodes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de episoade viitoare',
      few: '$n episoade viitoare',
      one: '$n episod viitor',
    );
    return '$_temp0';
  }

  @override
  String get servicesFailed =>
      'Serviciile nu s-au putut încărca. Atinge ca să reîncerci.';

  @override
  String servicesIntro(Object country) {
    return 'Alege serviciile pe care le plătești sau le folosești. La Unde se vede vor fi primele. Servicii din: $country.';
  }

  @override
  String get notConnected => 'Neconectat';

  @override
  String get traktPerkSync =>
      'Sincronizare în ambele sensuri a istoricului, notelor și listei';

  @override
  String get traktPerkDevices =>
      'Conectezi o dată, merge pe toate dispozitivele';

  @override
  String get traktPerkComments =>
      'Citește și scrie comentarii la fiecare titlu';

  @override
  String get traktPerkTaste => 'Recomandări mai bune după gusturile tale';

  @override
  String get connectTrakt => 'Conectează-te la Trakt';

  @override
  String get traktConnected => 'Trakt e conectat.';

  @override
  String traktConnectedAs(Object name) {
    return 'Conectat ca $name';
  }

  @override
  String get traktYourAccount => 'contul tău Trakt';

  @override
  String get syncingNow => 'Se sincronizează…';

  @override
  String get notSyncedYet => 'Încă nesincronizat';

  @override
  String syncedAgo(Object ago) {
    return 'Sincronizat $ago';
  }

  @override
  String get syncNow => 'Sincronizează acum';

  @override
  String changesWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de modificări de trimis',
      few: '$n modificări de trimis',
      one: '$n modificare de trimis',
    );
    return '$_temp0';
  }

  @override
  String get autoSync => 'Sincronizare automată';

  @override
  String get autoSyncOn =>
      'Modificările se sincronizează în câteva secunde, iar Trakt e verificat la deschiderea aplicației și la fiecare 15 minute';

  @override
  String get autoSyncOff =>
      'Nimic nu se sincronizează până nu atingi Sincronizează acum';

  @override
  String get whatToSync => 'Ce se sincronizează';

  @override
  String get syncHistory => 'Episoadele și filmele pe care le-ai văzut';

  @override
  String get ratings => 'Note';

  @override
  String get syncRatings => 'Stelele tale (1-10 pe Trakt)';

  @override
  String get watchlist => 'Listă de văzut';

  @override
  String get syncWatchlist => 'Seriale și filme pentru mai târziu';

  @override
  String get stoppedShows => 'Seriale abandonate';

  @override
  String get syncStopped => 'Apar ca „dropped” pe Trakt';

  @override
  String get syncFavourites => 'Favoritele tale de pe Trakt';

  @override
  String get disconnectTrakt => 'Deconectează Trakt';

  @override
  String get disconnectTraktQ => 'Deconectezi Trakt?';

  @override
  String get disconnectTraktBody =>
      'NextCue nu va mai folosi contul tău Trakt pe niciun dispozitiv. Istoricul de pe Trakt rămâne acolo.';

  @override
  String get disconnect => 'Deconectează';

  @override
  String get traktDisconnected => 'Trakt e deconectat.';

  @override
  String get traktLimitTitle => 'Limita de aplicații Trakt a fost atinsă';

  @override
  String get traktLimitBody =>
      'Contul tău Trakt are deja numărul maxim de aplicații permis unui cont gratuit, așa că Trakt nu a lăsat NextCue să se conecteze.';

  @override
  String get traktLimitYouCan => 'Ca să conectezi NextCue, poți:';

  @override
  String get traktLimitDisconnect =>
      'Deconectează pe trakt.tv o aplicație pe care n-o mai folosești, apoi atinge din nou Conectează-te la Trakt.';

  @override
  String get traktLimitVip =>
      'Sau ia Trakt VIP, care permite mai multe aplicații.';

  @override
  String get manageApps => 'Gestionează aplicațiile conectate';

  @override
  String get learnVip => 'Află despre Trakt VIP';

  @override
  String get traktSupport =>
      'Vrei NextCue fără această limită? Sprijinul tău ne ajută să plătim API-ul Trakt, care o elimină pentru toți. Îți mulțumim pentru sprijin și înțelegere!';

  @override
  String get traktCodeExpired => 'Codul a expirat. Încearcă din nou.';

  @override
  String get traktDenied => 'Accesul a fost refuzat pe Trakt.';

  @override
  String get traktConnectTitle => 'Conectează Trakt';

  @override
  String traktOpenAndEnter(Object url) {
    return 'Deschide $url și scrie acest cod:';
  }

  @override
  String get traktWindowCloses => 'Fereastra se închide după ce aprobi.';

  @override
  String get traktCopyAndOpen => 'Copiază codul și deschide Trakt';

  @override
  String get traktFailed => 'Conectarea la Trakt a eșuat.';

  @override
  String get traktCancelled => 'Conectarea la Trakt a fost anulată.';

  @override
  String get traktMismatch =>
      'Conectarea la Trakt nu se potrivește. Încearcă din nou.';

  @override
  String get traktNotSetUp => 'Trakt nu e configurat.';

  @override
  String get traktConnectFirst => 'Mai întâi conectează Trakt.';

  @override
  String get traktBusy => 'Trakt e ocupat. Încearcă peste puțin timp.';

  @override
  String get traktExpired =>
      'Conectarea la Trakt a expirat. Conectează din nou.';

  @override
  String traktHttp(Object code) {
    return 'Trakt a răspuns cu o eroare ($code).';
  }

  @override
  String get traktUnreachable =>
      'Trakt nu poate fi contactat acum. Încearcă peste puțin timp.';

  @override
  String get traktAccountLimit =>
      'Contul tău Trakt și-a atins limita aici. Trakt VIP o mărește.';

  @override
  String get traktAppsLimit =>
      'Contul tău Trakt a atins limita de aplicații conectate.';

  @override
  String get traktUnknownTitle => 'Trakt nu cunoaște încă acest titlu.';

  @override
  String get syncTooMany =>
      'Prea multe cereri acum. Sincronizarea se reia în curând.';

  @override
  String get syncProblem =>
      'Sincronizarea a întâmpinat o problemă. Se reia automat.';

  @override
  String get importTitle => 'Adu-ți istoricul cu tine';

  @override
  String get importIntro =>
      'Trei pași, cam cinci minute. Trakt face importul, iar NextCue preia totul de acolo.';

  @override
  String get importStep1 => 'Exportă datele din vechea aplicație';

  @override
  String get importStep1Body =>
      'Majoritatea aplicațiilor te lasă să descarci istoricul ca fișier. Alege-o mai jos pe a ta ca să vezi unde îl găsești.';

  @override
  String get importStep2 => 'Importă fișierul pe Trakt';

  @override
  String get importStep2Body =>
      'Conectează-te la trakt.tv, deschide Settings, apoi Data, și alege vechea aplicație la Import. Trakt potrivește serialele și filmele pentru tine.';

  @override
  String get importOpenTrakt => 'Deschide importul Trakt';

  @override
  String get importStep3Sync => 'Sincronizează NextCue';

  @override
  String get importStep3Connect => 'Conectează Trakt în NextCue';

  @override
  String get importStep3SyncBody =>
      'Revino și atinge Sincronizează acum. NextCue unește istoricul, notele și lista de pe Trakt cu ce urmărești deja aici. Nu se șterge nimic.';

  @override
  String get importStep3ConnectBody =>
      'Conectează Trakt din Setări. Prima dată, istoricul, notele și lista de pe Trakt se unesc cu ce urmărești deja aici. Nu se șterge nimic.';

  @override
  String get importNote =>
      'Importurile mari pot dura ceva pe Trakt. Dacă lipsește ceva, sincronizează din nou mai târziu.';

  @override
  String get importSyncing => 'Se sincronizează cu Trakt…';

  @override
  String get importGoConnect => 'Mergi la Conectează Trakt';

  @override
  String get importExportData => 'Exportă datele mele';

  @override
  String get importSaved => 'history.csv salvat';

  @override
  String get importApps => 'Aplicații';

  @override
  String get importData => 'Date';

  @override
  String get importWord => 'Importă';

  @override
  String get connected => 'Conectat';

  @override
  String get importTvTime =>
      'Cere de la TV Time o copie a datelor tale (din setări sau de pe pagina de asistență, „download my data”). Îți trimit un fișier pe e-mail.';

  @override
  String get importLetterboxd =>
      'Settings, apoi Import & Export, apoi Export your data.';

  @override
  String get importImdb => 'Ratings sau Watchlist, apoi meniul, apoi Export.';

  @override
  String get importNetflix =>
      'Account, Profile, Viewing activity, apoi Download all (în josul paginii).';

  @override
  String get statEpisodeTime => 'Timp petrecut cu episoade';

  @override
  String get statEpisodes => 'Total episoade văzute';

  @override
  String statAcross(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Din $n de seriale',
      few: 'Din $n seriale',
      one: 'Din $n serial',
    );
    return '$_temp0';
  }

  @override
  String get statMostWatched => 'Cele mai văzute seriale';

  @override
  String get statShowsByStatus => 'Seriale după stare';

  @override
  String get statAddedShows => 'Seriale adăugate';

  @override
  String get statInLibrary => 'În biblioteca ta';

  @override
  String get statMovieTime => 'Timp petrecut cu filme';

  @override
  String statOfLibrary(Object n) {
    return 'Din $n în biblioteca ta';
  }

  @override
  String get statMoviesByStatus => 'Filme după stare';

  @override
  String get statNothing => 'Încă nu urmărești nimic.';

  @override
  String get advertisement => 'Publicitate';

  @override
  String get sponsored => 'Sponsorizat';
}
