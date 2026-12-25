// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get cancel => 'Annuleren';

  @override
  String get close => 'Sluiten';

  @override
  String get save => 'Opslaan';

  @override
  String get remove => 'Verwijderen';

  @override
  String get undo => 'Ongedaan maken';

  @override
  String get skip => 'Overslaan';

  @override
  String get back => 'Terug';

  @override
  String get add => 'Toevoegen';

  @override
  String get share => 'Delen';

  @override
  String get reload => 'Opnieuw laden';

  @override
  String get loading => 'Laden…';

  @override
  String get notSet => 'Niet ingesteld';

  @override
  String get loadingFailed => 'Laden mislukt.';

  @override
  String get errorTryAgain => 'Er ging iets mis. Probeer het opnieuw.';

  @override
  String errorWithCode(Object code) {
    return 'Dat lukte niet ($code). Probeer het opnieuw.';
  }

  @override
  String get unknown => 'Onbekend';

  @override
  String get show => 'Serie';

  @override
  String get shows => 'Series';

  @override
  String get movie => 'Film';

  @override
  String get movies => 'Films';

  @override
  String get series => 'Serie';

  @override
  String get explore => 'Ontdekken';

  @override
  String get profile => 'Profiel';

  @override
  String get settings => 'Instellingen';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Wachtwoord';

  @override
  String get username => 'Gebruikersnaam';

  @override
  String get country => 'Land';

  @override
  String get comments => 'Reacties';

  @override
  String get privacy => 'Privacy';

  @override
  String get today => 'Vandaag';

  @override
  String get yesterday => 'Gisteren';

  @override
  String get earlier => 'Eerder';

  @override
  String get justNow => 'zojuist';

  @override
  String minutesAgo(Object n) {
    return '$n min geleden';
  }

  @override
  String hoursAgo(Object n) {
    return '$n u geleden';
  }

  @override
  String daysAgo(Object n) {
    return '$n d geleden';
  }

  @override
  String monthsAgo(Object n) {
    return '$n mnd geleden';
  }

  @override
  String get nowShort => 'nu';

  @override
  String minutesShort(Object n) {
    return '$n min';
  }

  @override
  String hoursShort(Object n) {
    return '$n u';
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
      other: '$n series',
      one: '$n serie',
    );
    return '$_temp0';
  }

  @override
  String moviesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n films',
      one: '$n film',
    );
    return '$_temp0';
  }

  @override
  String episodeN(Object n) {
    return 'Aflevering $n';
  }

  @override
  String seasonN(Object n) {
    return 'Seizoen $n';
  }

  @override
  String seasonsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n seizoenen',
      one: '$n seizoen',
    );
    return '$_temp0';
  }

  @override
  String get watching => 'Kijk ik';

  @override
  String get planToWatch => 'Wil ik zien';

  @override
  String get completed => 'Uitgekeken';

  @override
  String get stopped => 'Gestopt';

  @override
  String get notStarted => 'Niet begonnen';

  @override
  String get watchLater => 'Later kijken';

  @override
  String get notAdded => 'Niet toegevoegd';

  @override
  String get newEpisode => 'Nieuwe aflevering';

  @override
  String get statusEnded => 'Afgelopen';

  @override
  String get statusContinuing => 'Loopt nog';

  @override
  String get statusUpcoming => 'Binnenkort';

  @override
  String get statusReleased => 'Uitgebracht';

  @override
  String get statusAnnounced => 'Aangekondigd';

  @override
  String get statusInProduction => 'In productie';

  @override
  String get statusCancelled => 'Stopgezet';

  @override
  String get genreAction => 'Actie';

  @override
  String get genreAdventure => 'Avontuur';

  @override
  String get genreAnimation => 'Animatie';

  @override
  String get genreAnime => 'Anime';

  @override
  String get genreChildren => 'Kinderen';

  @override
  String get genreComedy => 'Komedie';

  @override
  String get genreCrime => 'Misdaad';

  @override
  String get genreDocumentary => 'Documentaire';

  @override
  String get genreDrama => 'Drama';

  @override
  String get genreFamily => 'Familie';

  @override
  String get genreFantasy => 'Fantasy';

  @override
  String get genreFood => 'Koken';

  @override
  String get genreGameShow => 'Spelshow';

  @override
  String get genreHistory => 'Geschiedenis';

  @override
  String get genreHorror => 'Horror';

  @override
  String get genreMartialArts => 'Vechtkunst';

  @override
  String get genreMiniSeries => 'Miniserie';

  @override
  String get genreMusic => 'Muziek';

  @override
  String get genreMusical => 'Musical';

  @override
  String get genreMystery => 'Mysterie';

  @override
  String get genreNews => 'Nieuws';

  @override
  String get genrePsychological => 'Psychologisch';

  @override
  String get genreReality => 'Reality';

  @override
  String get genreRomance => 'Romantiek';

  @override
  String get genreSciFi => 'Sciencefiction';

  @override
  String get genreSliceOfLife => 'Dagelijks leven';

  @override
  String get genreSoap => 'Soap';

  @override
  String get genreSport => 'Sport';

  @override
  String get genreSupernatural => 'Bovennatuurlijk';

  @override
  String get genreSuspense => 'Spanning';

  @override
  String get genreTalkShow => 'Talkshow';

  @override
  String get genreThriller => 'Thriller';

  @override
  String get genreTravel => 'Reizen';

  @override
  String get genreWar => 'Oorlog';

  @override
  String get genreWestern => 'Western';

  @override
  String get introTitle1a => 'Slimmer bijhouden.';

  @override
  String get introTitle1b => 'Weet wat er komt.';

  @override
  String get introBody1 =>
      'NextCue is het thuis van je series en films. Je weet altijd precies welke aflevering nu komt.';

  @override
  String get introTitle2a => 'Veeg. Gezien.';

  @override
  String get introTitle2b => 'Klaar.';

  @override
  String get introBody2 =>
      'Eén veeg markeert een aflevering als gezien, terugvegen maakt het ongedaan. Bijblijven ging nooit zo snel.';

  @override
  String get introTitle3a => 'Geen idee?';

  @override
  String get introTitle3b => 'Draai aan het rad.';

  @override
  String get introBody3 =>
      'Laat het rad of een munt uit je lijst kiezen wat je vanavond kijkt. Zo besteed je de avond aan kijken, niet aan zoeken.';

  @override
  String get introTitle4a => 'Jouw plank.';

  @override
  String get introTitle4b => 'Jouw statistieken.';

  @override
  String get introBody4 =>
      'Uitgekeken titels komen op je verzamelplank, en elke aflevering die je kijkt vult je eigen statistieken en grafieken.';

  @override
  String get introContinue => 'Doorgaan';

  @override
  String get introJoin => 'Meedoen';

  @override
  String introLegal(Object terms, Object privacy) {
    return 'Als je doorgaat, ga je akkoord met: $terms en $privacy.';
  }

  @override
  String get introTerms => 'Voorwaarden';

  @override
  String get introPrivacy => 'Privacybeleid';

  @override
  String get tagline => 'Houd elke serie bij. Mis niets.';

  @override
  String get displayName => 'Weergavenaam';

  @override
  String get logIn => 'Inloggen';

  @override
  String get register => 'Registreren';

  @override
  String get createAccount => 'Account maken';

  @override
  String get continueWithApple => 'Doorgaan met Apple';

  @override
  String get continueWithGoogle => 'Doorgaan met Google';

  @override
  String get forgotPassword => 'Wachtwoord vergeten?';

  @override
  String get enterEmailFirst =>
      'Vul hierboven je e-mailadres in en tik nog eens.';

  @override
  String resetLinkSent(Object email) {
    return 'Als er een account bestaat voor $email, is er een herstellink onderweg.';
  }

  @override
  String get haveAccount => 'Heb je al een account?';

  @override
  String get noAccount => 'Nog geen account?';

  @override
  String get tryDemo => 'Probeer de demo';

  @override
  String get tryDemoHint => 'Kant-en-klaar account met series om te bekijken';

  @override
  String get hidePassword => 'Wachtwoord verbergen';

  @override
  String get showPassword => 'Wachtwoord tonen';

  @override
  String get ruleLength => 'Minstens 8 tekens';

  @override
  String get ruleUpper => 'Een hoofdletter';

  @override
  String get ruleLower => 'Een kleine letter';

  @override
  String get ruleNumber => 'Een cijfer';

  @override
  String get ruleNoName => 'Geen deel van je naam of e-mailadres';

  @override
  String passwordNeeds(Object rules) {
    return 'Het wachtwoord heeft nodig: $rules.';
  }

  @override
  String get authNeedsOnline => 'Hiervoor heb je een online account nodig.';

  @override
  String get authCancelled => 'Inloggen geannuleerd.';

  @override
  String get authInvalidEmail => 'Vul een geldig e-mailadres in.';

  @override
  String get authShortPassword =>
      'Het wachtwoord moet minstens 6 tekens hebben.';

  @override
  String get authEmailTaken => 'Er bestaat al een account met dit e-mailadres.';

  @override
  String get authNoAccount =>
      'Geen account gevonden voor dit e-mailadres. Registreer je eerst.';

  @override
  String get authWrongPassword => 'Onjuist wachtwoord.';

  @override
  String get authNotSignedIn => 'Niet ingelogd.';

  @override
  String get authGoogleFailed =>
      'Inloggen met Google mislukt. Probeer het opnieuw.';

  @override
  String get authNotAllowedHere => 'Inloggen kan niet vanaf dit adres.';

  @override
  String get authWeakPassword => 'Dat wachtwoord is te zwak.';

  @override
  String get authLinkUsed =>
      'Die link is verlopen of al gebruikt. Vraag een nieuwe e-mail aan.';

  @override
  String get authLoginAgain =>
      'Log voor de veiligheid uit en weer in en probeer het dan opnieuw.';

  @override
  String get authEmailSentRecently =>
      'Er is net een e-mail verstuurd. Kijk in je inbox of wacht een minuut.';

  @override
  String get authWrongLogin => 'E-mailadres of wachtwoord onjuist.';

  @override
  String get authDisabled => 'Dit account is uitgeschakeld.';

  @override
  String get authTooManyTries =>
      'Te veel pogingen. Wacht even en probeer het opnieuw.';

  @override
  String get authNoConnection =>
      'Geen verbinding. Controleer je netwerk en probeer het opnieuw.';

  @override
  String get authMethodOff =>
      'Deze manier van inloggen staat in de app nog niet aan.';

  @override
  String get authUsePassword =>
      'Dit e-mailadres heeft al een account. Log in met je wachtwoord.';

  @override
  String get authAllowPopups =>
      'Sta pop-ups toe voor deze site en probeer het opnieuw.';

  @override
  String get authEmailConfirmed =>
      'E-mailadres bevestigd. Log in om door te gaan.';

  @override
  String get authNameLength => 'Een naam heeft 1 tot 40 tekens.';

  @override
  String get authSessionExpired => 'Je sessie is verlopen. Log opnieuw in.';

  @override
  String get emailNotSent =>
      'De e-mail kon niet worden verstuurd. Probeer het opnieuw.';

  @override
  String get codeNotSent => 'De code kon niet worden verstuurd.';

  @override
  String get codeNotChecked =>
      'De code kon niet worden gecontroleerd. Probeer het opnieuw.';

  @override
  String codeWait(Object seconds) {
    return 'Wacht $seconds seconden voordat je een nieuwe code aanvraagt.';
  }

  @override
  String get codeTooManyToday =>
      'Te veel codes aangevraagd vandaag. Probeer het morgen.';

  @override
  String get codeAskFirst => 'Vraag eerst een nieuwe code aan.';

  @override
  String get codeExpiredAsk => 'Die code is verlopen. Vraag een nieuwe aan.';

  @override
  String get codeTooManyTries =>
      'Te veel foute pogingen. Vraag een nieuwe code aan.';

  @override
  String codeWrong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'De code klopt niet. Nog $n pogingen.',
      one: 'De code klopt niet. Nog $n poging.',
    );
    return '$_temp0';
  }

  @override
  String get verifyTitle => 'Bevestig je e-mailadres';

  @override
  String get verifySixDigits => 'Vul alle 6 cijfers van de code in.';

  @override
  String get verifyYourAddress => 'je adres';

  @override
  String verifyCodeResent(Object email) {
    return 'Nieuwe code verstuurd naar $email.';
  }

  @override
  String verifyLinkResent(Object email, Object button) {
    return 'Bevestigingslink verstuurd naar $email. Open hem en tik dan op ‘$button’.';
  }

  @override
  String verifyLinkIntro(Object email) {
    return 'We hebben een bevestigingslink gestuurd naar $email. Open hem op dit apparaat en kom dan terug. Niets te zien? Kijk in je spammap.';
  }

  @override
  String verifyCodeIntro(Object email) {
    return 'We hebben een code van 6 cijfers gestuurd naar $email. Vul hem hieronder in. Niets te zien? Kijk in je spammap.';
  }

  @override
  String get verifyOpenedLink => 'Ik heb de link geopend';

  @override
  String get verifyNotYet =>
      'Nog niet bevestigd. Open eerst de link in de e-mail.';

  @override
  String get confirm => 'Bevestigen';

  @override
  String verifySendAgainIn(Object seconds) {
    return 'Opnieuw versturen over $seconds s';
  }

  @override
  String get verifySendAgain => 'E-mail opnieuw versturen';

  @override
  String get verifyOtherAccount => 'Ander account gebruiken';

  @override
  String get watchList => 'Kijklijst';

  @override
  String get upcoming => 'Binnenkort';

  @override
  String get watchlistEmpty => 'Je kijklijst is leeg!';

  @override
  String get watchlistEmptyHint => 'Voeg series toe die je wilt zien.';

  @override
  String get browseAllShows => 'Alle series bekijken';

  @override
  String get browseAllMovies => 'Alle films bekijken';

  @override
  String get continueWatching => 'Verder kijken';

  @override
  String get staleShows => 'Al een tijd niet gekeken';

  @override
  String get allFiltered => 'Alles is weggefilterd';

  @override
  String get allFilteredHint =>
      'Pas het zenderfilter aan in Instellingen > Binnenkort.';

  @override
  String get filterNetworks => 'Zenders filteren';

  @override
  String get nothingUpcoming => 'Nog niets op komst!';

  @override
  String get nothingUpcomingHint =>
      'Hier verschijnen afleveringen van series die je volgt.';

  @override
  String get thisWeek => 'Deze week';

  @override
  String get later => 'Later';

  @override
  String get scrollUpForHistory => 'Scrol omhoog voor laatst gekeken';

  @override
  String get nothingAiring => 'Op deze dag is er niets.';

  @override
  String caughtUpCount(Object n) {
    return 'Helemaal bij ($n)';
  }

  @override
  String get allCaughtUp => 'Helemaal bij';

  @override
  String unwatchedSnack(Object title, Object episode) {
    return '$title $episode gemarkeerd als niet gezien';
  }

  @override
  String watchedSnack(Object title, Object episode) {
    return '$title $episode gemarkeerd als gezien';
  }

  @override
  String get latest => 'Nieuwste';

  @override
  String get days => 'Dagen';

  @override
  String get unwatch => 'Niet gezien';

  @override
  String get upcomingMoviesEmpty => 'Nog geen films op komst!';

  @override
  String get upcomingMoviesHint => 'Voeg films toe die je wilt zien.';

  @override
  String get watchNext => 'Nu kijken';

  @override
  String get watchHistory => 'Kijkgeschiedenis';

  @override
  String get historyEmpty =>
      'Nog niets gekeken.\nAfgevinkte afleveringen verschijnen hier, zodat je foutjes kunt herstellen.';

  @override
  String historyLast(Object n) {
    return 'Je laatste $n afleveringen';
  }

  @override
  String get historyAll => 'Dat is alles wat je hebt gekeken';

  @override
  String historySeeAll(Object n) {
    return 'Hele geschiedenis ($n)';
  }

  @override
  String watchedAgo(Object ago) {
    return 'Gezien $ago';
  }

  @override
  String get markNotWatched => 'Markeren als niet gezien';

  @override
  String get markedNotWatched => 'Gemarkeerd als niet gezien';

  @override
  String markEpisodeWatched(Object episode) {
    return '$episode markeren als gezien';
  }

  @override
  String get unwatchLast => 'Laatste aflevering terugdraaien';

  @override
  String markAllWatched(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Alle $n afleveringen markeren als gezien',
      one: '$n aflevering markeren als gezien',
    );
    return '$_temp0';
  }

  @override
  String get clearHistoryOfTitle => 'Geschiedenis van deze titel wissen';

  @override
  String get addFavourite => 'Toevoegen aan favorieten';

  @override
  String get removeFavourite => 'Verwijderen uit favorieten';

  @override
  String shelfFull(Object n) {
    return 'De favorietenplank is vol ($n). Haal er eerst iets af.';
  }

  @override
  String get openDetails => 'Details openen';

  @override
  String get removeFromLists => 'Verwijderen uit mijn lijsten';

  @override
  String episodesOf(Object watched, Object total) {
    return '$watched van $total afleveringen';
  }

  @override
  String episodesWatchedOf(Object watched, Object total) {
    return '$watched van $total afleveringen gezien';
  }

  @override
  String get status => 'Status';

  @override
  String removedFromLists(Object title) {
    return '$title verwijderd uit je lijsten';
  }

  @override
  String addedToPlan(Object title) {
    return '$title toegevoegd aan Wil ik zien';
  }

  @override
  String get removeShowQ => 'Deze serie verwijderen?';

  @override
  String get removeMovieQ => 'Deze film verwijderen?';

  @override
  String removeManyQ(Object titles) {
    return '$titles verwijderen?';
  }

  @override
  String removeSure(Object titles) {
    return 'Weet je zeker dat je $titles uit je bibliotheek wilt verwijderen?';
  }

  @override
  String removeKeepQ(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Je hebt $n afleveringen gezien.',
      one: 'Je hebt $n aflevering gezien.',
    );
    return '$_temp0 Bewaren in je geschiedenis en statistieken, of ook wissen?';
  }

  @override
  String get keepHistory => 'Geschiedenis bewaren';

  @override
  String get deleteEpisodes => 'Afleveringen wissen';

  @override
  String removedTitles(Object titles) {
    return '$titles verwijderd';
  }

  @override
  String removedTitlesHistory(Object titles) {
    return '$titles verwijderd, met de geziene afleveringen';
  }

  @override
  String get upNext => 'Nu aan de beurt';

  @override
  String episodeMarkedWatched(Object episode) {
    return '$episode gemarkeerd als gezien';
  }

  @override
  String get markWatched => 'Markeren als gezien';

  @override
  String get markedWatched => 'Gemarkeerd als gezien';

  @override
  String get watchedRewind => 'Gezien. Vergeet niet terug te spoelen.';

  @override
  String get tape => 'Band';

  @override
  String get tapeHint => 'Dubbeltik om te bekijken';

  @override
  String get tapeTurnHint => 'Band. Sleep opzij om te draaien.';

  @override
  String get tapeTurned => 'Gedraaid';

  @override
  String get tapeFront => 'Voorkant';

  @override
  String get tapeSpine => 'Rug';

  @override
  String get tapeOpenSide => 'Open zijde, label van de band';

  @override
  String get tapeBack => 'Achterkant';

  @override
  String tapeDegrees(Object n) {
    return '$n graden';
  }

  @override
  String tapeNext(Object episode) {
    return 'daarna $episode';
  }

  @override
  String get favourites => 'Favorieten';

  @override
  String get favouritesEmpty =>
      'Tik op het hart bij een serie of film om de band op de plank te zetten.';

  @override
  String get about => 'Info';

  @override
  String get episodes => 'Afleveringen';

  @override
  String get more => 'Meer';

  @override
  String get startWatching => 'Beginnen met kijken';

  @override
  String get customize => 'Aanpassen';

  @override
  String get takeOffShelf => 'Van de plank halen';

  @override
  String get addToShelf => 'Op de favorietenplank zetten';

  @override
  String get stopWatching => 'Stoppen met kijken';

  @override
  String get removeShow => 'Serie verwijderen';

  @override
  String get removeMovie => 'Film verwijderen';

  @override
  String shareTitle(Object title) {
    return '$title: ik volg het op NextCue';
  }

  @override
  String get copied => 'Gekopieerd naar klembord';

  @override
  String get changePoster => 'Poster wijzigen';

  @override
  String get changeBanner => 'Banner wijzigen';

  @override
  String get cast => 'Cast';

  @override
  String get peopleAlsoWatched => 'Anderen keken ook';

  @override
  String get whereToWatch => 'Waar te zien';

  @override
  String get lookingUp => 'Zoeken…';

  @override
  String get offersFailed =>
      'Nu niet te controleren. Probeer het later opnieuw.';

  @override
  String notOnJustWatch(Object country) {
    return 'Niet te vinden op JustWatch voor $country';
  }

  @override
  String get dataFromJustWatch => 'Gegevens van JustWatch';

  @override
  String get offerStream => 'Streamen';

  @override
  String get offerFree => 'Gratis';

  @override
  String get offerRent => 'Huren';

  @override
  String get offerBuy => 'Kopen';

  @override
  String get offerYours => 'Van jou';

  @override
  String get offerYourService => 'jouw dienst';

  @override
  String get askInterestShow => 'Wat trekt je het meest aan in deze serie?';

  @override
  String get askInterestMovie => 'Wat trekt je het meest aan in deze film?';

  @override
  String get pickAny => 'Kies wat je wilt';

  @override
  String get interestCast => 'De cast';

  @override
  String get interestPremise => 'Het verhaal';

  @override
  String get interestCreators => 'De makers';

  @override
  String get interestNetwork => 'De zender/het platform';

  @override
  String get interestStudio => 'De studio';

  @override
  String get interestFranchise => 'De reeks of het universum';

  @override
  String get interestReviews => 'De recensies';

  @override
  String get interestFriend => 'Een tip van een vriend';

  @override
  String get askRecommend => 'Zou je het aanraden?';

  @override
  String get yes => 'Ja';

  @override
  String get maybe => 'Misschien';

  @override
  String get no => 'Nee';

  @override
  String get showInfo => 'Over de serie';

  @override
  String get movieInfo => 'Over de film';

  @override
  String addedByShow(Object n) {
    return '$n mensen hebben deze serie toegevoegd';
  }

  @override
  String addedByMovie(Object n) {
    return '$n mensen hebben deze film toegevoegd';
  }

  @override
  String traktRating(Object rating, Object votes) {
    return 'Trakt-score $rating van 10 uit $votes stemmen';
  }

  @override
  String get continueTracking => 'Verder volgen';

  @override
  String get allEpisodes => 'Alle afleveringen';

  @override
  String markedUnwatchedX(Object what) {
    return '$what gemarkeerd als niet gezien';
  }

  @override
  String markedWatchedX(Object what) {
    return '$what gemarkeerd als gezien';
  }

  @override
  String get whereWatched => 'Waar heb je gekeken?';

  @override
  String get whereTheater => 'Bioscoop';

  @override
  String get whereOther => 'Anders';

  @override
  String get whereUnofficial => 'Onofficieel';

  @override
  String get rateShow => 'Beoordeel deze serie';

  @override
  String get rateMovie => 'Beoordeel deze film';

  @override
  String get showRating => 'Beoordeling van de serie';

  @override
  String get movieRating => 'Beoordeling van de film';

  @override
  String get noArtwork => 'Geen andere afbeeldingen beschikbaar.';

  @override
  String get posterUpdated => 'Poster gewijzigd';

  @override
  String get bannerUpdated => 'Banner gewijzigd';

  @override
  String get selected => 'Gekozen';

  @override
  String get spoilersAhead => 'Pas op, spoilers';

  @override
  String get spoilersBody =>
      'Je hebt deze aflevering nog niet als gezien gemarkeerd, en in de discussie gaat het over alles wat erin gebeurt.\n\nMarkeer hem eerst als gezien, of gluur op eigen risico.';

  @override
  String get notYet => 'Nog niet';

  @override
  String get peekAnyway => 'Toch gluren';

  @override
  String get markAsWatched => 'Markeren als gezien';

  @override
  String get watched => 'Gezien';

  @override
  String get notWatched => 'Niet gezien';

  @override
  String get markToRate =>
      'Markeer de aflevering als gezien om hem te beoordelen, te reageren en je favoriet te kiezen.';

  @override
  String get watchedOn => 'Gekeken op';

  @override
  String get devicePhone => 'Telefoon';

  @override
  String get deviceTablet => 'Tablet';

  @override
  String get deviceLaptop => 'Laptop';

  @override
  String get rateBad => 'Slecht';

  @override
  String get rateOk => 'OK';

  @override
  String get rateGood => 'Goed';

  @override
  String get rateGreat => 'Super';

  @override
  String get rateWow => 'Wauw';

  @override
  String get rateEpisode => 'Beoordeel deze aflevering';

  @override
  String get episodeRating => 'Beoordeling van de aflevering';

  @override
  String get rating => 'Beoordeling';

  @override
  String get notRated => 'niet beoordeeld';

  @override
  String starsOf(Object n) {
    return '$n van 5 sterren';
  }

  @override
  String get howFeel => 'Hoe voelde je je?';

  @override
  String get feelShocked => 'Geschokt';

  @override
  String get feelFrustrated => 'Gefrustreerd';

  @override
  String get feelSad => 'Verdrietig';

  @override
  String get feelReflective => 'Peinzend';

  @override
  String get feelTouched => 'Ontroerd';

  @override
  String get feelAmused => 'Vermaakt';

  @override
  String get feelScared => 'Bang';

  @override
  String get feelBored => 'Verveeld';

  @override
  String get feelUnderstood => 'Begrepen';

  @override
  String get feelThrilled => 'Opgetogen';

  @override
  String get feelConfused => 'Verward';

  @override
  String get feelTense => 'Gespannen';

  @override
  String get favoriteQ => 'Wie was je favoriet?';

  @override
  String get episodeInfo => 'Over de aflevering';

  @override
  String get noSynopsis => 'Nog geen beschrijving.';

  @override
  String get pullForDiscussion => 'Trek omhoog voor de discussie';

  @override
  String get discussionLocked => 'Discussie vergrendeld';

  @override
  String get discussionLockedHint =>
      'Kijk eerst de aflevering af, hier staan spoilers.';

  @override
  String get unlockDiscussion => 'Discussie ontgrendelen';

  @override
  String get discussion => 'Discussie';

  @override
  String get write => 'Schrijven';

  @override
  String get commentsFailed =>
      'Reacties konden niet worden geladen. Probeer het later opnieuw.';

  @override
  String get noEpisodeComments => 'Nog geen reacties op deze aflevering.';

  @override
  String get commentMinWords => 'Schrijf minstens 5 woorden.';

  @override
  String get commentDemo =>
      'Om te reageren heb je een eigen account nodig. Het demo-account is om rond te kijken.';

  @override
  String get commentConnectTitle => 'Koppel Trakt om mee te doen';

  @override
  String get commentConnectBody =>
      'Reacties, antwoorden en likes worden geplaatst met je Trakt-account. Koppel het één keer in Instellingen.';

  @override
  String get notNow => 'Niet nu';

  @override
  String get openSettings => 'Instellingen openen';

  @override
  String get postFailed => 'Plaatsen mislukt. Probeer het opnieuw.';

  @override
  String get addComment => 'Reactie toevoegen';

  @override
  String replyTo(Object user) {
    return 'Antwoord aan $user';
  }

  @override
  String get commentRules =>
      'Komt op Trakt, in het Engels. Minstens 5 woorden.';

  @override
  String get commentHint => 'Wat vond je ervan?';

  @override
  String commentReview(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n woorden',
      one: '$n woord',
    );
    return '$_temp0: Trakt plaatst dit als recensie.';
  }

  @override
  String get containsSpoilers => 'Bevat spoilers';

  @override
  String get containsSpoilersHint => 'Anderen zien hem pas als ze erop tikken.';

  @override
  String get posting => 'Plaatsen…';

  @override
  String get post => 'Plaatsen';

  @override
  String get fromTrakt => 'van Trakt';

  @override
  String get writeComment => 'Schrijf een reactie';

  @override
  String get sortBy => 'Sorteren op';

  @override
  String get popular => 'Populair';

  @override
  String get newest => 'Nieuwste';

  @override
  String get noComments => 'Nog geen reacties.';

  @override
  String get spoilerTap => 'Spoiler · tik om te tonen';

  @override
  String get review => 'Recensie';

  @override
  String ratedOf(Object n) {
    return 'beoordeeld met $n/10';
  }

  @override
  String get like => 'Vind ik leuk';

  @override
  String get unlike => 'Vind ik niet meer leuk';

  @override
  String get reply => 'Antwoorden';

  @override
  String get repliesFailed => 'Antwoorden konden niet worden geladen.';

  @override
  String repliesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n antwoorden',
      one: '$n antwoord',
    );
    return '$_temp0';
  }

  @override
  String get traktUser => 'Trakt-gebruiker';

  @override
  String get feed => 'Feed';

  @override
  String get discover => 'Ontdek';

  @override
  String get activity => 'Activiteit';

  @override
  String get search => 'Zoeken';

  @override
  String get searchShowsMovies => 'Zoek series en films';

  @override
  String get showsAndMovies => 'Series en films';

  @override
  String get users => 'Gebruikers';

  @override
  String get groups => 'Groepen';

  @override
  String get keepTyping => 'Typ verder…';

  @override
  String get sorry => 'Sorry!';

  @override
  String noMatchesFor(Object query) {
    return 'Niets gevonden voor ‘$query’';
  }

  @override
  String get noMatches => 'Geen resultaten';

  @override
  String get trendingFallback => 'Een populaire titel op NextCue deze week.';

  @override
  String get tasteProfile => 'Jouw smaak';

  @override
  String get tastePersonalise => 'Maak je tips persoonlijk';

  @override
  String get tasteIn30s => 'Vertel in 30 seconden wat je leuk vindt';

  @override
  String favouritesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n favorieten',
      one: '$n favoriet',
    );
    return '$_temp0';
  }

  @override
  String get topShowsForYou => 'Topseries voor jou';

  @override
  String get moviesForYou => 'Films voor jou';

  @override
  String get mostAnticipated => 'Meest verwachte series';

  @override
  String get trendingMovies => 'Populaire films';

  @override
  String get decideForMe => 'Geen idee? Wij kiezen voor je';

  @override
  String decideCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Loot een van je $n series',
      one: 'Loot je $n serie',
    );
    return '$_temp0';
  }

  @override
  String get decideNeedsTwo => 'Zet minstens 2 series op je kijklijst';

  @override
  String watchedByCount(Object n) {
    return 'Gezien door $n mensen';
  }

  @override
  String get browse => 'Bladeren';

  @override
  String get tvShows => 'Series';

  @override
  String get browseFailed => 'Titels konden niet worden geladen.';

  @override
  String get browseEmpty => 'Er is hier nu niets.';

  @override
  String get decide => 'Kiezen';

  @override
  String get decideEmpty => 'Zet minstens 2 series\nop je kijklijst.';

  @override
  String get flipAgain => 'Nog eens gooien';

  @override
  String get spinAgain => 'Nog eens draaien';

  @override
  String get rollAgain => 'Nog eens loten';

  @override
  String get pickIs => 'En het wordt…';

  @override
  String get spinning => 'Draait…';

  @override
  String get flickWheel => 'Geef het rad een zwiep of tik op Draaien';

  @override
  String get spin => 'Draaien';

  @override
  String showsInDrum(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n series in de trommel',
      one: '$n serie in de trommel',
    );
    return '$_temp0';
  }

  @override
  String get rolling => 'Loten…';

  @override
  String get roll => 'Loten';

  @override
  String get flipping => 'Gooien…';

  @override
  String get flip => 'Munt gooien';

  @override
  String get tonightWatching => 'Vanavond kijk je';

  @override
  String get collection => 'Verzameling';

  @override
  String get noTapes => 'Nog geen banden';

  @override
  String get noTapesHint => 'Volg series en films om je planken te vullen.';

  @override
  String tapesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n banden',
      one: '$n band',
    );
    return '$_temp0';
  }

  @override
  String shelfRange(Object from, Object to, Object total) {
    return '$from–$to van $total';
  }

  @override
  String selectedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n geselecteerd',
      one: '$n geselecteerd',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Selectie wissen';

  @override
  String get listView => 'Lijstweergave';

  @override
  String get tileView => 'Tegelweergave';

  @override
  String get noShowsYet => 'Nog geen series';

  @override
  String get noMoviesYet => 'Nog geen films';

  @override
  String get addShowsHint =>
      'Voeg series toe via Ontdekken en ze verschijnen hier.';

  @override
  String get addMoviesHint =>
      'Voeg films toe via Ontdekken en ze verschijnen hier.';

  @override
  String removeTitles(Object titles) {
    return '$titles verwijderen';
  }

  @override
  String get selectForRemoval => 'Selecteren om te verwijderen';

  @override
  String watchedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gezien',
      one: '$n gezien',
    );
    return '$_temp0';
  }

  @override
  String get next => 'Volgende';

  @override
  String get showMyPicks => 'Toon mijn tips';

  @override
  String get quizGenresTitle => 'Wat kijk je graag?';

  @override
  String get quizGenresHint =>
      'Kies er zoveel als je wilt. Zo weet NextCue wat het moet aanraden.';

  @override
  String get quizPlenty => 'Dat is ruim genoeg. We kennen je smaak.';

  @override
  String get quizTap =>
      'Tik op een titel en we tippen er een paar die erop lijken.';

  @override
  String quizProgress(Object percent) {
    return 'Smaakprofiel $percent%. Ga door of stop wanneer je wilt.';
  }

  @override
  String get quizTitlesTitle => 'Kies een paar favorieten';

  @override
  String get quizTitlesHint => 'Tik op series en films die je leuk vond.';

  @override
  String get quizThreeBest => 'Drie of meer werkt het best.';

  @override
  String quizPicked(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gekozen.',
      one: '$n gekozen.',
    );
    return '$_temp0';
  }

  @override
  String likeTitle(Object title) {
    return 'Zoals $title';
  }

  @override
  String get tasteIntro =>
      'NextCue leert van wat je leuk vindt, beoordeelt en kijkt. Stel het hier bij; de tips in Ontdekken veranderen meteen.';

  @override
  String get tasteWeThink => 'Wat je volgens ons leuk vindt';

  @override
  String get tasteGenres => 'Jouw genres';

  @override
  String get tasteLoved => 'Titels waar je van houdt';

  @override
  String get tasteLovedEmpty =>
      'Voeg favoriete titels toe en wij vinden er meer.';

  @override
  String get tasteNotForYou => 'Niets voor jou';

  @override
  String get tasteNotForYouEmpty =>
      'Titels hier, en wat erop lijkt, zie je minder.';

  @override
  String get tasteAlso => 'We leren ook van';

  @override
  String tasteSourceRated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n titels die je een 8 of hoger gaf',
      one: '$n titel die je een 8 of hoger gaf',
    );
    return '$_temp0';
  }

  @override
  String get tasteSourceWatched => 'De series die je het meest kijkt';

  @override
  String get tasteSourceTrakt =>
      'Persoonlijke tips van Trakt, als het gekoppeld is';

  @override
  String get tasteStart =>
      'Kies hieronder een paar genres of titels om te beginnen.';

  @override
  String tasteLess(Object genres) {
    return 'Minder jouw ding: $genres';
  }

  @override
  String removeTitle(Object title) {
    return '$title verwijderen';
  }

  @override
  String get tasteAddLoved => 'Een serie of film waar je van houdt';

  @override
  String get tasteAddNot => 'Een serie of film die niets voor jou is';

  @override
  String get guest => 'Gast';

  @override
  String get tvTime => 'Serietijd';

  @override
  String get episodesWatched => 'Geziene afleveringen';

  @override
  String get movieTime => 'Filmtijd';

  @override
  String get moviesWatched => 'Geziene films';

  @override
  String get favouritesShelf => 'Favorietenplank';

  @override
  String get stats => 'Statistieken';

  @override
  String get trackShowsHint => 'Volg series en je ziet ze hier';

  @override
  String get trackMoviesHint => 'Volg films en je ziet ze hier';

  @override
  String get edit => 'Bewerken';

  @override
  String get inviteText => 'Volg samen met mij series op NextCue!';

  @override
  String get inviteCopied => 'Uitnodiging gekopieerd';

  @override
  String get helpCenter => 'Hulp';

  @override
  String get helpText =>
      '• Tik op het vinkje naast een aflevering om hem als gezien te markeren.\n• Houd een serie of film ingedrukt voor snelle acties.\n• Trek je kijklijst omlaag om je geschiedenis te zien en foutjes te herstellen.\n• Met de knop + in Ontdekken zet je een titel bij Wil ik zien.';

  @override
  String get helpCredit => 'Gegevens van TheTVDB.';

  @override
  String get gotIt => 'Begrepen';

  @override
  String get following => 'Volgend';

  @override
  String get followers => 'Volgers';

  @override
  String get months => 'Maanden';

  @override
  String get daysAmount => 'Dagen';

  @override
  String get hours => 'Uren';

  @override
  String get searchFollowing => 'Zoek in wie je volgt';

  @override
  String get peopleYouFollow => 'Mensen die je volgt';

  @override
  String get followsYou => 'Volgt jou';

  @override
  String get follow => 'Volgen';

  @override
  String get notifications => 'Meldingen';

  @override
  String get editProfile => 'Profiel bewerken';

  @override
  String get female => 'Vrouw';

  @override
  String get male => 'Man';

  @override
  String get nonBinary => 'Non-binair';

  @override
  String get otherGender => 'Anders';

  @override
  String get preferNotToSay => 'Zeg ik liever niet';

  @override
  String get birthYear => 'Geboortejaar';

  @override
  String get gender => 'Geslacht';

  @override
  String get personalInfo => 'Persoonlijke gegevens';

  @override
  String get onlyYouSee => 'Alleen jij ziet dit.';

  @override
  String get saving => 'Opslaan…';

  @override
  String get removing => 'Verwijderen…';

  @override
  String get coverUpdated => 'Omslag gewijzigd';

  @override
  String get demoReadOnly => 'Het demoprofiel kan niet worden bewerkt.';

  @override
  String get demoReadOnlyHint =>
      'Maak een gratis account voor je eigen foto en omslag.';

  @override
  String get coverPhoto => 'Omslagfoto';

  @override
  String get coverSet => 'Afbeelding van een van je titels';

  @override
  String get coverHint => 'Kies een afbeelding uit je series en films';

  @override
  String get searchCountries => 'Zoek landen';

  @override
  String get chooseTitle => 'Kies een titel';

  @override
  String get coverNeedsTitles =>
      'Voeg eerst series of films toe: omslagen komen uit hun afbeeldingen.';

  @override
  String get noTvdbArtwork =>
      'TVDB heeft nog geen afbeeldingen voor deze titel.';

  @override
  String artworkN(Object n) {
    return 'Afbeelding $n';
  }

  @override
  String get profilePhoto => 'Profielfoto';

  @override
  String get yourPhoto => 'Jouw foto';

  @override
  String get changePicture => 'Profielfoto wijzigen';

  @override
  String get photoHintWeb =>
      'Kies een bestand, sleep het hierheen of plak het (Ctrl+V)';

  @override
  String get photoHintPhone => 'Kies uit je foto’s';

  @override
  String get pictureUpdated => 'Profielfoto gewijzigd';

  @override
  String get photosFailed => 'Je foto’s konden niet worden geopend.';

  @override
  String get checkingPicture => 'Je afbeelding wordt gecontroleerd…';

  @override
  String get pictureRules =>
      'Elke afbeelding mag: jijzelf, je huisdier, een personage, een poster. Niet toegestaan: naaktheid, seksuele of schokkende beelden, zelfbeschadiging, haat en extremistische symbolen.';

  @override
  String get pictureChecked =>
      'Elke afbeelding wordt automatisch gecontroleerd door Cloudflare voordat hij verschijnt. Cloudflare bewaart hem niet.';

  @override
  String get pictureRefused => 'Afbeelding niet geaccepteerd';

  @override
  String get pictureRefusedNotice =>
      'De automatische controle is niet perfect. Als je denkt dat het fout is, kan iemand ernaar kijken.';

  @override
  String get askForReview => 'Vraag een handmatige controle';

  @override
  String get sendingForReview => 'Versturen voor controle…';

  @override
  String get sentForReview => 'Verstuurd voor controle';

  @override
  String get sentForReviewBody =>
      'Verstuurd voor controle. Bij goedkeuring wordt het je profielfoto; je ziet de uitslag bij Profielfoto.';

  @override
  String get reviewPending =>
      'Je laatste afbeelding wacht op een handmatige controle.';

  @override
  String get reviewRejected =>
      'Je afbeelding is door iemand bekeken en niet goedgekeurd.';

  @override
  String get dropPicture =>
      'Sleep een afbeelding hierheen\nof plak hem met Ctrl+V';

  @override
  String get noFilePicker =>
      'Deze browser kan geen bestandskiezer openen. Sleep een afbeelding hierheen of plak hem met Ctrl+V.';

  @override
  String get chooseAnother => 'Kies een andere';

  @override
  String get chooseFile => 'Kies een bestand';

  @override
  String get refusedSexual => 'Deze afbeelding lijkt te bloot of seksueel.';

  @override
  String get refusedGore => 'Deze afbeelding lijkt schokkend of bloederig.';

  @override
  String get refusedHate =>
      'Op deze afbeelding lijkt een extremistisch symbool te staan.';

  @override
  String get refusedOther =>
      'Deze afbeelding kan niet als profielfoto worden gebruikt.';

  @override
  String get pictureUnreadable =>
      'Dat bestand is geen afbeelding die we kunnen lezen.';

  @override
  String get pictureTooLarge => 'Die afbeelding is te groot.';

  @override
  String get pictureTooMany =>
      'Te veel nieuwe afbeeldingen. Probeer het morgen.';

  @override
  String get pictureCheckDown =>
      'Afbeeldingen kunnen nu niet worden gecontroleerd. Probeer het later opnieuw.';

  @override
  String get pictureGone =>
      'Die afbeelding is niet meer beschikbaar. Upload hem opnieuw.';

  @override
  String get profileNeedsOnline =>
      'Om je profiel te bewerken heb je een online account nodig.';

  @override
  String get nextCueUnreachable =>
      'NextCue is niet bereikbaar. Controleer je verbinding.';

  @override
  String get account => 'Account';

  @override
  String get app => 'App';

  @override
  String get identification => 'Identificatie';

  @override
  String get userId => 'Gebruikers-ID';

  @override
  String get changePassword => 'Wachtwoord wijzigen';

  @override
  String get currentPassword => 'Huidig wachtwoord';

  @override
  String get newPassword => 'Nieuw wachtwoord';

  @override
  String get passwordChanged => 'Wachtwoord gewijzigd';

  @override
  String get connectedApps => 'Gekoppelde apps';

  @override
  String get traktDemo =>
      'Trakt is niet beschikbaar op het demo-account. Maak een eigen account om het te koppelen.';

  @override
  String get importFromApps => 'Importeren uit andere apps';

  @override
  String get importFromAppsHint =>
      'Haal je geschiedenis op uit TV Time, Letterboxd, IMDb en meer, via Trakt';

  @override
  String get traktOff => 'Trakt is in deze versie niet ingesteld.';

  @override
  String get streamingServices => 'Streamingdiensten';

  @override
  String get myServices => 'Mijn diensten';

  @override
  String get pickServices => 'Kies de diensten die je hebt';

  @override
  String get readPrivacy => 'Lees over privacy en voorwaarden';

  @override
  String get privateProfile => 'Privéprofiel';

  @override
  String get privateProfileHint =>
      'Met een privéprofiel moet je volgverzoeken goedkeuren. Alleen volgers zien je activiteit.';

  @override
  String get logOut => 'Uitloggen';

  @override
  String get deleteAccount => 'Account verwijderen';

  @override
  String get deleteAccountQ => 'Account verwijderen?';

  @override
  String get deleteAccountBody =>
      'Je account, geschiedenis, lijsten en beoordelingen worden op alle apparaten voorgoed verwijderd. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get passwordToConfirm => 'Wachtwoord ter bevestiging';

  @override
  String get deleteFailed =>
      'Het account kon niet worden verwijderd. Probeer het opnieuw.';

  @override
  String get deleteForever => 'Voorgoed verwijderen';

  @override
  String get language => 'Taal';

  @override
  String get languageDevice => 'Zelfde als dit apparaat';

  @override
  String get languageHint =>
      'Titels blijven in het Engels. Beschrijvingen zijn in jouw taal als TheTVDB ze heeft.';

  @override
  String get commentLanguages => 'Kies talen voor reacties';

  @override
  String get commentLanguagesHint =>
      'Standaard zie je reacties in het Engels en in de taal van je apparaat';

  @override
  String get theme => 'Thema';

  @override
  String get themeSystem => 'Zelfde als de apparaatinstelling';

  @override
  String get themeLight => 'Lichte modus';

  @override
  String get themeDark => 'Donkere modus';

  @override
  String get accentColour => 'Accentkleur';

  @override
  String get purple => 'Paars';

  @override
  String get red => 'Rood';

  @override
  String get blue => 'Blauw';

  @override
  String get green => 'Groen';

  @override
  String get yellow => 'Geel';

  @override
  String get orange => 'Oranje';

  @override
  String get pink => 'Roze';

  @override
  String get teal => 'Turquoise';

  @override
  String get recommendations => 'Aanbevelingen';

  @override
  String get manageDisliked => 'Series en films die je niet leuk vindt beheren';

  @override
  String get clearCache => 'Cache wissen';

  @override
  String get cacheCleared => 'Cache gewist';

  @override
  String get tvDataCredit => 'Seriegegevens van TheTVDB';

  @override
  String get episodesToDisplay => 'Getoonde afleveringen';

  @override
  String get showingAllNetworks => 'Alle zenders worden getoond';

  @override
  String hidingNetworks(Object networks) {
    return 'Verborgen: $networks';
  }

  @override
  String get hideWatched => 'Geziene afleveringen verbergen';

  @override
  String get hideWatchedHint =>
      'Afleveringen die je als gezien markeerde, verdwijnen uit Binnenkort';

  @override
  String get notAvailableYet => 'Nog niet beschikbaar, komt in een update';

  @override
  String get showAll => 'Alles tonen';

  @override
  String get noNetworks =>
      'Nog geen zenders. Volg een paar series en hun zenders verschijnen hier.';

  @override
  String get networksHint =>
      'Zet een zender uit om zijn afleveringen in Binnenkort te verbergen.';

  @override
  String get networkNothing => 'Niets op komst';

  @override
  String upcomingEpisodes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n komende afleveringen',
      one: '$n komende aflevering',
    );
    return '$_temp0';
  }

  @override
  String get servicesFailed =>
      'Diensten konden niet worden geladen. Tik om opnieuw te proberen.';

  @override
  String servicesIntro(Object country) {
    return 'Kies de diensten waarvoor je betaalt of die je gebruikt. Ze staan vooraan bij Waar te zien. Diensten in $country.';
  }

  @override
  String get notConnected => 'Niet gekoppeld';

  @override
  String get traktPerkSync =>
      'Geschiedenis, beoordelingen en kijklijst in beide richtingen gelijk';

  @override
  String get traktPerkDevices => 'Eén keer koppelen, werkt op al je apparaten';

  @override
  String get traktPerkComments => 'Lees en schrijf reacties bij elke titel';

  @override
  String get traktPerkTaste => 'Betere tips op basis van je smaak';

  @override
  String get connectTrakt => 'Koppelen met Trakt';

  @override
  String get traktConnected => 'Trakt is gekoppeld.';

  @override
  String traktConnectedAs(Object name) {
    return 'Gekoppeld als $name';
  }

  @override
  String get traktYourAccount => 'je Trakt-account';

  @override
  String get syncingNow => 'Synchroniseren…';

  @override
  String get notSyncedYet => 'Nog niet gesynchroniseerd';

  @override
  String syncedAgo(Object ago) {
    return 'Gesynchroniseerd $ago';
  }

  @override
  String get syncNow => 'Nu synchroniseren';

  @override
  String changesWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n wijzigingen wachten op verzending',
      one: '$n wijziging wacht op verzending',
    );
    return '$_temp0';
  }

  @override
  String get autoSync => 'Automatisch synchroniseren';

  @override
  String get autoSyncOn =>
      'Wijzigingen synchroniseren binnen seconden; Trakt wordt gecheckt als je de app opent en elke 15 minuten';

  @override
  String get autoSyncOff =>
      'Er wordt niets gesynchroniseerd tot je op Nu synchroniseren tikt';

  @override
  String get whatToSync => 'Wat synchroniseren';

  @override
  String get syncHistory => 'Afleveringen en films die je hebt gezien';

  @override
  String get ratings => 'Beoordelingen';

  @override
  String get syncRatings => 'Je sterren (1-10 op Trakt)';

  @override
  String get watchlist => 'Kijklijst';

  @override
  String get syncWatchlist => 'Series en films voor later';

  @override
  String get stoppedShows => 'Gestopte series';

  @override
  String get syncStopped => 'Op Trakt als ‘dropped’';

  @override
  String get syncFavourites => 'Je favorieten op Trakt';

  @override
  String get disconnectTrakt => 'Trakt ontkoppelen';

  @override
  String get disconnectTraktQ => 'Trakt ontkoppelen?';

  @override
  String get disconnectTraktBody =>
      'NextCue gebruikt je Trakt-account dan op geen enkel apparaat meer. Je geschiedenis op Trakt blijft staan.';

  @override
  String get disconnect => 'Ontkoppelen';

  @override
  String get traktDisconnected => 'Trakt is ontkoppeld.';

  @override
  String get traktLimitTitle => 'App-limiet van Trakt bereikt';

  @override
  String get traktLimitBody =>
      'Je Trakt-account heeft al het maximale aantal gekoppelde apps van een gratis account, dus Trakt liet NextCue niet toe.';

  @override
  String get traktLimitYouCan => 'Om NextCue te koppelen kun je:';

  @override
  String get traktLimitDisconnect =>
      'Ontkoppel op trakt.tv een app die je niet meer gebruikt en tik dan weer op Koppelen met Trakt.';

  @override
  String get traktLimitVip =>
      'Of neem Trakt VIP, daarmee kun je meer apps koppelen.';

  @override
  String get manageApps => 'Gekoppelde apps beheren';

  @override
  String get learnVip => 'Meer over Trakt VIP';

  @override
  String get traktSupport =>
      'Wil je NextCue zonder deze limiet? Met jouw steun kunnen we de betaalde API van Trakt bekostigen, en dan vervalt de limiet voor iedereen. Bedankt voor je steun en begrip!';

  @override
  String get traktCodeExpired => 'De code is verlopen. Probeer het opnieuw.';

  @override
  String get traktDenied => 'De toegang is op Trakt geweigerd.';

  @override
  String get traktConnectTitle => 'Trakt koppelen';

  @override
  String traktOpenAndEnter(Object url) {
    return 'Open $url en vul deze code in:';
  }

  @override
  String get traktWindowCloses => 'Dit venster sluit zodra je akkoord gaat.';

  @override
  String get traktCopyAndOpen => 'Code kopiëren en Trakt openen';

  @override
  String get traktFailed => 'Inloggen bij Trakt mislukt.';

  @override
  String get traktCancelled => 'Inloggen bij Trakt geannuleerd.';

  @override
  String get traktMismatch =>
      'De Trakt-login klopte niet. Probeer het opnieuw.';

  @override
  String get traktNotSetUp => 'Trakt is niet ingesteld.';

  @override
  String get traktConnectFirst => 'Koppel eerst Trakt.';

  @override
  String get traktBusy => 'Trakt is druk. Probeer het zo opnieuw.';

  @override
  String get traktExpired => 'De Trakt-login is verlopen. Koppel opnieuw.';

  @override
  String traktHttp(Object code) {
    return 'Trakt gaf een fout ($code).';
  }

  @override
  String get traktUnreachable =>
      'Trakt is nu niet bereikbaar. Probeer het zo opnieuw.';

  @override
  String get traktAccountLimit =>
      'Je Trakt-account heeft hier zijn limiet bereikt. Trakt VIP verhoogt die.';

  @override
  String get traktAppsLimit =>
      'Je Trakt-account heeft de limiet van gekoppelde apps bereikt.';

  @override
  String get traktUnknownTitle => 'Trakt kent deze titel nog niet.';

  @override
  String get syncTooMany =>
      'Nu te veel verzoeken. Het synchroniseren wordt zo herhaald.';

  @override
  String get syncProblem =>
      'Er ging iets mis bij het synchroniseren. Het wordt vanzelf herhaald.';

  @override
  String get importTitle => 'Neem je kijkgeschiedenis mee';

  @override
  String get importIntro =>
      'Drie stappen, zo’n vijf minuten. Trakt doet de import, NextCue haalt alles daar op.';

  @override
  String get importStep1 => 'Exporteer je gegevens uit je oude app';

  @override
  String get importStep1Body =>
      'Bij de meeste apps kun je je geschiedenis als bestand downloaden. Kies hieronder je app om te zien waar.';

  @override
  String get importStep2 => 'Importeer het bestand op Trakt';

  @override
  String get importStep2Body =>
      'Log in op trakt.tv, open Settings, dan Data, en kies je oude app onder Import. Trakt zoekt de series en films voor je bij elkaar.';

  @override
  String get importOpenTrakt => 'Trakt-import openen';

  @override
  String get importStep3Sync => 'Synchroniseer NextCue';

  @override
  String get importStep3Connect => 'Koppel Trakt in NextCue';

  @override
  String get importStep3SyncBody =>
      'Kom terug en tik op Nu synchroniseren. NextCue voegt je geschiedenis, beoordelingen en kijklijst van Trakt samen met wat je hier al volgt. Er wordt niets verwijderd.';

  @override
  String get importStep3ConnectBody =>
      'Koppel Trakt in Instellingen. De eerste keer worden je geschiedenis, beoordelingen en kijklijst van Trakt samengevoegd met wat je hier al volgt. Er wordt niets verwijderd.';

  @override
  String get importNote =>
      'Grote imports kunnen bij Trakt even duren. Mist er iets, synchroniseer dan later nog eens.';

  @override
  String get importSyncing => 'Synchroniseren met Trakt…';

  @override
  String get importGoConnect => 'Naar Trakt koppelen';

  @override
  String get importExportData => 'Mijn gegevens exporteren';

  @override
  String get importSaved => 'history.csv opgeslagen';

  @override
  String get importApps => 'Apps';

  @override
  String get importData => 'Gegevens';

  @override
  String get importWord => 'Importeren';

  @override
  String get connected => 'Gekoppeld';

  @override
  String get importTvTime =>
      'Vraag bij TV Time een kopie van je gegevens aan (in de instellingen of op hun hulppagina, ‘download my data’). Je krijgt een bestand per e-mail.';

  @override
  String get importLetterboxd =>
      'Settings, dan Import & Export, dan Export your data.';

  @override
  String get importImdb => 'Je Ratings of Watchlist, dan het menu, dan Export.';

  @override
  String get importNetflix =>
      'Account, Profile, Viewing activity, dan Download all (onderaan de pagina).';

  @override
  String get statEpisodeTime => 'Tijd besteed aan afleveringen';

  @override
  String get statEpisodes => 'Totaal aantal geziene afleveringen';

  @override
  String statAcross(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Van $n series',
      one: 'Van $n serie',
    );
    return '$_temp0';
  }

  @override
  String get statMostWatched => 'Meest gekeken series';

  @override
  String get statShowsByStatus => 'Series per status';

  @override
  String get statAddedShows => 'Toegevoegde series';

  @override
  String get statInLibrary => 'In je bibliotheek';

  @override
  String get statMovieTime => 'Tijd besteed aan films';

  @override
  String statOfLibrary(Object n) {
    return 'Van $n in je bibliotheek';
  }

  @override
  String get statMoviesByStatus => 'Films per status';

  @override
  String get statNothing => 'Je volgt nog niets.';

  @override
  String get advertisement => 'Advertentie';

  @override
  String get sponsored => 'Gesponsord';
}
