// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get cancel => 'Abbrechen';

  @override
  String get close => 'Schließen';

  @override
  String get save => 'Speichern';

  @override
  String get remove => 'Entfernen';

  @override
  String get undo => 'Rückgängig';

  @override
  String get skip => 'Überspringen';

  @override
  String get back => 'Zurück';

  @override
  String get add => 'Hinzufügen';

  @override
  String get share => 'Teilen';

  @override
  String get reload => 'Neu laden';

  @override
  String get loading => 'Lädt…';

  @override
  String get notSet => 'Nicht festgelegt';

  @override
  String get loadingFailed => 'Laden fehlgeschlagen.';

  @override
  String get errorTryAgain =>
      'Etwas ist schiefgelaufen. Versuch es noch einmal.';

  @override
  String errorWithCode(Object code) {
    return 'Das hat nicht geklappt ($code). Versuch es noch einmal.';
  }

  @override
  String get unknown => 'Unbekannt';

  @override
  String get show => 'Serie';

  @override
  String get shows => 'Serien';

  @override
  String get movie => 'Film';

  @override
  String get movies => 'Filme';

  @override
  String get series => 'Serie';

  @override
  String get explore => 'Entdecken';

  @override
  String get profile => 'Profil';

  @override
  String get settings => 'Einstellungen';

  @override
  String get email => 'E-Mail';

  @override
  String get password => 'Passwort';

  @override
  String get username => 'Benutzername';

  @override
  String get country => 'Land';

  @override
  String get comments => 'Kommentare';

  @override
  String get privacy => 'Datenschutz';

  @override
  String get today => 'Heute';

  @override
  String get yesterday => 'Gestern';

  @override
  String get earlier => 'Früher';

  @override
  String get justNow => 'gerade eben';

  @override
  String minutesAgo(Object n) {
    return 'vor $n Min.';
  }

  @override
  String hoursAgo(Object n) {
    return 'vor $n Std.';
  }

  @override
  String daysAgo(Object n) {
    return 'vor $n T.';
  }

  @override
  String monthsAgo(Object n) {
    return 'vor $n Mon.';
  }

  @override
  String get nowShort => 'jetzt';

  @override
  String minutesShort(Object n) {
    return '$n Min.';
  }

  @override
  String hoursShort(Object n) {
    return '$n Std.';
  }

  @override
  String daysShort(Object n) {
    return '$n T.';
  }

  @override
  String showsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Serien',
      one: '$n Serie',
    );
    return '$_temp0';
  }

  @override
  String moviesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Filme',
      one: '$n Film',
    );
    return '$_temp0';
  }

  @override
  String episodeN(Object n) {
    return 'Folge $n';
  }

  @override
  String seasonN(Object n) {
    return 'Staffel $n';
  }

  @override
  String seasonsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Staffeln',
      one: '$n Staffel',
    );
    return '$_temp0';
  }

  @override
  String get watching => 'Schaue ich';

  @override
  String get planToWatch => 'Möchte ich sehen';

  @override
  String get completed => 'Fertig geschaut';

  @override
  String get stopped => 'Abgebrochen';

  @override
  String get notStarted => 'Nicht begonnen';

  @override
  String get watchLater => 'Später ansehen';

  @override
  String get notAdded => 'Nicht hinzugefügt';

  @override
  String get newEpisode => 'Neue Folge';

  @override
  String get statusEnded => 'Beendet';

  @override
  String get statusContinuing => 'Läuft noch';

  @override
  String get statusUpcoming => 'Demnächst';

  @override
  String get statusReleased => 'Erschienen';

  @override
  String get statusAnnounced => 'Angekündigt';

  @override
  String get statusInProduction => 'In Produktion';

  @override
  String get statusCancelled => 'Abgesetzt';

  @override
  String get genreAction => 'Action';

  @override
  String get genreAdventure => 'Abenteuer';

  @override
  String get genreAnimation => 'Animation';

  @override
  String get genreAnime => 'Anime';

  @override
  String get genreChildren => 'Kinder';

  @override
  String get genreComedy => 'Komödie';

  @override
  String get genreCrime => 'Krimi';

  @override
  String get genreDocumentary => 'Doku';

  @override
  String get genreDrama => 'Drama';

  @override
  String get genreFamily => 'Familie';

  @override
  String get genreFantasy => 'Fantasy';

  @override
  String get genreFood => 'Essen';

  @override
  String get genreGameShow => 'Spielshow';

  @override
  String get genreHistory => 'Geschichte';

  @override
  String get genreHorror => 'Horror';

  @override
  String get genreMartialArts => 'Kampfkunst';

  @override
  String get genreMiniSeries => 'Miniserie';

  @override
  String get genreMusic => 'Musik';

  @override
  String get genreMusical => 'Musical';

  @override
  String get genreMystery => 'Mystery';

  @override
  String get genreNews => 'Nachrichten';

  @override
  String get genrePsychological => 'Psychologisch';

  @override
  String get genreReality => 'Reality';

  @override
  String get genreRomance => 'Romantik';

  @override
  String get genreSciFi => 'Sci-Fi';

  @override
  String get genreSliceOfLife => 'Alltagsleben';

  @override
  String get genreSoap => 'Seifenoper';

  @override
  String get genreSport => 'Sport';

  @override
  String get genreSupernatural => 'Übernatürliches';

  @override
  String get genreSuspense => 'Spannung';

  @override
  String get genreTalkShow => 'Talkshow';

  @override
  String get genreThriller => 'Thriller';

  @override
  String get genreTravel => 'Reisen';

  @override
  String get genreWar => 'Krieg';

  @override
  String get genreWestern => 'Western';

  @override
  String get introTitle1a => 'Clever im Blick.';

  @override
  String get introTitle1b => 'Wissen, was kommt.';

  @override
  String get introBody1 =>
      'NextCue ist das Zuhause für deine Serien und Filme. Du weißt immer genau, welche Folge als Nächstes dran ist.';

  @override
  String get introTitle2a => 'Wischen. Gesehen.';

  @override
  String get introTitle2b => 'Fertig.';

  @override
  String get introBody2 =>
      'Einmal wischen markiert eine Folge als gesehen, zurückwischen macht es rückgängig. So schnell warst du noch nie auf dem Laufenden.';

  @override
  String get introTitle3a => 'Keine Idee?';

  @override
  String get introTitle3b => 'Dreh am Rad.';

  @override
  String get introBody3 =>
      'Lass das Glücksrad oder eine Münze entscheiden, was du heute Abend von deiner Liste schaust. So schaust du, statt zu suchen.';

  @override
  String get introTitle4a => 'Dein Regal.';

  @override
  String get introTitle4b => 'Deine Statistik.';

  @override
  String get introBody4 =>
      'Fertig geschaute Titel reihen sich in deinem Sammlerregal, und aus jeder Folge entstehen deine persönlichen Statistiken und Diagramme.';

  @override
  String get introContinue => 'Weiter';

  @override
  String get introJoin => 'Mitmachen';

  @override
  String introLegal(Object terms, Object privacy) {
    return 'Wenn du fortfährst, stimmst du diesen Texten zu: $terms und $privacy.';
  }

  @override
  String get introTerms => 'Nutzungsbedingungen';

  @override
  String get introPrivacy => 'Datenschutzerklärung';

  @override
  String get tagline => 'Alle Serien im Blick. Nichts verpassen.';

  @override
  String get displayName => 'Anzeigename';

  @override
  String get logIn => 'Anmelden';

  @override
  String get register => 'Registrieren';

  @override
  String get createAccount => 'Konto erstellen';

  @override
  String get continueWithApple => 'Weiter mit Apple';

  @override
  String get continueWithGoogle => 'Weiter mit Google';

  @override
  String get forgotPassword => 'Passwort vergessen?';

  @override
  String get enterEmailFirst =>
      'Gib oben deine E-Mail-Adresse ein und tippe noch einmal.';

  @override
  String resetLinkSent(Object email) {
    return 'Falls es für $email ein Konto gibt, ist ein Link zum Zurücksetzen unterwegs.';
  }

  @override
  String get haveAccount => 'Schon ein Konto?';

  @override
  String get noAccount => 'Noch kein Konto?';

  @override
  String get tryDemo => 'Demo ausprobieren';

  @override
  String get tryDemoHint => 'Fertiges Konto mit Serien zum Umsehen';

  @override
  String get hidePassword => 'Passwort verbergen';

  @override
  String get showPassword => 'Passwort anzeigen';

  @override
  String get ruleLength => 'Mindestens 8 Zeichen';

  @override
  String get ruleUpper => 'Ein Großbuchstabe';

  @override
  String get ruleLower => 'Ein Kleinbuchstabe';

  @override
  String get ruleNumber => 'Eine Ziffer';

  @override
  String get ruleNoName => 'Kein Teil deines Namens oder deiner E-Mail';

  @override
  String passwordNeeds(Object rules) {
    return 'Das Passwort braucht: $rules.';
  }

  @override
  String get authNeedsOnline => 'Dafür brauchst du ein Online-Konto.';

  @override
  String get authCancelled => 'Anmeldung abgebrochen.';

  @override
  String get authInvalidEmail => 'Gib eine gültige E-Mail-Adresse ein.';

  @override
  String get authShortPassword =>
      'Das Passwort muss mindestens 6 Zeichen haben.';

  @override
  String get authEmailTaken => 'Für diese E-Mail gibt es schon ein Konto.';

  @override
  String get authNoAccount =>
      'Für diese E-Mail gibt es kein Konto. Registriere dich zuerst.';

  @override
  String get authWrongPassword => 'Falsches Passwort.';

  @override
  String get authNotSignedIn => 'Nicht angemeldet.';

  @override
  String get authGoogleFailed =>
      'Anmeldung mit Google fehlgeschlagen. Versuch es noch einmal.';

  @override
  String get authNotAllowedHere =>
      'Von dieser Adresse aus ist keine Anmeldung möglich.';

  @override
  String get authWeakPassword => 'Dieses Passwort ist zu schwach.';

  @override
  String get authLinkUsed =>
      'Dieser Link ist abgelaufen oder wurde schon benutzt. Fordere eine neue E-Mail an.';

  @override
  String get authLoginAgain =>
      'Melde dich zur Sicherheit ab und wieder an und versuch es dann noch einmal.';

  @override
  String get authEmailSentRecently =>
      'Wir haben dir gerade erst eine E-Mail geschickt. Schau in dein Postfach oder warte eine Minute.';

  @override
  String get authWrongLogin => 'E-Mail oder Passwort ist falsch.';

  @override
  String get authDisabled => 'Dieses Konto wurde gesperrt.';

  @override
  String get authTooManyTries =>
      'Zu viele Versuche. Warte kurz und versuch es noch einmal.';

  @override
  String get authNoConnection =>
      'Keine Verbindung. Prüfe dein Netz und versuch es noch einmal.';

  @override
  String get authMethodOff =>
      'Diese Anmeldeart ist in der App noch nicht freigeschaltet.';

  @override
  String get authUsePassword =>
      'Für diese E-Mail gibt es schon ein Konto. Melde dich mit deinem Passwort an.';

  @override
  String get authAllowPopups =>
      'Erlaube Pop-ups für diese Seite und versuch es noch einmal.';

  @override
  String get authEmailConfirmed =>
      'E-Mail bestätigt. Melde dich an, um fortzufahren.';

  @override
  String get authNameLength => 'Namen haben 1 bis 40 Zeichen.';

  @override
  String get authSessionExpired =>
      'Deine Sitzung ist abgelaufen. Melde dich wieder an.';

  @override
  String get emailNotSent =>
      'Die E-Mail konnte nicht gesendet werden. Versuch es noch einmal.';

  @override
  String get codeNotSent => 'Der Code konnte nicht gesendet werden.';

  @override
  String get codeNotChecked =>
      'Der Code konnte nicht geprüft werden. Versuch es noch einmal.';

  @override
  String codeWait(Object seconds) {
    return 'Warte $seconds Sekunden, bevor du einen neuen Code anforderst.';
  }

  @override
  String get codeTooManyToday =>
      'Heute wurden zu viele Codes angefordert. Versuch es morgen wieder.';

  @override
  String get codeAskFirst => 'Fordere zuerst einen neuen Code an.';

  @override
  String get codeExpiredAsk =>
      'Dieser Code ist abgelaufen. Fordere einen neuen an.';

  @override
  String get codeTooManyTries =>
      'Zu viele falsche Versuche. Fordere einen neuen Code an.';

  @override
  String codeWrong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Der Code stimmt nicht. Noch $n Versuche.',
      one: 'Der Code stimmt nicht. Noch $n Versuch.',
    );
    return '$_temp0';
  }

  @override
  String get verifyTitle => 'Bestätige deine E-Mail';

  @override
  String get verifySixDigits => 'Gib alle 6 Ziffern des Codes ein.';

  @override
  String get verifyYourAddress => 'deine Adresse';

  @override
  String verifyCodeResent(Object email) {
    return 'Ein neuer Code ist unterwegs an $email.';
  }

  @override
  String verifyLinkResent(Object email, Object button) {
    return 'Ein Bestätigungslink ist unterwegs an $email. Öffne ihn und tippe dann auf „$button“.';
  }

  @override
  String verifyLinkIntro(Object email) {
    return 'Wir haben einen Bestätigungslink an $email geschickt. Öffne ihn auf diesem Gerät und komm dann zurück. Nichts da? Schau im Spam-Ordner nach.';
  }

  @override
  String verifyCodeIntro(Object email) {
    return 'Wir haben einen 6-stelligen Code an $email geschickt. Gib ihn unten ein. Nichts da? Schau im Spam-Ordner nach.';
  }

  @override
  String get verifyOpenedLink => 'Ich habe den Link geöffnet';

  @override
  String get verifyNotYet =>
      'Noch nicht bestätigt. Öffne zuerst den Link in der E-Mail.';

  @override
  String get confirm => 'Bestätigen';

  @override
  String verifySendAgainIn(Object seconds) {
    return 'Erneut senden in $seconds s';
  }

  @override
  String get verifySendAgain => 'E-Mail erneut senden';

  @override
  String get verifyOtherAccount => 'Anderes Konto verwenden';

  @override
  String get watchList => 'Merkliste';

  @override
  String get upcoming => 'Demnächst';

  @override
  String get watchlistEmpty => 'Deine Merkliste ist leer!';

  @override
  String get watchlistEmptyHint => 'Füge Serien hinzu, die du sehen möchtest.';

  @override
  String get browseAllShows => 'Alle Serien ansehen';

  @override
  String get browseAllMovies => 'Alle Filme ansehen';

  @override
  String get continueWatching => 'Weiterschauen';

  @override
  String get staleShows => 'Länger nicht geschaut';

  @override
  String get allFiltered => 'Alles ist ausgefiltert';

  @override
  String get allFilteredHint =>
      'Ändere den Senderfilter unter Einstellungen > Demnächst.';

  @override
  String get filterNetworks => 'Sender filtern';

  @override
  String get nothingUpcoming => 'Noch nichts in Sicht!';

  @override
  String get nothingUpcomingHint =>
      'Hier erscheinen Folgen von Serien, die du verfolgst.';

  @override
  String get thisWeek => 'Diese Woche';

  @override
  String get later => 'Später';

  @override
  String get scrollUpForHistory => 'Nach oben scrollen für zuletzt Gesehenes';

  @override
  String get nothingAiring => 'An diesem Tag läuft nichts.';

  @override
  String caughtUpCount(Object n) {
    return 'Auf dem neuesten Stand ($n)';
  }

  @override
  String get allCaughtUp => 'Auf dem neuesten Stand';

  @override
  String unwatchedSnack(Object title, Object episode) {
    return '$title $episode als nicht gesehen markiert';
  }

  @override
  String watchedSnack(Object title, Object episode) {
    return '$title $episode als gesehen markiert';
  }

  @override
  String get latest => 'Neueste';

  @override
  String get days => 'Tage';

  @override
  String get unwatch => 'Nicht gesehen';

  @override
  String get upcomingMoviesEmpty => 'Hier ist noch kein Film!';

  @override
  String get upcomingMoviesHint => 'Füge Filme hinzu, die du sehen möchtest.';

  @override
  String get watchNext => 'Als Nächstes';

  @override
  String get watchHistory => 'Verlauf';

  @override
  String get historyEmpty =>
      'Noch nichts geschaut.\nAbgehakte Folgen erscheinen hier, damit du Versehen rückgängig machen kannst.';

  @override
  String historyLast(Object n) {
    return 'Deine letzten $n Folgen';
  }

  @override
  String get historyAll => 'Das ist alles, was du geschaut hast';

  @override
  String historySeeAll(Object n) {
    return 'Ganzer Verlauf ($n)';
  }

  @override
  String watchedAgo(Object ago) {
    return 'Gesehen $ago';
  }

  @override
  String get markNotWatched => 'Als nicht gesehen markieren';

  @override
  String get markedNotWatched => 'Als nicht gesehen markiert';

  @override
  String markEpisodeWatched(Object episode) {
    return '$episode als gesehen markieren';
  }

  @override
  String get unwatchLast => 'Letzte Folge zurücknehmen';

  @override
  String markAllWatched(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Alle $n Folgen als gesehen markieren',
      one: '$n Folge als gesehen markieren',
    );
    return '$_temp0';
  }

  @override
  String get clearHistoryOfTitle => 'Verlauf dieses Titels löschen';

  @override
  String get addFavourite => 'Zu Favoriten hinzufügen';

  @override
  String get removeFavourite => 'Aus Favoriten entfernen';

  @override
  String shelfFull(Object n) {
    return 'Das Favoritenregal ist voll ($n). Nimm zuerst etwas heraus.';
  }

  @override
  String get openDetails => 'Details öffnen';

  @override
  String get removeFromLists => 'Aus meinen Listen entfernen';

  @override
  String episodesOf(Object watched, Object total) {
    return '$watched von $total Folgen';
  }

  @override
  String episodesWatchedOf(Object watched, Object total) {
    return '$watched von $total Folgen gesehen';
  }

  @override
  String get status => 'Status';

  @override
  String removedFromLists(Object title) {
    return '$title aus deinen Listen entfernt';
  }

  @override
  String addedToPlan(Object title) {
    return '$title zu „Möchte ich sehen“ hinzugefügt';
  }

  @override
  String get removeShowQ => 'Diese Serie entfernen?';

  @override
  String get removeMovieQ => 'Diesen Film entfernen?';

  @override
  String removeManyQ(Object titles) {
    return '$titles entfernen?';
  }

  @override
  String removeSure(Object titles) {
    return 'Möchtest du $titles wirklich aus deiner Bibliothek entfernen?';
  }

  @override
  String removeKeepQ(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Du hast $n Folgen gesehen.',
      one: 'Du hast $n Folge gesehen.',
    );
    return '$_temp0 In Verlauf und Statistik behalten oder auch löschen?';
  }

  @override
  String get keepHistory => 'Verlauf behalten';

  @override
  String get deleteEpisodes => 'Folgen löschen';

  @override
  String removedTitles(Object titles) {
    return '$titles entfernt';
  }

  @override
  String removedTitlesHistory(Object titles) {
    return '$titles samt gesehenen Folgen entfernt';
  }

  @override
  String get upNext => 'Als Nächstes';

  @override
  String episodeMarkedWatched(Object episode) {
    return '$episode als gesehen markiert';
  }

  @override
  String get markWatched => 'Als gesehen markieren';

  @override
  String get markedWatched => 'Als gesehen markiert';

  @override
  String get watchedRewind => 'Gesehen. Zurückspulen nicht vergessen.';

  @override
  String get tape => 'Kassette';

  @override
  String get tapeHint => 'Doppeltippen zum Ansehen';

  @override
  String get tapeTurnHint => 'Kassette. Zum Drehen seitlich ziehen.';

  @override
  String get tapeTurned => 'Gedreht';

  @override
  String get tapeFront => 'Vorderseite';

  @override
  String get tapeSpine => 'Rücken';

  @override
  String get tapeOpenSide => 'Offene Seite, Kassettenetikett';

  @override
  String get tapeBack => 'Rückseite';

  @override
  String tapeDegrees(Object n) {
    return '$n Grad';
  }

  @override
  String tapeNext(Object episode) {
    return 'weiter mit $episode';
  }

  @override
  String get favourites => 'Favoriten';

  @override
  String get favouritesEmpty =>
      'Tippe bei einer Serie oder einem Film auf das Herz, dann kommt die Kassette ins Regal.';

  @override
  String get about => 'Info';

  @override
  String get episodes => 'Folgen';

  @override
  String get more => 'Mehr';

  @override
  String get startWatching => 'Jetzt anfangen';

  @override
  String get customize => 'Anpassen';

  @override
  String get takeOffShelf => 'Aus dem Regal nehmen';

  @override
  String get addToShelf => 'Ins Favoritenregal stellen';

  @override
  String get stopWatching => 'Nicht weiterschauen';

  @override
  String get removeShow => 'Serie entfernen';

  @override
  String get removeMovie => 'Film entfernen';

  @override
  String shareTitle(Object title) {
    return '$title – verfolge ich mit NextCue';
  }

  @override
  String get copied => 'In die Zwischenablage kopiert';

  @override
  String get changePoster => 'Poster ändern';

  @override
  String get changeBanner => 'Banner ändern';

  @override
  String get cast => 'Besetzung';

  @override
  String get peopleAlsoWatched => 'Andere schauten auch';

  @override
  String get whereToWatch => 'Wo läuft das?';

  @override
  String get lookingUp => 'Wird gesucht…';

  @override
  String get offersFailed =>
      'Gerade nicht abrufbar. Versuch es später noch einmal.';

  @override
  String notOnJustWatch(Object country) {
    return 'Bei JustWatch für $country nicht gelistet';
  }

  @override
  String get dataFromJustWatch => 'Daten von JustWatch';

  @override
  String get offerStream => 'Streamen';

  @override
  String get offerFree => 'Gratis';

  @override
  String get offerRent => 'Leihen';

  @override
  String get offerBuy => 'Kaufen';

  @override
  String get offerYours => 'Deins';

  @override
  String get offerYourService => 'dein Dienst';

  @override
  String get askInterestShow =>
      'Was interessiert dich an dieser Serie am meisten?';

  @override
  String get askInterestMovie =>
      'Was interessiert dich an diesem Film am meisten?';

  @override
  String get pickAny => 'Mehrfachauswahl möglich';

  @override
  String get interestCast => 'Die Besetzung';

  @override
  String get interestPremise => 'Die Handlung';

  @override
  String get interestCreators => 'Die Macher';

  @override
  String get interestNetwork => 'Der Sender/die Plattform';

  @override
  String get interestStudio => 'Das Studio';

  @override
  String get interestFranchise => 'Die Reihe oder das Universum';

  @override
  String get interestReviews => 'Die Kritiken';

  @override
  String get interestFriend => 'Eine Empfehlung von Freunden';

  @override
  String get askRecommend => 'Würdest du es empfehlen?';

  @override
  String get yes => 'Ja';

  @override
  String get maybe => 'Vielleicht';

  @override
  String get no => 'Nein';

  @override
  String get showInfo => 'Zur Serie';

  @override
  String get movieInfo => 'Zum Film';

  @override
  String addedByShow(Object n) {
    return '$n Leute haben diese Serie hinzugefügt';
  }

  @override
  String addedByMovie(Object n) {
    return '$n Leute haben diesen Film hinzugefügt';
  }

  @override
  String traktRating(Object rating, Object votes) {
    return 'Trakt-Wertung $rating von 10 aus $votes Stimmen';
  }

  @override
  String get continueTracking => 'Weiter verfolgen';

  @override
  String get allEpisodes => 'Alle Folgen';

  @override
  String markedUnwatchedX(Object what) {
    return '$what als nicht gesehen markiert';
  }

  @override
  String markedWatchedX(Object what) {
    return '$what als gesehen markiert';
  }

  @override
  String get whereWatched => 'Wo hast du es geschaut?';

  @override
  String get whereTheater => 'Kino';

  @override
  String get whereOther => 'Anderswo';

  @override
  String get whereUnofficial => 'Inoffiziell';

  @override
  String get rateShow => 'Diese Serie bewerten';

  @override
  String get rateMovie => 'Diesen Film bewerten';

  @override
  String get showRating => 'Serienbewertung';

  @override
  String get movieRating => 'Filmbewertung';

  @override
  String get noArtwork => 'Keine anderen Bilder verfügbar.';

  @override
  String get posterUpdated => 'Poster geändert';

  @override
  String get bannerUpdated => 'Banner geändert';

  @override
  String get selected => 'Ausgewählt';

  @override
  String get spoilersAhead => 'Achtung, Spoiler';

  @override
  String get spoilersBody =>
      'Du hast diese Folge noch nicht als gesehen markiert, und in der Diskussion geht es um alles, was darin passiert.\n\nMarkiere sie zuerst als gesehen, oder schau auf eigene Gefahr hinein.';

  @override
  String get notYet => 'Noch nicht';

  @override
  String get peekAnyway => 'Trotzdem ansehen';

  @override
  String get markAsWatched => 'Als gesehen markieren';

  @override
  String get watched => 'Gesehen';

  @override
  String get notWatched => 'Nicht gesehen';

  @override
  String get markToRate =>
      'Markiere die Folge als gesehen, um sie zu bewerten, zu reagieren und deinen Liebling zu wählen.';

  @override
  String get watchedOn => 'Geschaut auf';

  @override
  String get devicePhone => 'Handy';

  @override
  String get deviceTablet => 'Tablet';

  @override
  String get deviceLaptop => 'Laptop';

  @override
  String get rateBad => 'Schlecht';

  @override
  String get rateOk => 'OK';

  @override
  String get rateGood => 'Gut';

  @override
  String get rateGreat => 'Super';

  @override
  String get rateWow => 'Wow';

  @override
  String get rateEpisode => 'Diese Folge bewerten';

  @override
  String get episodeRating => 'Folgenbewertung';

  @override
  String get rating => 'Bewertung';

  @override
  String get notRated => 'nicht bewertet';

  @override
  String starsOf(Object n) {
    return '$n von 5 Sternen';
  }

  @override
  String get howFeel => 'Wie ging es dir dabei?';

  @override
  String get feelShocked => 'Schock';

  @override
  String get feelFrustrated => 'Frust';

  @override
  String get feelSad => 'Trauer';

  @override
  String get feelReflective => 'Grübeln';

  @override
  String get feelTouched => 'Rührung';

  @override
  String get feelAmused => 'Spaß';

  @override
  String get feelScared => 'Angst';

  @override
  String get feelBored => 'Langeweile';

  @override
  String get feelUnderstood => 'Mitgefühl';

  @override
  String get feelThrilled => 'Begeistert';

  @override
  String get feelConfused => 'Verwirrt';

  @override
  String get feelTense => 'Anspannung';

  @override
  String get favoriteQ => 'Wer war dein Liebling?';

  @override
  String get episodeInfo => 'Zur Folge';

  @override
  String get noSynopsis => 'Noch keine Beschreibung.';

  @override
  String get pullForDiscussion => 'Für die Diskussion nach oben ziehen';

  @override
  String get discussionLocked => 'Diskussion gesperrt';

  @override
  String get discussionLockedHint =>
      'Schau die Folge erst zu Ende, hier wird gespoilert.';

  @override
  String get unlockDiscussion => 'Diskussion freischalten';

  @override
  String get discussion => 'Diskussion';

  @override
  String get write => 'Schreiben';

  @override
  String get commentsFailed =>
      'Kommentare konnten nicht geladen werden. Versuch es später noch einmal.';

  @override
  String get noEpisodeComments =>
      'Zu dieser Folge gibt es noch keine Kommentare.';

  @override
  String get commentMinWords => 'Schreib mindestens 5 Wörter.';

  @override
  String get commentDemo =>
      'Zum Kommentieren brauchst du ein eigenes Konto. Das Demo-Konto ist nur zum Umsehen.';

  @override
  String get commentConnectTitle => 'Trakt verbinden und mitreden';

  @override
  String get commentConnectBody =>
      'Kommentare, Antworten und Likes laufen über dein Trakt-Konto. Verbinde es einmal in den Einstellungen.';

  @override
  String get notNow => 'Nicht jetzt';

  @override
  String get openSettings => 'Einstellungen öffnen';

  @override
  String get postFailed =>
      'Konnte nicht gesendet werden. Versuch es noch einmal.';

  @override
  String get addComment => 'Kommentar schreiben';

  @override
  String replyTo(Object user) {
    return 'Antwort an $user';
  }

  @override
  String get commentRules =>
      'Erscheint auf Trakt, auf Englisch. Mindestens 5 Wörter.';

  @override
  String get commentHint => 'Wie fandest du es?';

  @override
  String commentReview(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Wörter',
      one: '$n Wort',
    );
    return '$_temp0: Trakt veröffentlicht das als Rezension.';
  }

  @override
  String get containsSpoilers => 'Enthält Spoiler';

  @override
  String get containsSpoilersHint => 'Andere sehen ihn erst nach dem Antippen.';

  @override
  String get posting => 'Wird gesendet…';

  @override
  String get post => 'Senden';

  @override
  String get fromTrakt => 'von Trakt';

  @override
  String get writeComment => 'Kommentar schreiben';

  @override
  String get sortBy => 'Sortieren nach';

  @override
  String get popular => 'Beliebt';

  @override
  String get newest => 'Neueste';

  @override
  String get noComments => 'Noch keine Kommentare.';

  @override
  String get spoilerTap => 'Spoiler · zum Anzeigen tippen';

  @override
  String get review => 'Rezension';

  @override
  String ratedOf(Object n) {
    return 'bewertet mit $n/10';
  }

  @override
  String get like => 'Gefällt mir';

  @override
  String get unlike => 'Gefällt mir nicht mehr';

  @override
  String get reply => 'Antworten';

  @override
  String get repliesFailed => 'Antworten konnten nicht geladen werden.';

  @override
  String repliesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Antworten',
      one: '$n Antwort',
    );
    return '$_temp0';
  }

  @override
  String get traktUser => 'Trakt-Nutzer';

  @override
  String get feed => 'Feed';

  @override
  String get discover => 'Entdecken';

  @override
  String get activity => 'Aktivität';

  @override
  String get search => 'Suchen';

  @override
  String get searchShowsMovies => 'Serien und Filme suchen';

  @override
  String get showsAndMovies => 'Serien & Filme';

  @override
  String get users => 'Nutzer';

  @override
  String get groups => 'Gruppen';

  @override
  String get keepTyping => 'Tippe weiter…';

  @override
  String get sorry => 'Tut uns leid!';

  @override
  String noMatchesFor(Object query) {
    return 'Zu „$query“ haben wir nichts gefunden';
  }

  @override
  String get noMatches => 'Keine Treffer';

  @override
  String get trendingFallback => 'Diese Woche auf NextCue beliebt.';

  @override
  String get tasteProfile => 'Dein Geschmack';

  @override
  String get tastePersonalise => 'Persönliche Vorschläge';

  @override
  String get tasteIn30s => 'Sag uns in 30 Sekunden, was dir gefällt';

  @override
  String favouritesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Favoriten',
      one: '$n Favorit',
    );
    return '$_temp0';
  }

  @override
  String get topShowsForYou => 'Top-Serien für dich';

  @override
  String get moviesForYou => 'Filme für dich';

  @override
  String get mostAnticipated => 'Meisterwartete Serien';

  @override
  String get trendingMovies => 'Beliebte Filme';

  @override
  String get decideForMe => 'Keine Idee? Wir losen aus';

  @override
  String decideCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Zieh eine deiner $n Serien',
      one: 'Zieh deine $n Serie',
    );
    return '$_temp0';
  }

  @override
  String get decideNeedsTwo => 'Setz mindestens 2 Serien auf deine Merkliste';

  @override
  String watchedByCount(Object n) {
    return 'Von $n Leuten gesehen';
  }

  @override
  String get browse => 'Stöbern';

  @override
  String get tvShows => 'Serien';

  @override
  String get browseFailed => 'Titel konnten nicht geladen werden.';

  @override
  String get browseEmpty => 'Gerade gibt es hier nichts.';

  @override
  String get decide => 'Auslosen';

  @override
  String get decideEmpty => 'Setz mindestens 2 Serien\nauf deine Merkliste.';

  @override
  String get flipAgain => 'Noch einmal werfen';

  @override
  String get spinAgain => 'Noch einmal drehen';

  @override
  String get rollAgain => 'Noch einmal losen';

  @override
  String get pickIs => 'Und es wird…';

  @override
  String get spinning => 'Dreht sich…';

  @override
  String get flickWheel => 'Schubs das Rad an oder tippe auf Drehen';

  @override
  String get spin => 'Drehen';

  @override
  String showsInDrum(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Serien in der Trommel',
      one: '$n Serie in der Trommel',
    );
    return '$_temp0';
  }

  @override
  String get rolling => 'Wird gelost…';

  @override
  String get roll => 'Losen';

  @override
  String get flipping => 'Wird geworfen…';

  @override
  String get flip => 'Münze werfen';

  @override
  String get tonightWatching => 'Heute Abend schaust du';

  @override
  String get collection => 'Sammlung';

  @override
  String get noTapes => 'Noch keine Kassetten';

  @override
  String get noTapesHint =>
      'Verfolge Serien und Filme, um deine Regale zu füllen.';

  @override
  String tapesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Kassetten',
      one: '$n Kassette',
    );
    return '$_temp0';
  }

  @override
  String shelfRange(Object from, Object to, Object total) {
    return '$from–$to von $total';
  }

  @override
  String selectedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ausgewählt',
      one: '$n ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Auswahl aufheben';

  @override
  String get listView => 'Listenansicht';

  @override
  String get tileView => 'Kachelansicht';

  @override
  String get noShowsYet => 'Noch keine Serien';

  @override
  String get noMoviesYet => 'Noch keine Filme';

  @override
  String get addShowsHint =>
      'Füge unter Entdecken Serien hinzu, dann erscheinen sie hier.';

  @override
  String get addMoviesHint =>
      'Füge unter Entdecken Filme hinzu, dann erscheinen sie hier.';

  @override
  String removeTitles(Object titles) {
    return '$titles entfernen';
  }

  @override
  String get selectForRemoval => 'Zum Entfernen auswählen';

  @override
  String watchedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gesehen',
      one: '$n gesehen',
    );
    return '$_temp0';
  }

  @override
  String get next => 'Weiter';

  @override
  String get showMyPicks => 'Meine Vorschläge zeigen';

  @override
  String get quizGenresTitle => 'Was schaust du gern?';

  @override
  String get quizGenresHint =>
      'Wähl so viele du willst. Danach richten sich deine Vorschläge.';

  @override
  String get quizPlenty =>
      'Das reicht völlig. Wir kennen jetzt deinen Geschmack.';

  @override
  String get quizTap =>
      'Tippe auf einen Titel, dann schlagen wir ähnliche vor.';

  @override
  String quizProgress(Object percent) {
    return 'Geschmacksprofil $percent %. Mach weiter oder hör auf, wann du willst.';
  }

  @override
  String get quizTitlesTitle => 'Wähl ein paar Lieblinge';

  @override
  String get quizTitlesHint =>
      'Tippe auf Serien und Filme, die dir gefallen haben.';

  @override
  String get quizThreeBest => 'Am besten drei oder mehr.';

  @override
  String quizPicked(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ausgewählt.',
      one: '$n ausgewählt.',
    );
    return '$_temp0';
  }

  @override
  String likeTitle(Object title) {
    return 'Ähnlich wie $title';
  }

  @override
  String get tasteIntro =>
      'NextCue lernt aus dem, was du magst, bewertest und schaust. Hier kannst du es anpassen; die Vorschläge unter Entdecken ändern sich sofort.';

  @override
  String get tasteWeThink => 'Was dir wohl gefällt';

  @override
  String get tasteGenres => 'Deine Genres';

  @override
  String get tasteLoved => 'Titel, die du liebst';

  @override
  String get tasteLovedEmpty =>
      'Füge Lieblingstitel hinzu, und wir finden mehr davon.';

  @override
  String get tasteNotForYou => 'Nichts für dich';

  @override
  String get tasteNotForYouEmpty =>
      'Titel von hier und ähnliche werden seltener gezeigt.';

  @override
  String get tasteAlso => 'Wir lernen auch aus';

  @override
  String tasteSourceRated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Titel, die du mit 8 oder mehr bewertet hast',
      one: '$n Titel, den du mit 8 oder mehr bewertet hast',
    );
    return '$_temp0';
  }

  @override
  String get tasteSourceWatched => 'Die Serien, die du am meisten schaust';

  @override
  String get tasteSourceTrakt =>
      'Persönliche Vorschläge von Trakt, wenn es verbunden ist';

  @override
  String get tasteStart =>
      'Wähl unten ein paar Genres oder Titel, um loszulegen.';

  @override
  String tasteLess(Object genres) {
    return 'Weniger dein Fall: $genres';
  }

  @override
  String removeTitle(Object title) {
    return '$title entfernen';
  }

  @override
  String get tasteAddLoved => 'Eine Serie oder ein Film, den du liebst';

  @override
  String get tasteAddNot => 'Eine Serie oder ein Film, der nichts für dich ist';

  @override
  String get guest => 'Gast';

  @override
  String get tvTime => 'Serienzeit';

  @override
  String get episodesWatched => 'Gesehene Folgen';

  @override
  String get movieTime => 'Filmzeit';

  @override
  String get moviesWatched => 'Gesehene Filme';

  @override
  String get favouritesShelf => 'Favoritenregal';

  @override
  String get stats => 'Statistik';

  @override
  String get trackShowsHint => 'Verfolge Serien, dann siehst du sie hier';

  @override
  String get trackMoviesHint => 'Verfolge Filme, dann siehst du sie hier';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get inviteText => 'Verfolge mit mir Serien auf NextCue!';

  @override
  String get inviteCopied => 'Einladung kopiert';

  @override
  String get helpCenter => 'Hilfe';

  @override
  String get helpText =>
      '• Tippe auf das Häkchen neben einer Folge, um sie als gesehen zu markieren.\n• Halte eine Serie oder einen Film gedrückt für Schnellaktionen.\n• Zieh deine Merkliste nach unten, um deinen Verlauf zu sehen und Versehen rückgängig zu machen.\n• Mit + unter Entdecken landet ein Titel bei „Möchte ich sehen“.';

  @override
  String get helpCredit => 'Daten von TheTVDB.';

  @override
  String get gotIt => 'Verstanden';

  @override
  String get following => 'Folgst du';

  @override
  String get followers => 'Follower';

  @override
  String get months => 'Monate';

  @override
  String get daysAmount => 'Tage';

  @override
  String get hours => 'Stunden';

  @override
  String get searchFollowing => 'Gefolgte suchen';

  @override
  String get peopleYouFollow => 'Leute, denen du folgst';

  @override
  String get followsYou => 'Folgt dir';

  @override
  String get follow => 'Folgen';

  @override
  String get notifications => 'Benachrichtigungen';

  @override
  String get editProfile => 'Profil bearbeiten';

  @override
  String get female => 'Weiblich';

  @override
  String get male => 'Männlich';

  @override
  String get nonBinary => 'Nichtbinär';

  @override
  String get otherGender => 'Andere';

  @override
  String get preferNotToSay => 'Keine Angabe';

  @override
  String get birthYear => 'Geburtsjahr';

  @override
  String get gender => 'Geschlecht';

  @override
  String get personalInfo => 'Persönliche Angaben';

  @override
  String get onlyYouSee => 'Das siehst nur du.';

  @override
  String get saving => 'Wird gespeichert…';

  @override
  String get removing => 'Wird entfernt…';

  @override
  String get coverUpdated => 'Titelbild geändert';

  @override
  String get demoReadOnly => 'Das Demo-Profil kann nicht bearbeitet werden.';

  @override
  String get demoReadOnlyHint =>
      'Erstelle ein kostenloses Konto für dein eigenes Bild und Titelbild.';

  @override
  String get coverPhoto => 'Titelbild';

  @override
  String get coverSet => 'Bild aus einem deiner Titel';

  @override
  String get coverHint => 'Wähl ein Bild aus deinen Serien und Filmen';

  @override
  String get searchCountries => 'Länder suchen';

  @override
  String get chooseTitle => 'Titel wählen';

  @override
  String get coverNeedsTitles =>
      'Füge zuerst Serien oder Filme hinzu: Titelbilder stammen aus deren Bildern.';

  @override
  String get noTvdbArtwork => 'TVDB hat noch keine Bilder zu diesem Titel.';

  @override
  String artworkN(Object n) {
    return 'Bild $n';
  }

  @override
  String get profilePhoto => 'Profilbild';

  @override
  String get yourPhoto => 'Dein Foto';

  @override
  String get changePicture => 'Profilbild ändern';

  @override
  String get photoHintWeb =>
      'Datei wählen, hierher ziehen oder einfügen (Strg+V)';

  @override
  String get photoHintPhone => 'Aus deinen Fotos wählen';

  @override
  String get pictureUpdated => 'Profilbild geändert';

  @override
  String get photosFailed => 'Deine Fotos konnten nicht geöffnet werden.';

  @override
  String get checkingPicture => 'Dein Bild wird geprüft…';

  @override
  String get pictureRules =>
      'Jedes Bild deiner Wahl geht: du selbst, dein Haustier, eine Figur, ein Poster. Nicht erlaubt: Nacktheit, sexuelle oder brutale Inhalte, Selbstverletzung, Hass und extremistische Symbole.';

  @override
  String get pictureChecked =>
      'Jedes Bild wird automatisch von Cloudflare geprüft, bevor es erscheint. Cloudflare speichert es nicht.';

  @override
  String get pictureRefused => 'Bild nicht angenommen';

  @override
  String get pictureRefusedNotice =>
      'Die automatische Prüfung ist nicht perfekt. Wenn du meinst, dass sie falsch liegt, kann ein Mensch nachsehen.';

  @override
  String get askForReview => 'Manuelle Prüfung anfragen';

  @override
  String get sendingForReview => 'Wird zur Prüfung gesendet…';

  @override
  String get sentForReview => 'Zur Prüfung gesendet';

  @override
  String get sentForReviewBody =>
      'Zur Prüfung gesendet. Wird es genehmigt, ist es dein neues Profilbild; das Ergebnis siehst du unter Profilbild.';

  @override
  String get reviewPending =>
      'Dein letztes Bild wartet auf eine manuelle Prüfung.';

  @override
  String get reviewRejected =>
      'Dein Bild wurde von einem Menschen geprüft und nicht genehmigt.';

  @override
  String get dropPicture => 'Bild hierher ziehen\noder mit Strg+V einfügen';

  @override
  String get noFilePicker =>
      'Dieser Browser kann keine Dateiauswahl öffnen. Zieh ein Bild hierher oder füge es mit Strg+V ein.';

  @override
  String get chooseAnother => 'Anderes wählen';

  @override
  String get chooseFile => 'Datei wählen';

  @override
  String get refusedSexual => 'Dieses Bild wirkt zu freizügig oder sexuell.';

  @override
  String get refusedGore => 'Dieses Bild wirkt brutal oder blutig.';

  @override
  String get refusedHate =>
      'Dieses Bild zeigt anscheinend ein extremistisches Symbol.';

  @override
  String get refusedOther =>
      'Dieses Bild kann nicht als Profilbild verwendet werden.';

  @override
  String get pictureUnreadable =>
      'Diese Datei ist kein Bild, das wir lesen können.';

  @override
  String get pictureTooLarge => 'Dieses Bild ist zu groß.';

  @override
  String get pictureTooMany =>
      'Zu viele neue Bilder. Versuch es morgen wieder.';

  @override
  String get pictureCheckDown =>
      'Bilder können gerade nicht geprüft werden. Versuch es später noch einmal.';

  @override
  String get pictureGone =>
      'Dieses Bild ist nicht mehr verfügbar. Lade es noch einmal hoch.';

  @override
  String get profileNeedsOnline =>
      'Zum Bearbeiten des Profils brauchst du ein Online-Konto.';

  @override
  String get nextCueUnreachable =>
      'NextCue ist nicht erreichbar. Prüfe deine Verbindung.';

  @override
  String get account => 'Konto';

  @override
  String get app => 'App';

  @override
  String get identification => 'Identität';

  @override
  String get userId => 'Nutzer-ID';

  @override
  String get changePassword => 'Passwort ändern';

  @override
  String get currentPassword => 'Aktuelles Passwort';

  @override
  String get newPassword => 'Neues Passwort';

  @override
  String get passwordChanged => 'Passwort geändert';

  @override
  String get connectedApps => 'Verbundene Apps';

  @override
  String get traktDemo =>
      'Trakt gibt es im Demo-Konto nicht. Erstelle ein eigenes Konto, um es zu verbinden.';

  @override
  String get importFromApps => 'Aus anderen Apps importieren';

  @override
  String get importFromAppsHint =>
      'Hol deinen Verlauf aus TV Time, Letterboxd, IMDb und mehr, über Trakt';

  @override
  String get traktOff => 'Trakt ist in dieser Version nicht eingerichtet.';

  @override
  String get streamingServices => 'Streamingdienste';

  @override
  String get myServices => 'Meine Dienste';

  @override
  String get pickServices => 'Wähl deine Dienste';

  @override
  String get readPrivacy => 'Datenschutz & Rechtliches lesen';

  @override
  String get privateProfile => 'Privates Profil';

  @override
  String get privateProfileHint =>
      'Bei einem privaten Profil musst du Follower-Anfragen bestätigen. Nur Follower sehen deine Aktivität.';

  @override
  String get logOut => 'Abmelden';

  @override
  String get deleteAccount => 'Konto löschen';

  @override
  String get deleteAccountQ => 'Konto löschen?';

  @override
  String get deleteAccountBody =>
      'Dein Konto, dein Verlauf, deine Listen und Bewertungen werden auf allen Geräten endgültig gelöscht. Das lässt sich nicht rückgängig machen.';

  @override
  String get passwordToConfirm => 'Passwort zur Bestätigung';

  @override
  String get deleteFailed =>
      'Das Konto konnte nicht gelöscht werden. Versuch es noch einmal.';

  @override
  String get deleteForever => 'Endgültig löschen';

  @override
  String get language => 'Sprache';

  @override
  String get languageDevice => 'Wie auf diesem Gerät';

  @override
  String get languageHint =>
      'Titel bleiben auf Englisch. Beschreibungen erscheinen in deiner Sprache, wenn TheTVDB sie hat.';

  @override
  String get commentLanguages => 'Kommentarsprachen wählen';

  @override
  String get commentLanguagesHint =>
      'Standardmäßig siehst du Kommentare auf Englisch und in deiner Gerätesprache';

  @override
  String get theme => 'Design';

  @override
  String get themeSystem => 'Wie die Geräteeinstellung';

  @override
  String get themeLight => 'Helles Design';

  @override
  String get themeDark => 'Dunkles Design';

  @override
  String get accentColour => 'Akzentfarbe';

  @override
  String get purple => 'Lila';

  @override
  String get red => 'Rot';

  @override
  String get blue => 'Blau';

  @override
  String get green => 'Grün';

  @override
  String get yellow => 'Gelb';

  @override
  String get orange => 'Orange';

  @override
  String get pink => 'Pink';

  @override
  String get teal => 'Türkis';

  @override
  String get recommendations => 'Vorschläge';

  @override
  String get manageDisliked => 'Abgelehnte Serien und Filme verwalten';

  @override
  String get clearCache => 'Cache leeren';

  @override
  String get cacheCleared => 'Cache geleert';

  @override
  String get tvDataCredit => 'Seriendaten von TheTVDB';

  @override
  String get episodesToDisplay => 'Angezeigte Folgen';

  @override
  String get showingAllNetworks => 'Alle Sender werden gezeigt';

  @override
  String hidingNetworks(Object networks) {
    return 'Ausgeblendet: $networks';
  }

  @override
  String get hideWatched => 'Gesehene Folgen ausblenden';

  @override
  String get hideWatchedHint =>
      'Als gesehen markierte Folgen verschwinden aus Demnächst';

  @override
  String get notAvailableYet => 'Noch nicht verfügbar, kommt mit einem Update';

  @override
  String get showAll => 'Alle zeigen';

  @override
  String get noNetworks =>
      'Noch keine Sender. Verfolge Serien, dann erscheinen ihre Sender hier.';

  @override
  String get networksHint =>
      'Schalte einen Sender aus, um seine Folgen in Demnächst auszublenden.';

  @override
  String get networkNothing => 'Nichts geplant';

  @override
  String upcomingEpisodes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kommende Folgen',
      one: '$n kommende Folge',
    );
    return '$_temp0';
  }

  @override
  String get servicesFailed =>
      'Dienste konnten nicht geladen werden. Tippe, um es noch einmal zu versuchen.';

  @override
  String servicesIntro(Object country) {
    return 'Wähl die Dienste, die du bezahlst oder nutzt. Sie stehen bei „Wo läuft das?“ vorn. Dienste in $country.';
  }

  @override
  String get notConnected => 'Nicht verbunden';

  @override
  String get traktPerkSync =>
      'Verlauf, Bewertungen und Merkliste in beide Richtungen abgleichen';

  @override
  String get traktPerkDevices => 'Einmal verbinden, auf allen Geräten nutzen';

  @override
  String get traktPerkComments =>
      'Kommentare zu jedem Titel lesen und schreiben';

  @override
  String get traktPerkTaste => 'Bessere Vorschläge nach deinem Geschmack';

  @override
  String get connectTrakt => 'Mit Trakt verbinden';

  @override
  String get traktConnected => 'Trakt ist verbunden.';

  @override
  String traktConnectedAs(Object name) {
    return 'Verbunden als $name';
  }

  @override
  String get traktYourAccount => 'dein Trakt-Konto';

  @override
  String get syncingNow => 'Wird abgeglichen…';

  @override
  String get notSyncedYet => 'Noch nicht abgeglichen';

  @override
  String syncedAgo(Object ago) {
    return 'Abgeglichen $ago';
  }

  @override
  String get syncNow => 'Jetzt abgleichen';

  @override
  String changesWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Änderungen warten auf den Versand',
      one: '$n Änderung wartet auf den Versand',
    );
    return '$_temp0';
  }

  @override
  String get autoSync => 'Automatisch abgleichen';

  @override
  String get autoSyncOn =>
      'Änderungen werden in Sekunden abgeglichen; Trakt wird beim Öffnen der App und alle 15 Minuten geprüft';

  @override
  String get autoSyncOff =>
      'Es wird nichts abgeglichen, bis du auf Jetzt abgleichen tippst';

  @override
  String get whatToSync => 'Was abgeglichen wird';

  @override
  String get syncHistory => 'Folgen und Filme, die du geschaut hast';

  @override
  String get ratings => 'Bewertungen';

  @override
  String get syncRatings => 'Deine Sterne (1–10 auf Trakt)';

  @override
  String get watchlist => 'Merkliste';

  @override
  String get syncWatchlist => 'Serien und Filme für später';

  @override
  String get stoppedShows => 'Abgebrochene Serien';

  @override
  String get syncStopped => 'Auf Trakt als „dropped“';

  @override
  String get syncFavourites => 'Deine Favoriten auf Trakt';

  @override
  String get disconnectTrakt => 'Trakt trennen';

  @override
  String get disconnectTraktQ => 'Trakt trennen?';

  @override
  String get disconnectTraktBody =>
      'NextCue nutzt dein Trakt-Konto dann auf keinem Gerät mehr. Dein Verlauf auf Trakt bleibt erhalten.';

  @override
  String get disconnect => 'Trennen';

  @override
  String get traktDisconnected => 'Trakt getrennt.';

  @override
  String get traktLimitTitle => 'App-Limit bei Trakt erreicht';

  @override
  String get traktLimitBody =>
      'Dein Trakt-Konto hat schon so viele verbundene Apps, wie ein Gratiskonto erlaubt. Deshalb konnte sich NextCue nicht verbinden.';

  @override
  String get traktLimitYouCan => 'So kannst du NextCue verbinden:';

  @override
  String get traktLimitDisconnect =>
      'Trenne auf trakt.tv eine App, die du nicht mehr nutzt, und tippe dann wieder auf Mit Trakt verbinden.';

  @override
  String get traktLimitVip =>
      'Oder hol dir Trakt VIP, damit kannst du mehr Apps verbinden.';

  @override
  String get manageApps => 'Verbundene Apps verwalten';

  @override
  String get learnVip => 'Mehr über Trakt VIP';

  @override
  String get traktSupport =>
      'Soll NextCue ohne dieses Limit laufen? Deine Unterstützung hilft uns, die kostenpflichtige Trakt-API zu bezahlen. Damit fällt das Limit für alle weg. Danke für deine Unterstützung und dein Verständnis!';

  @override
  String get traktCodeExpired =>
      'Der Code ist abgelaufen. Versuch es noch einmal.';

  @override
  String get traktDenied => 'Der Zugriff wurde auf Trakt abgelehnt.';

  @override
  String get traktConnectTitle => 'Trakt verbinden';

  @override
  String traktOpenAndEnter(Object url) {
    return 'Öffne $url und gib diesen Code ein:';
  }

  @override
  String get traktWindowCloses =>
      'Dieses Fenster schließt sich, sobald du zustimmst.';

  @override
  String get traktCopyAndOpen => 'Code kopieren und Trakt öffnen';

  @override
  String get traktFailed => 'Anmeldung bei Trakt fehlgeschlagen.';

  @override
  String get traktCancelled => 'Anmeldung bei Trakt abgebrochen.';

  @override
  String get traktMismatch =>
      'Die Trakt-Anmeldung passte nicht. Versuch es noch einmal.';

  @override
  String get traktNotSetUp => 'Trakt ist nicht eingerichtet.';

  @override
  String get traktConnectFirst => 'Verbinde zuerst Trakt.';

  @override
  String get traktBusy =>
      'Trakt ist ausgelastet. Versuch es gleich noch einmal.';

  @override
  String get traktExpired =>
      'Die Trakt-Anmeldung ist abgelaufen. Verbinde dich neu.';

  @override
  String traktHttp(Object code) {
    return 'Trakt hat einen Fehler gemeldet ($code).';
  }

  @override
  String get traktUnreachable =>
      'Trakt ist gerade nicht erreichbar. Versuch es gleich noch einmal.';

  @override
  String get traktAccountLimit =>
      'Dein Trakt-Konto hat hier sein Limit erreicht. Trakt VIP erhöht es.';

  @override
  String get traktAppsLimit =>
      'Dein Trakt-Konto hat das Limit verbundener Apps erreicht.';

  @override
  String get traktUnknownTitle => 'Trakt kennt diesen Titel noch nicht.';

  @override
  String get syncTooMany =>
      'Gerade zu viele Anfragen. Der Abgleich startet bald von selbst neu.';

  @override
  String get syncProblem =>
      'Beim Abgleich gab es ein Problem. Er startet von selbst neu.';

  @override
  String get importTitle => 'Nimm deinen Verlauf mit';

  @override
  String get importIntro =>
      'Drei Schritte, etwa fünf Minuten. Trakt übernimmt den Import, NextCue holt sich alles von dort.';

  @override
  String get importStep1 => 'Exportiere deine Daten aus der alten App';

  @override
  String get importStep1Body =>
      'Bei den meisten Apps kannst du deinen Verlauf als Datei herunterladen. Wähl unten deine App, um zu sehen, wo.';

  @override
  String get importStep2 => 'Importiere die Datei bei Trakt';

  @override
  String get importStep2Body =>
      'Melde dich auf trakt.tv an, öffne Settings, dann Data, und wähl unter Import deine alte App. Trakt ordnet Serien und Filme für dich zu.';

  @override
  String get importOpenTrakt => 'Trakt-Import öffnen';

  @override
  String get importStep3Sync => 'NextCue abgleichen';

  @override
  String get importStep3Connect => 'Trakt in NextCue verbinden';

  @override
  String get importStep3SyncBody =>
      'Komm zurück und tippe auf Jetzt abgleichen. NextCue führt Verlauf, Bewertungen und Merkliste von Trakt mit dem zusammen, was du hier schon verfolgst. Nichts wird gelöscht.';

  @override
  String get importStep3ConnectBody =>
      'Verbinde Trakt in den Einstellungen. Beim ersten Mal werden Verlauf, Bewertungen und Merkliste von Trakt mit dem zusammengeführt, was du hier schon verfolgst. Nichts wird gelöscht.';

  @override
  String get importNote =>
      'Große Importe brauchen bei Trakt etwas Zeit. Fehlt etwas, gleich später noch einmal ab.';

  @override
  String get importSyncing => 'Abgleich mit Trakt läuft…';

  @override
  String get importGoConnect => 'Zu Trakt verbinden';

  @override
  String get importExportData => 'Meine Daten exportieren';

  @override
  String get importSaved => 'history.csv gespeichert';

  @override
  String get importApps => 'Apps';

  @override
  String get importData => 'Daten';

  @override
  String get importWord => 'Import';

  @override
  String get connected => 'Verbunden';

  @override
  String get importTvTime =>
      'Fordere bei TV Time eine Kopie deiner Daten an (Einstellungen oder Support-Seite, „download my data“). Du bekommst eine Datei per E-Mail.';

  @override
  String get importLetterboxd =>
      'Settings, dann Import & Export, dann Export your data.';

  @override
  String get importImdb =>
      'Deine Ratings oder Watchlist, dann das Menü, dann Export.';

  @override
  String get importNetflix =>
      'Account, Profile, Viewing activity, dann Download all (ganz unten auf der Seite).';

  @override
  String get statEpisodeTime => 'Zeit mit Folgen';

  @override
  String get statEpisodes => 'Gesehene Folgen insgesamt';

  @override
  String statAcross(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'In $n Serien',
      one: 'In $n Serie',
    );
    return '$_temp0';
  }

  @override
  String get statMostWatched => 'Meistgesehene Serien';

  @override
  String get statShowsByStatus => 'Serien nach Status';

  @override
  String get statAddedShows => 'Hinzugefügte Serien';

  @override
  String get statInLibrary => 'In deiner Bibliothek';

  @override
  String get statMovieTime => 'Zeit mit Filmen';

  @override
  String statOfLibrary(Object n) {
    return 'Von $n in deiner Bibliothek';
  }

  @override
  String get statMoviesByStatus => 'Filme nach Status';

  @override
  String get statNothing => 'Du verfolgst noch nichts.';

  @override
  String get advertisement => 'Werbung';

  @override
  String get sponsored => 'Gesponsert';
}
