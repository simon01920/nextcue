// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get cancel => 'Anuluj';

  @override
  String get close => 'Zamknij';

  @override
  String get save => 'Zapisz';

  @override
  String get remove => 'Usuń';

  @override
  String get undo => 'Cofnij';

  @override
  String get skip => 'Pomiń';

  @override
  String get back => 'Wstecz';

  @override
  String get add => 'Dodaj';

  @override
  String get share => 'Udostępnij';

  @override
  String get reload => 'Wczytaj ponownie';

  @override
  String get loading => 'Wczytywanie…';

  @override
  String get notSet => 'Nie ustawiono';

  @override
  String get loadingFailed => 'Nie udało się wczytać.';

  @override
  String get errorTryAgain => 'Coś poszło nie tak. Spróbuj ponownie.';

  @override
  String errorWithCode(Object code) {
    return 'Nie udało się ($code). Spróbuj ponownie.';
  }

  @override
  String get unknown => 'Nieznane';

  @override
  String get show => 'Serial';

  @override
  String get shows => 'Seriale';

  @override
  String get movie => 'Film';

  @override
  String get movies => 'Filmy';

  @override
  String get series => 'Serial';

  @override
  String get explore => 'Odkrywaj';

  @override
  String get profile => 'Profil';

  @override
  String get settings => 'Ustawienia';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Hasło';

  @override
  String get username => 'Nazwa użytkownika';

  @override
  String get country => 'Kraj';

  @override
  String get comments => 'Komentarze';

  @override
  String get privacy => 'Prywatność';

  @override
  String get today => 'Dziś';

  @override
  String get yesterday => 'Wczoraj';

  @override
  String get earlier => 'Wcześniej';

  @override
  String get justNow => 'przed chwilą';

  @override
  String minutesAgo(Object n) {
    return '$n min temu';
  }

  @override
  String hoursAgo(Object n) {
    return '$n godz. temu';
  }

  @override
  String daysAgo(Object n) {
    return '$n dni temu';
  }

  @override
  String monthsAgo(Object n) {
    return '$n mies. temu';
  }

  @override
  String get nowShort => 'teraz';

  @override
  String minutesShort(Object n) {
    return '$n min';
  }

  @override
  String hoursShort(Object n) {
    return '$n godz.';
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
      other: '$n seriali',
      many: '$n seriali',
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
      other: '$n filmów',
      many: '$n filmów',
      few: '$n filmy',
      one: '$n film',
    );
    return '$_temp0';
  }

  @override
  String episodeN(Object n) {
    return 'Odcinek $n';
  }

  @override
  String seasonN(Object n) {
    return 'Sezon $n';
  }

  @override
  String seasonsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sezonów',
      many: '$n sezonów',
      few: '$n sezony',
      one: '$n sezon',
    );
    return '$_temp0';
  }

  @override
  String get watching => 'Oglądam';

  @override
  String get planToWatch => 'Chcę obejrzeć';

  @override
  String get completed => 'Obejrzane';

  @override
  String get stopped => 'Porzucone';

  @override
  String get notStarted => 'Nierozpoczęte';

  @override
  String get watchLater => 'Obejrzę później';

  @override
  String get notAdded => 'Nie dodano';

  @override
  String get newEpisode => 'Nowy odcinek';

  @override
  String get statusEnded => 'Zakończony';

  @override
  String get statusContinuing => 'W emisji';

  @override
  String get statusUpcoming => 'Zapowiedziany';

  @override
  String get statusReleased => 'Wydany';

  @override
  String get statusAnnounced => 'Ogłoszony';

  @override
  String get statusInProduction => 'W produkcji';

  @override
  String get statusCancelled => 'Anulowany';

  @override
  String get genreAction => 'Akcja';

  @override
  String get genreAdventure => 'Przygodowy';

  @override
  String get genreAnimation => 'Animacja';

  @override
  String get genreAnime => 'Anime';

  @override
  String get genreChildren => 'Dla dzieci';

  @override
  String get genreComedy => 'Komedia';

  @override
  String get genreCrime => 'Kryminał';

  @override
  String get genreDocumentary => 'Dokument';

  @override
  String get genreDrama => 'Dramat';

  @override
  String get genreFamily => 'Familijny';

  @override
  String get genreFantasy => 'Fantasy';

  @override
  String get genreFood => 'Kulinaria';

  @override
  String get genreGameShow => 'Teleturniej';

  @override
  String get genreHistory => 'Historyczny';

  @override
  String get genreHorror => 'Horror';

  @override
  String get genreMartialArts => 'Sztuki walki';

  @override
  String get genreMiniSeries => 'Miniserial';

  @override
  String get genreMusic => 'Muzyka';

  @override
  String get genreMusical => 'Musical';

  @override
  String get genreMystery => 'Tajemnica';

  @override
  String get genreNews => 'Wiadomości';

  @override
  String get genrePsychological => 'Psychologiczny';

  @override
  String get genreReality => 'Reality show';

  @override
  String get genreRomance => 'Romans';

  @override
  String get genreSciFi => 'Sci-fi';

  @override
  String get genreSliceOfLife => 'Okruchy życia';

  @override
  String get genreSoap => 'Telenowela';

  @override
  String get genreSport => 'Sport';

  @override
  String get genreSupernatural => 'Nadprzyrodzone';

  @override
  String get genreSuspense => 'Suspens';

  @override
  String get genreTalkShow => 'Talk-show';

  @override
  String get genreThriller => 'Thriller';

  @override
  String get genreTravel => 'Podróże';

  @override
  String get genreWar => 'Wojenny';

  @override
  String get genreWestern => 'Western';

  @override
  String get introTitle1a => 'Śledź mądrzej.';

  @override
  String get introTitle1b => 'Wiesz, co dalej.';

  @override
  String get introBody1 =>
      'NextCue to dom dla twoich seriali i filmów. Zawsze dokładnie wiesz, który odcinek jest następny.';

  @override
  String get introTitle2a => 'Przesuń. Obejrzane.';

  @override
  String get introTitle2b => 'Gotowe.';

  @override
  String get introBody2 =>
      'Jedno przesunięcie oznacza odcinek jako obejrzany, przesunięcie z powrotem to cofa. Nadążanie nigdy nie było tak szybkie.';

  @override
  String get introTitle3a => 'Nie możesz wybrać?';

  @override
  String get introTitle3b => 'Zakręć kołem.';

  @override
  String get introBody3 =>
      'Niech koło albo rzut monetą wybierze z twojej listy coś na wieczór. Oglądaj, zamiast szukać.';

  @override
  String get introTitle4a => 'Twoja półka.';

  @override
  String get introTitle4b => 'Twoje statystyki.';

  @override
  String get introBody4 =>
      'Obejrzane tytuły ustawiają się na kolekcjonerskiej półce, a każdy odcinek tworzy twoje osobiste statystyki i wykresy.';

  @override
  String get introContinue => 'Dalej';

  @override
  String get introJoin => 'Dołącz';

  @override
  String introLegal(Object terms, Object privacy) {
    return 'Przechodząc dalej, akceptujesz dokumenty: $terms i $privacy.';
  }

  @override
  String get introTerms => 'Regulamin';

  @override
  String get introPrivacy => 'Polityka prywatności';

  @override
  String get tagline => 'Śledź każdy serial. Niczego nie przegap.';

  @override
  String get displayName => 'Nazwa wyświetlana';

  @override
  String get logIn => 'Zaloguj się';

  @override
  String get register => 'Zarejestruj się';

  @override
  String get createAccount => 'Utwórz konto';

  @override
  String get continueWithApple => 'Kontynuuj z Apple';

  @override
  String get continueWithGoogle => 'Kontynuuj z Google';

  @override
  String get forgotPassword => 'Nie pamiętasz hasła?';

  @override
  String get enterEmailFirst => 'Wpisz powyżej swój e-mail i dotknij ponownie.';

  @override
  String resetLinkSent(Object email) {
    return 'Jeśli dla $email istnieje konto, link do zmiany hasła jest już w drodze.';
  }

  @override
  String get haveAccount => 'Masz już konto?';

  @override
  String get noAccount => 'Nie masz konta?';

  @override
  String get tryDemo => 'Wypróbuj demo';

  @override
  String get tryDemoHint => 'Gotowe konto z serialami do obejrzenia';

  @override
  String get hidePassword => 'Ukryj hasło';

  @override
  String get showPassword => 'Pokaż hasło';

  @override
  String get ruleLength => 'Co najmniej 8 znaków';

  @override
  String get ruleUpper => 'Wielka litera';

  @override
  String get ruleLower => 'Mała litera';

  @override
  String get ruleNumber => 'Cyfra';

  @override
  String get ruleNoName => 'Bez części twojego imienia lub e-maila';

  @override
  String passwordNeeds(Object rules) {
    return 'Hasło musi spełniać: $rules.';
  }

  @override
  String get authNeedsOnline => 'Do tego potrzebne jest konto online.';

  @override
  String get authCancelled => 'Logowanie anulowane.';

  @override
  String get authInvalidEmail => 'Wpisz poprawny adres e-mail.';

  @override
  String get authShortPassword => 'Hasło musi mieć co najmniej 6 znaków.';

  @override
  String get authEmailTaken => 'Konto z tym adresem e-mail już istnieje.';

  @override
  String get authNoAccount =>
      'Nie ma konta z tym adresem e-mail, najpierw się zarejestruj.';

  @override
  String get authWrongPassword => 'Nieprawidłowe hasło.';

  @override
  String get authNotSignedIn => 'Nie zalogowano.';

  @override
  String get authGoogleFailed =>
      'Logowanie przez Google nie powiodło się. Spróbuj ponownie.';

  @override
  String get authNotAllowedHere => 'Z tego adresu nie można się zalogować.';

  @override
  String get authWeakPassword => 'To hasło jest za słabe.';

  @override
  String get authLinkUsed =>
      'Ten link wygasł albo został już użyty. Poproś o nowy e-mail.';

  @override
  String get authLoginAgain =>
      'Ze względów bezpieczeństwa wyloguj się, zaloguj ponownie i spróbuj jeszcze raz.';

  @override
  String get authEmailSentRecently =>
      'E-mail wysłaliśmy niedawno. Sprawdź skrzynkę albo poczekaj minutę.';

  @override
  String get authWrongLogin => 'Nieprawidłowy e-mail lub hasło.';

  @override
  String get authDisabled => 'To konto zostało zablokowane.';

  @override
  String get authTooManyTries =>
      'Za dużo prób. Poczekaj chwilę i spróbuj ponownie.';

  @override
  String get authNoConnection =>
      'Brak połączenia. Sprawdź sieć i spróbuj ponownie.';

  @override
  String get authMethodOff =>
      'Ten sposób logowania nie jest jeszcze włączony w aplikacji.';

  @override
  String get authUsePassword => 'Ten e-mail ma już konto. Zaloguj się hasłem.';

  @override
  String get authAllowPopups =>
      'Zezwól tej stronie na wyskakujące okna i spróbuj ponownie.';

  @override
  String get authEmailConfirmed =>
      'E-mail potwierdzony. Zaloguj się, aby przejść dalej.';

  @override
  String get authNameLength => 'Nazwa może mieć od 1 do 40 znaków.';

  @override
  String get authSessionExpired => 'Twoja sesja wygasła. Zaloguj się ponownie.';

  @override
  String get emailNotSent => 'Nie udało się wysłać e-maila. Spróbuj ponownie.';

  @override
  String get codeNotSent => 'Nie udało się wysłać kodu.';

  @override
  String get codeNotChecked =>
      'Nie udało się sprawdzić kodu. Spróbuj ponownie.';

  @override
  String codeWait(Object seconds) {
    return 'Poczekaj $seconds s, zanim poprosisz o kolejny kod.';
  }

  @override
  String get codeTooManyToday => 'Na dziś to już za dużo kodów. Spróbuj jutro.';

  @override
  String get codeAskFirst => 'Najpierw poproś o nowy kod.';

  @override
  String get codeExpiredAsk => 'Ten kod wygasł. Poproś o nowy.';

  @override
  String get codeTooManyTries => 'Za dużo błędnych prób. Poproś o nowy kod.';

  @override
  String codeWrong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ten kod jest błędny. Zostało $n prób.',
      many: 'Ten kod jest błędny. Zostało $n prób.',
      few: 'Ten kod jest błędny. Zostały $n próby.',
      one: 'Ten kod jest błędny. Została $n próba.',
    );
    return '$_temp0';
  }

  @override
  String get verifyTitle => 'Potwierdź swój e-mail';

  @override
  String get verifySixDigits => 'Wpisz wszystkie 6 cyfr kodu.';

  @override
  String get verifyYourAddress => 'twój adres';

  @override
  String verifyCodeResent(Object email) {
    return 'Nowy kod wysłaliśmy na $email.';
  }

  @override
  String verifyLinkResent(Object email, Object button) {
    return 'Link potwierdzający wysłaliśmy na $email. Otwórz go, a potem dotknij „$button”.';
  }

  @override
  String verifyLinkIntro(Object email) {
    return 'Link potwierdzający wysłaliśmy na $email. Otwórz go na tym urządzeniu i wróć tutaj. Jeśli go nie widzisz, sprawdź spam.';
  }

  @override
  String verifyCodeIntro(Object email) {
    return '6-cyfrowy kod wysłaliśmy na $email. Wpisz go poniżej. Jeśli go nie widzisz, sprawdź spam.';
  }

  @override
  String get verifyOpenedLink => 'Link jest otwarty';

  @override
  String get verifyNotYet =>
      'Jeszcze nie potwierdzono. Najpierw otwórz link z e-maila.';

  @override
  String get confirm => 'Potwierdź';

  @override
  String verifySendAgainIn(Object seconds) {
    return 'Wyślij ponownie za $seconds s';
  }

  @override
  String get verifySendAgain => 'Wyślij e-mail ponownie';

  @override
  String get verifyOtherAccount => 'Użyj innego konta';

  @override
  String get watchList => 'Moja lista';

  @override
  String get upcoming => 'Wkrótce';

  @override
  String get watchlistEmpty => 'Twoja lista jest pusta!';

  @override
  String get watchlistEmptyHint => 'Dodaj seriale, które chcesz obejrzeć.';

  @override
  String get browseAllShows => 'Przeglądaj wszystkie seriale';

  @override
  String get browseAllMovies => 'Przeglądaj wszystkie filmy';

  @override
  String get continueWatching => 'Oglądaj dalej';

  @override
  String get staleShows => 'Dawno nieoglądane';

  @override
  String get allFiltered => 'Filtr ukrył wszystko';

  @override
  String get allFilteredHint => 'Zmień filtr stacji w Ustawienia > Wkrótce.';

  @override
  String get filterNetworks => 'Filtruj stacje';

  @override
  String get nothingUpcoming => 'Na razie nic nowego!';

  @override
  String get nothingUpcomingHint =>
      'Tu pojawią się odcinki seriali, które śledzisz.';

  @override
  String get thisWeek => 'W tym tygodniu';

  @override
  String get later => 'Później';

  @override
  String get scrollUpForHistory =>
      'Przewiń w górę, aby zobaczyć ostatnio oglądane';

  @override
  String get nothingAiring => 'Tego dnia nic nie leci.';

  @override
  String caughtUpCount(Object n) {
    return 'Na bieżąco ($n)';
  }

  @override
  String get allCaughtUp => 'Na bieżąco';

  @override
  String unwatchedSnack(Object title, Object episode) {
    return '$title $episode: oznaczono jako nieobejrzane';
  }

  @override
  String watchedSnack(Object title, Object episode) {
    return '$title $episode: oznaczono jako obejrzane';
  }

  @override
  String get latest => 'Najnowsze';

  @override
  String get days => 'Dni';

  @override
  String get unwatch => 'Nieobejrzane';

  @override
  String get upcomingMoviesEmpty => 'Lista nadchodzących filmów jest pusta!';

  @override
  String get upcomingMoviesHint => 'Dodaj filmy, które chcesz obejrzeć.';

  @override
  String get watchNext => 'Następne';

  @override
  String get watchHistory => 'Historia oglądania';

  @override
  String get historyEmpty =>
      'Nic tu jeszcze nie ma.\nPojawią się tu odhaczone odcinki, aby można było cofnąć pomyłki.';

  @override
  String historyLast(Object n) {
    return 'Ostatnie odcinki: $n';
  }

  @override
  String get historyAll => 'To wszystko, co masz obejrzane';

  @override
  String historySeeAll(Object n) {
    return 'Cała historia ($n)';
  }

  @override
  String watchedAgo(Object ago) {
    return 'Obejrzane $ago';
  }

  @override
  String get markNotWatched => 'Oznacz jako nieobejrzane';

  @override
  String get markedNotWatched => 'Oznaczono jako nieobejrzane';

  @override
  String markEpisodeWatched(Object episode) {
    return 'Oznacz $episode jako obejrzany';
  }

  @override
  String get unwatchLast => 'Cofnij ostatni odcinek';

  @override
  String markAllWatched(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Oznacz wszystkie $n odcinków jako obejrzane',
      many: 'Oznacz wszystkie $n odcinków jako obejrzane',
      few: 'Oznacz wszystkie $n odcinki jako obejrzane',
      one: 'Oznacz $n odcinek jako obejrzany',
    );
    return '$_temp0';
  }

  @override
  String get clearHistoryOfTitle => 'Wyczyść historię tego tytułu';

  @override
  String get addFavourite => 'Dodaj do ulubionych';

  @override
  String get removeFavourite => 'Usuń z ulubionych';

  @override
  String shelfFull(Object n) {
    return 'Półka ulubionych jest pełna ($n). Najpierw coś z niej zdejmij.';
  }

  @override
  String get openDetails => 'Otwórz szczegóły';

  @override
  String get removeFromLists => 'Usuń z moich list';

  @override
  String episodesOf(Object watched, Object total) {
    return '$watched z $total odcinków';
  }

  @override
  String episodesWatchedOf(Object watched, Object total) {
    return 'Obejrzane odcinki: $watched z $total';
  }

  @override
  String get status => 'Status';

  @override
  String removedFromLists(Object title) {
    return '$title: usunięto z twoich list';
  }

  @override
  String addedToPlan(Object title) {
    return '$title: dodano do Chcę obejrzeć';
  }

  @override
  String get removeShowQ => 'Usunąć ten serial?';

  @override
  String get removeMovieQ => 'Usunąć ten film?';

  @override
  String removeManyQ(Object titles) {
    return 'Usunąć $titles?';
  }

  @override
  String removeSure(Object titles) {
    return 'Na pewno chcesz usunąć $titles ze swojej biblioteki?';
  }

  @override
  String removeKeepQ(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Masz obejrzanych $n odcinków.',
      many: 'Masz obejrzanych $n odcinków.',
      few: 'Masz obejrzane $n odcinki.',
      one: 'Masz obejrzany $n odcinek.',
    );
    return '$_temp0 Zostawić je w historii i statystykach, czy też usunąć?';
  }

  @override
  String get keepHistory => 'Zostaw historię';

  @override
  String get deleteEpisodes => 'Usuń odcinki';

  @override
  String removedTitles(Object titles) {
    return 'Usunięto: $titles';
  }

  @override
  String removedTitlesHistory(Object titles) {
    return 'Usunięto razem z obejrzanymi odcinkami: $titles';
  }

  @override
  String get upNext => 'Następne';

  @override
  String episodeMarkedWatched(Object episode) {
    return '$episode: oznaczono jako obejrzane';
  }

  @override
  String get markWatched => 'Oznacz jako obejrzane';

  @override
  String get markedWatched => 'Oznaczono jako obejrzane';

  @override
  String get watchedRewind => 'Obejrzane. Nie zapomnij przewinąć.';

  @override
  String get tape => 'Kaseta';

  @override
  String get tapeHint => 'Dotknij dwukrotnie, aby obejrzeć';

  @override
  String get tapeTurnHint => 'Kaseta. Przeciągnij w bok, aby obrócić.';

  @override
  String get tapeTurned => 'Obrócono';

  @override
  String get tapeFront => 'Przód';

  @override
  String get tapeSpine => 'Grzbiet';

  @override
  String get tapeOpenSide => 'Otwarty bok, naklejka kasety';

  @override
  String get tapeBack => 'Tył';

  @override
  String tapeDegrees(Object n) {
    return '$n stopni';
  }

  @override
  String tapeNext(Object episode) {
    return 'następny $episode';
  }

  @override
  String get favourites => 'Ulubione';

  @override
  String get favouritesEmpty =>
      'Dotknij serca przy serialu lub filmie, a jego kaseta trafi na półkę.';

  @override
  String get about => 'Informacje';

  @override
  String get episodes => 'Odcinki';

  @override
  String get more => 'Więcej';

  @override
  String get startWatching => 'Zacznij oglądać';

  @override
  String get customize => 'Dostosuj';

  @override
  String get takeOffShelf => 'Zdejmij z półki';

  @override
  String get addToShelf => 'Dodaj na półkę ulubionych';

  @override
  String get stopWatching => 'Przestań oglądać';

  @override
  String get removeShow => 'Usuń serial';

  @override
  String get removeMovie => 'Usuń film';

  @override
  String shareTitle(Object title) {
    return '$title – śledzę w NextCue';
  }

  @override
  String get copied => 'Skopiowano do schowka';

  @override
  String get changePoster => 'Zmień plakat';

  @override
  String get changeBanner => 'Zmień baner';

  @override
  String get cast => 'Obsada';

  @override
  String get peopleAlsoWatched => 'Inni oglądali też';

  @override
  String get whereToWatch => 'Gdzie obejrzeć';

  @override
  String get lookingUp => 'Szukamy…';

  @override
  String get offersFailed => 'Teraz nie można sprawdzić. Spróbuj później.';

  @override
  String notOnJustWatch(Object country) {
    return 'Brak na JustWatch dla kraju: $country';
  }

  @override
  String get dataFromJustWatch => 'Dane z JustWatch';

  @override
  String get offerStream => 'Stream';

  @override
  String get offerFree => 'Za darmo';

  @override
  String get offerRent => 'Wypożycz';

  @override
  String get offerBuy => 'Kup';

  @override
  String get offerYours => 'Twoje';

  @override
  String get offerYourService => 'twój serwis';

  @override
  String get askInterestShow => 'Co najbardziej interesuje cię w tym serialu?';

  @override
  String get askInterestMovie => 'Co najbardziej interesuje cię w tym filmie?';

  @override
  String get pickAny => 'Wybierz dowolne';

  @override
  String get interestCast => 'Obsada';

  @override
  String get interestPremise => 'Pomysł';

  @override
  String get interestCreators => 'Twórcy';

  @override
  String get interestNetwork => 'Stacja/platforma';

  @override
  String get interestStudio => 'Studio';

  @override
  String get interestFranchise => 'Seria lub uniwersum';

  @override
  String get interestReviews => 'Recenzje';

  @override
  String get interestFriend => 'Polecenie od znajomych';

  @override
  String get askRecommend => 'Czy to polecasz?';

  @override
  String get yes => 'Tak';

  @override
  String get maybe => 'Może';

  @override
  String get no => 'Nie';

  @override
  String get showInfo => 'O serialu';

  @override
  String get movieInfo => 'O filmie';

  @override
  String addedByShow(Object n) {
    return 'Ten serial dodało $n osób';
  }

  @override
  String addedByMovie(Object n) {
    return 'Ten film dodało $n osób';
  }

  @override
  String traktRating(Object rating, Object votes) {
    return 'Ocena na Trakt $rating na 10, głosów: $votes';
  }

  @override
  String get continueTracking => 'Śledź dalej';

  @override
  String get allEpisodes => 'Wszystkie odcinki';

  @override
  String markedUnwatchedX(Object what) {
    return '$what: oznaczono jako nieobejrzane';
  }

  @override
  String markedWatchedX(Object what) {
    return '$what: oznaczono jako obejrzane';
  }

  @override
  String get whereWatched => 'Gdzie to oglądasz?';

  @override
  String get whereTheater => 'Kino';

  @override
  String get whereOther => 'Inne';

  @override
  String get whereUnofficial => 'Nieoficjalnie';

  @override
  String get rateShow => 'Oceń ten serial';

  @override
  String get rateMovie => 'Oceń ten film';

  @override
  String get showRating => 'Ocena serialu';

  @override
  String get movieRating => 'Ocena filmu';

  @override
  String get noArtwork => 'Brak innych grafik.';

  @override
  String get posterUpdated => 'Plakat zmieniony';

  @override
  String get bannerUpdated => 'Baner zmieniony';

  @override
  String get selected => 'Wybrano';

  @override
  String get spoilersAhead => 'Uwaga, spoilery';

  @override
  String get spoilersBody =>
      'Ten odcinek nie jest jeszcze oznaczony jako obejrzany, a w dyskusji mowa o wszystkim, co się w nim dzieje.\n\nNajpierw oznacz go jako obejrzany albo zajrzyj na własne ryzyko.';

  @override
  String get notYet => 'Jeszcze nie';

  @override
  String get peekAnyway => 'Zajrzyj mimo to';

  @override
  String get markAsWatched => 'Oznacz jako obejrzany';

  @override
  String get watched => 'Obejrzane';

  @override
  String get notWatched => 'Nieobejrzane';

  @override
  String get markToRate =>
      'Oznacz odcinek jako obejrzany, aby go ocenić, zareagować i wybrać ulubioną postać.';

  @override
  String get watchedOn => 'Oglądane na';

  @override
  String get devicePhone => 'Telefon';

  @override
  String get deviceTablet => 'Tablet';

  @override
  String get deviceLaptop => 'Laptop';

  @override
  String get rateBad => 'Słabe';

  @override
  String get rateOk => 'OK';

  @override
  String get rateGood => 'Dobre';

  @override
  String get rateGreat => 'Świetne';

  @override
  String get rateWow => 'Wow';

  @override
  String get rateEpisode => 'Oceń ten odcinek';

  @override
  String get episodeRating => 'Ocena odcinka';

  @override
  String get rating => 'Ocena';

  @override
  String get notRated => 'bez oceny';

  @override
  String starsOf(Object n) {
    return '$n na 5 gwiazdek';
  }

  @override
  String get howFeel => 'Jakie wrażenia?';

  @override
  String get feelShocked => 'Szok';

  @override
  String get feelFrustrated => 'Frustracja';

  @override
  String get feelSad => 'Smutek';

  @override
  String get feelReflective => 'Zaduma';

  @override
  String get feelTouched => 'Wzruszenie';

  @override
  String get feelAmused => 'Ubaw';

  @override
  String get feelScared => 'Strach';

  @override
  String get feelBored => 'Nuda';

  @override
  String get feelUnderstood => 'Zrozumienie';

  @override
  String get feelThrilled => 'Zachwyt';

  @override
  String get feelConfused => 'Dezorientacja';

  @override
  String get feelTense => 'Napięcie';

  @override
  String get favoriteQ => 'Kto był twoim faworytem?';

  @override
  String get episodeInfo => 'O odcinku';

  @override
  String get noSynopsis => 'Na razie brak opisu.';

  @override
  String get pullForDiscussion => 'Pociągnij w górę, aby przejść do dyskusji';

  @override
  String get discussionLocked => 'Dyskusja zablokowana';

  @override
  String get discussionLockedHint =>
      'Najpierw dokończ odcinek, tu są spoilery.';

  @override
  String get unlockDiscussion => 'Odblokuj dyskusję';

  @override
  String get discussion => 'Dyskusja';

  @override
  String get write => 'Napisz';

  @override
  String get commentsFailed =>
      'Nie udało się wczytać komentarzy. Spróbuj później.';

  @override
  String get noEpisodeComments => 'Ten odcinek nie ma jeszcze komentarzy.';

  @override
  String get commentMinWords => 'Napisz co najmniej 5 słów.';

  @override
  String get commentDemo =>
      'Do komentowania potrzebne jest własne konto. Konto demo służy tylko do rozejrzenia się.';

  @override
  String get commentConnectTitle => 'Połącz Trakt, aby dołączyć';

  @override
  String get commentConnectBody =>
      'Komentarze, odpowiedzi i polubienia są publikowane przez twoje konto Trakt. Połącz je raz w Ustawieniach.';

  @override
  String get notNow => 'Nie teraz';

  @override
  String get openSettings => 'Otwórz Ustawienia';

  @override
  String get postFailed => 'Nie udało się opublikować. Spróbuj ponownie.';

  @override
  String get addComment => 'Dodaj komentarz';

  @override
  String replyTo(Object user) {
    return 'Odpowiedz: $user';
  }

  @override
  String get commentRules =>
      'Pojawi się na Trakt, po angielsku. Co najmniej 5 słów.';

  @override
  String get commentHint => 'Co o tym myślisz?';

  @override
  String commentReview(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n słów',
      many: '$n słów',
      few: '$n słowa',
      one: '$n słowo',
    );
    return '$_temp0: Trakt opublikuje to jako recenzję.';
  }

  @override
  String get containsSpoilers => 'Zawiera spoilery';

  @override
  String get containsSpoilersHint => 'Inni zobaczą go dopiero po dotknięciu.';

  @override
  String get posting => 'Wysyłanie…';

  @override
  String get post => 'Opublikuj';

  @override
  String get fromTrakt => 'z Trakt';

  @override
  String get writeComment => 'Napisz komentarz';

  @override
  String get sortBy => 'Sortuj według';

  @override
  String get popular => 'Popularne';

  @override
  String get newest => 'Najnowsze';

  @override
  String get noComments => 'Na razie brak komentarzy.';

  @override
  String get spoilerTap => 'Spoiler · dotknij, aby pokazać';

  @override
  String get review => 'Recenzja';

  @override
  String ratedOf(Object n) {
    return 'ocena $n/10';
  }

  @override
  String get like => 'Lubię to';

  @override
  String get unlike => 'Już nie lubię';

  @override
  String get reply => 'Odpowiedz';

  @override
  String get repliesFailed => 'Nie udało się wczytać odpowiedzi.';

  @override
  String repliesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n odpowiedzi',
      many: '$n odpowiedzi',
      few: '$n odpowiedzi',
      one: '$n odpowiedź',
    );
    return '$_temp0';
  }

  @override
  String get traktUser => 'Użytkownik Trakt';

  @override
  String get feed => 'Aktualności';

  @override
  String get discover => 'Odkryj';

  @override
  String get activity => 'Aktywność';

  @override
  String get search => 'Szukaj';

  @override
  String get searchShowsMovies => 'Szukaj seriali i filmów';

  @override
  String get showsAndMovies => 'Seriale i filmy';

  @override
  String get users => 'Użytkownicy';

  @override
  String get groups => 'Grupy';

  @override
  String get keepTyping => 'Pisz dalej…';

  @override
  String get sorry => 'Przykro nam!';

  @override
  String noMatchesFor(Object query) {
    return 'Nic nie znaleźliśmy dla „$query”';
  }

  @override
  String get noMatches => 'Brak wyników';

  @override
  String get trendingFallback => 'Tytuł popularny w tym tygodniu na NextCue.';

  @override
  String get tasteProfile => 'Twój gust';

  @override
  String get tastePersonalise => 'Dopasuj polecane';

  @override
  String get tasteIn30s => 'Powiedz nam w 30 sekund, co lubisz';

  @override
  String favouritesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ulubionych',
      many: '$n ulubionych',
      few: '$n ulubione',
      one: '$n ulubiony',
    );
    return '$_temp0';
  }

  @override
  String get topShowsForYou => 'Najlepsze seriale dla ciebie';

  @override
  String get moviesForYou => 'Filmy dla ciebie';

  @override
  String get mostAnticipated => 'Najbardziej oczekiwane seriale';

  @override
  String get trendingMovies => 'Popularne filmy';

  @override
  String get decideForMe => 'Nie możesz wybrać? Wylosujemy';

  @override
  String decideCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Wylosuj jeden ze swoich $n seriali',
      many: 'Wylosuj jeden ze swoich $n seriali',
      few: 'Wylosuj jeden ze swoich $n seriali',
      one: 'Wylosuj swój $n serial',
    );
    return '$_temp0';
  }

  @override
  String get decideNeedsTwo => 'Dodaj do listy co najmniej 2 seriale';

  @override
  String watchedByCount(Object n) {
    return 'Obejrzało $n osób';
  }

  @override
  String get browse => 'Przeglądaj';

  @override
  String get tvShows => 'Seriale';

  @override
  String get browseFailed => 'Nie udało się wczytać tytułów.';

  @override
  String get browseEmpty => 'Teraz nic tu nie ma.';

  @override
  String get decide => 'Losuj';

  @override
  String get decideEmpty => 'Dodaj do swojej listy\nco najmniej 2 seriale.';

  @override
  String get flipAgain => 'Rzuć ponownie';

  @override
  String get spinAgain => 'Zakręć ponownie';

  @override
  String get rollAgain => 'Losuj ponownie';

  @override
  String get pickIs => 'I wypadło na…';

  @override
  String get spinning => 'Kręci się…';

  @override
  String get flickWheel => 'Popchnij koło albo dotknij Zakręć';

  @override
  String get spin => 'Zakręć';

  @override
  String showsInDrum(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n seriali w bębnie',
      many: '$n seriali w bębnie',
      few: '$n seriale w bębnie',
      one: '$n serial w bębnie',
    );
    return '$_temp0';
  }

  @override
  String get rolling => 'Losowanie…';

  @override
  String get roll => 'Losuj';

  @override
  String get flipping => 'Rzut…';

  @override
  String get flip => 'Rzuć monetą';

  @override
  String get tonightWatching => 'Dziś wieczorem oglądasz';

  @override
  String get collection => 'Kolekcja';

  @override
  String get noTapes => 'Na razie brak kaset';

  @override
  String get noTapesHint => 'Śledź seriale i filmy, aby zapełnić półki.';

  @override
  String tapesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kaset',
      many: '$n kaset',
      few: '$n kasety',
      one: '$n kaseta',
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
      other: 'Wybrano $n',
      many: 'Wybrano $n',
      few: 'Wybrano $n',
      one: 'Wybrano $n',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Wyczyść wybór';

  @override
  String get listView => 'Widok listy';

  @override
  String get tileView => 'Widok kafelków';

  @override
  String get noShowsYet => 'Na razie brak seriali';

  @override
  String get noMoviesYet => 'Na razie brak filmów';

  @override
  String get addShowsHint => 'Dodaj seriale w Odkrywaj, a pojawią się tutaj.';

  @override
  String get addMoviesHint => 'Dodaj filmy w Odkrywaj, a pojawią się tutaj.';

  @override
  String removeTitles(Object titles) {
    return 'Usuń $titles';
  }

  @override
  String get selectForRemoval => 'Wybierz do usunięcia';

  @override
  String watchedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n obejrzanych',
      many: '$n obejrzanych',
      few: '$n obejrzane',
      one: '$n obejrzany',
    );
    return '$_temp0';
  }

  @override
  String get next => 'Dalej';

  @override
  String get showMyPicks => 'Pokaż propozycje';

  @override
  String get quizGenresTitle => 'Co lubisz oglądać?';

  @override
  String get quizGenresHint =>
      'Wybierz, ile chcesz. Na tej podstawie NextCue poleca tytuły.';

  @override
  String get quizPlenty => 'W zupełności wystarczy. Znamy już twój gust.';

  @override
  String get quizTap => 'Dotknij tytułu, a zaproponujemy kilka podobnych.';

  @override
  String quizProgress(Object percent) {
    return 'Profil gustu: $percent%. Wybieraj dalej albo zakończ w dowolnej chwili.';
  }

  @override
  String get quizTitlesTitle => 'Wybierz kilka ulubionych';

  @override
  String get quizTitlesHint =>
      'Dotknij seriali i filmów, które ci się podobały.';

  @override
  String get quizThreeBest => 'Najlepiej trzy lub więcej.';

  @override
  String quizPicked(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Wybrano $n.',
      many: 'Wybrano $n.',
      few: 'Wybrano $n.',
      one: 'Wybrano $n.',
    );
    return '$_temp0';
  }

  @override
  String likeTitle(Object title) {
    return 'Podobne do $title';
  }

  @override
  String get tasteIntro =>
      'NextCue uczy się z tego, co lubisz, oceniasz i oglądasz. Tu możesz to dostroić, a polecane w Odkrywaj zmienią się od razu.';

  @override
  String get tasteWeThink => 'Co naszym zdaniem lubisz';

  @override
  String get tasteGenres => 'Twoje gatunki';

  @override
  String get tasteLoved => 'Tytuły, które uwielbiasz';

  @override
  String get tasteLovedEmpty =>
      'Dodaj ulubione tytuły, a znajdziemy więcej podobnych.';

  @override
  String get tasteNotForYou => 'Nie dla ciebie';

  @override
  String get tasteNotForYouEmpty =>
      'Tytuły stąd i podobne do nich będą pokazywane rzadziej.';

  @override
  String get tasteAlso => 'Uczymy się też z';

  @override
  String tasteSourceRated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tytułów z oceną 8 lub wyższą',
      many: '$n tytułów z oceną 8 lub wyższą',
      few: '$n tytuły z oceną 8 lub wyższą',
      one: '$n tytuł z oceną 8 lub wyższą',
    );
    return '$_temp0';
  }

  @override
  String get tasteSourceWatched => 'Seriale, które oglądasz najczęściej';

  @override
  String get tasteSourceTrakt =>
      'Osobiste propozycje z Trakt, gdy jest połączony';

  @override
  String get tasteStart =>
      'Na początek wybierz poniżej kilka gatunków lub tytułów.';

  @override
  String tasteLess(Object genres) {
    return 'Mniej lubisz: $genres';
  }

  @override
  String removeTitle(Object title) {
    return 'Usuń $title';
  }

  @override
  String get tasteAddLoved => 'Serial lub film, który uwielbiasz';

  @override
  String get tasteAddNot => 'Serial lub film, który nie jest dla ciebie';

  @override
  String get guest => 'Gość';

  @override
  String get tvTime => 'Czas z serialami';

  @override
  String get episodesWatched => 'Obejrzane odcinki';

  @override
  String get movieTime => 'Czas z filmami';

  @override
  String get moviesWatched => 'Obejrzane filmy';

  @override
  String get favouritesShelf => 'Półka ulubionych';

  @override
  String get stats => 'Statystyki';

  @override
  String get trackShowsHint => 'Śledź seriale, a zobaczysz je tutaj';

  @override
  String get trackMoviesHint => 'Śledź filmy, a zobaczysz je tutaj';

  @override
  String get edit => 'Edytuj';

  @override
  String get inviteText => 'Śledź ze mną seriale na NextCue!';

  @override
  String get inviteCopied => 'Zaproszenie skopiowane';

  @override
  String get helpCenter => 'Pomoc';

  @override
  String get helpText =>
      '• Dotknij znacznika przy odcinku, aby oznaczyć go jako obejrzany.\n• Przytrzymaj serial lub film, aby zobaczyć szybkie akcje.\n• Pociągnij listę w dół, aby zobaczyć historię oglądania i cofnąć pomyłki.\n• Przycisk + w Odkrywaj dodaje tytuł do Chcę obejrzeć.';

  @override
  String get helpCredit => 'Dane dostarcza TheTVDB.';

  @override
  String get gotIt => 'Rozumiem';

  @override
  String get following => 'Obserwujesz';

  @override
  String get followers => 'Obserwujący';

  @override
  String get months => 'Miesiące';

  @override
  String get daysAmount => 'Dni';

  @override
  String get hours => 'Godziny';

  @override
  String get searchFollowing => 'Szukaj wśród obserwowanych';

  @override
  String get peopleYouFollow => 'Osoby, które obserwujesz';

  @override
  String get followsYou => 'Obserwuje cię';

  @override
  String get follow => 'Obserwuj';

  @override
  String get notifications => 'Powiadomienia';

  @override
  String get editProfile => 'Edytuj profil';

  @override
  String get female => 'Kobieta';

  @override
  String get male => 'Mężczyzna';

  @override
  String get nonBinary => 'Niebinarne';

  @override
  String get otherGender => 'Inna';

  @override
  String get preferNotToSay => 'Wolę nie podawać';

  @override
  String get birthYear => 'Rok urodzenia';

  @override
  String get gender => 'Płeć';

  @override
  String get personalInfo => 'Dane osobowe';

  @override
  String get onlyYouSee => 'Widzisz je tylko ty.';

  @override
  String get saving => 'Zapisywanie…';

  @override
  String get removing => 'Usuwanie…';

  @override
  String get coverUpdated => 'Okładka zmieniona';

  @override
  String get demoReadOnly => 'Profilu demo nie można edytować.';

  @override
  String get demoReadOnlyHint =>
      'Utwórz darmowe konto, aby ustawić własne zdjęcie i okładkę.';

  @override
  String get coverPhoto => 'Zdjęcie w tle';

  @override
  String get coverSet => 'Grafika z jednego z twoich tytułów';

  @override
  String get coverHint => 'Wybierz grafikę ze swoich seriali i filmów';

  @override
  String get searchCountries => 'Szukaj kraju';

  @override
  String get chooseTitle => 'Wybierz tytuł';

  @override
  String get coverNeedsTitles =>
      'Najpierw dodaj seriale lub filmy: okładki pochodzą z ich grafik.';

  @override
  String get noTvdbArtwork => 'TVDB nie ma jeszcze grafik dla tego tytułu.';

  @override
  String artworkN(Object n) {
    return 'Grafika $n';
  }

  @override
  String get profilePhoto => 'Zdjęcie profilowe';

  @override
  String get yourPhoto => 'Twoje zdjęcie';

  @override
  String get changePicture => 'Zmień zdjęcie profilowe';

  @override
  String get photoHintWeb => 'Wybierz plik, przeciągnij go lub wklej (Ctrl+V)';

  @override
  String get photoHintPhone => 'Wybierz ze swoich zdjęć';

  @override
  String get pictureUpdated => 'Zdjęcie profilowe zmienione';

  @override
  String get photosFailed => 'Nie udało się otworzyć zdjęć.';

  @override
  String get checkingPicture => 'Sprawdzamy twoje zdjęcie…';

  @override
  String get pictureRules =>
      'Możesz użyć dowolnego obrazu: siebie, zwierzaka, postaci, plakatu. Niedozwolone: nagość, treści seksualne lub drastyczne, samookaleczenia, nienawiść i symbole ekstremistyczne.';

  @override
  String get pictureChecked =>
      'Każdy obraz jest automatycznie sprawdzany przez Cloudflare, zanim się pojawi. Cloudflare go nie przechowuje.';

  @override
  String get pictureRefused => 'Zdjęcie odrzucone';

  @override
  String get pictureRefusedNotice =>
      'Automatyczna kontrola nie jest idealna. Jeśli uważasz, że się pomyliła, może to sprawdzić człowiek.';

  @override
  String get askForReview => 'Poproś o ręczne sprawdzenie';

  @override
  String get sendingForReview => 'Wysyłanie do sprawdzenia…';

  @override
  String get sentForReview => 'Wysłano do sprawdzenia';

  @override
  String get sentForReviewBody =>
      'Wysłano do sprawdzenia. Po zatwierdzeniu będzie to twoje zdjęcie profilowe; wynik zobaczysz przy pozycji Zdjęcie profilowe.';

  @override
  String get reviewPending =>
      'Twoje ostatnie zdjęcie czeka na ręczne sprawdzenie.';

  @override
  String get reviewRejected =>
      'Twoje zdjęcie sprawdził człowiek i go nie zatwierdził.';

  @override
  String get dropPicture => 'Upuść tu zdjęcie\nlub wklej je przez Ctrl+V';

  @override
  String get noFilePicker =>
      'Ta przeglądarka nie może otworzyć wyboru plików. Przeciągnij tu zdjęcie lub wklej je przez Ctrl+V.';

  @override
  String get chooseAnother => 'Wybierz inne';

  @override
  String get chooseFile => 'Wybierz plik';

  @override
  String get refusedSexual =>
      'To zdjęcie wygląda na zbyt odważne lub seksualne.';

  @override
  String get refusedGore => 'To zdjęcie wygląda na drastyczne lub krwawe.';

  @override
  String get refusedHate => 'Na tym zdjęciu jest chyba symbol ekstremistyczny.';

  @override
  String get refusedOther => 'Tego zdjęcia nie można użyć jako profilowego.';

  @override
  String get pictureUnreadable =>
      'Ten plik nie jest obrazem, który umiemy odczytać.';

  @override
  String get pictureTooLarge => 'To zdjęcie jest za duże.';

  @override
  String get pictureTooMany => 'Za dużo nowych zdjęć. Spróbuj jutro.';

  @override
  String get pictureCheckDown =>
      'Teraz nie można sprawdzić zdjęć. Spróbuj później.';

  @override
  String get pictureGone =>
      'To zdjęcie nie jest już dostępne. Prześlij je ponownie.';

  @override
  String get profileNeedsOnline =>
      'Do edycji profilu potrzebne jest konto online.';

  @override
  String get nextCueUnreachable => 'Brak połączenia z NextCue. Sprawdź sieć.';

  @override
  String get account => 'Konto';

  @override
  String get app => 'Aplikacja';

  @override
  String get identification => 'Dane konta';

  @override
  String get userId => 'ID użytkownika';

  @override
  String get changePassword => 'Zmień hasło';

  @override
  String get currentPassword => 'Obecne hasło';

  @override
  String get newPassword => 'Nowe hasło';

  @override
  String get passwordChanged => 'Hasło zmienione';

  @override
  String get connectedApps => 'Połączone aplikacje';

  @override
  String get traktDemo =>
      'Trakt nie jest dostępny na koncie demo. Utwórz własne konto, aby go połączyć.';

  @override
  String get importFromApps => 'Import z innych aplikacji';

  @override
  String get importFromAppsHint =>
      'Przenieś historię z TV Time, Letterboxd, IMDb i innych przez Trakt';

  @override
  String get traktOff => 'Trakt nie jest skonfigurowany w tej wersji.';

  @override
  String get streamingServices => 'Serwisy streamingowe';

  @override
  String get myServices => 'Moje serwisy';

  @override
  String get pickServices => 'Wybierz serwisy, które masz';

  @override
  String get readPrivacy => 'Przeczytaj o prywatności i zasadach';

  @override
  String get privateProfile => 'Profil prywatny';

  @override
  String get privateProfileHint =>
      'Przy prywatnym profilu musisz zatwierdzać prośby o obserwowanie. Twoją aktywność widzą tylko obserwujący.';

  @override
  String get logOut => 'Wyloguj się';

  @override
  String get deleteAccount => 'Usuń konto';

  @override
  String get deleteAccountQ => 'Usunąć konto?';

  @override
  String get deleteAccountBody =>
      'Twoje konto, historia, listy i oceny zostaną trwale usunięte na wszystkich urządzeniach. Tego nie można cofnąć.';

  @override
  String get passwordToConfirm => 'Hasło dla potwierdzenia';

  @override
  String get deleteFailed => 'Nie udało się usunąć konta. Spróbuj ponownie.';

  @override
  String get deleteForever => 'Usuń na zawsze';

  @override
  String get language => 'Język';

  @override
  String get languageDevice => 'Jak na tym urządzeniu';

  @override
  String get languageHint =>
      'Tytuły pozostają po angielsku. Opisy są w twoim języku, jeśli TheTVDB je ma.';

  @override
  String get commentLanguages => 'Wybierz języki komentarzy';

  @override
  String get commentLanguagesHint =>
      'Domyślnie komentarze są po angielsku i w języku urządzenia';

  @override
  String get theme => 'Wygląd';

  @override
  String get themeSystem => 'Zgodnie z ustawieniem urządzenia';

  @override
  String get themeLight => 'Tryb jasny';

  @override
  String get themeDark => 'Tryb ciemny';

  @override
  String get accentColour => 'Kolor akcentu';

  @override
  String get purple => 'Fioletowy';

  @override
  String get red => 'Czerwony';

  @override
  String get blue => 'Niebieski';

  @override
  String get green => 'Zielony';

  @override
  String get yellow => 'Żółty';

  @override
  String get orange => 'Pomarańczowy';

  @override
  String get pink => 'Różowy';

  @override
  String get teal => 'Turkusowy';

  @override
  String get recommendations => 'Polecane';

  @override
  String get manageDisliked => 'Zarządzaj nielubianymi serialami i filmami';

  @override
  String get clearCache => 'Wyczyść pamięć podręczną';

  @override
  String get cacheCleared => 'Pamięć podręczna wyczyszczona';

  @override
  String get tvDataCredit => 'Dane o serialach z TheTVDB';

  @override
  String get episodesToDisplay => 'Wyświetlane odcinki';

  @override
  String get showingAllNetworks => 'Widoczne są wszystkie stacje';

  @override
  String hidingNetworks(Object networks) {
    return 'Ukryte: $networks';
  }

  @override
  String get hideWatched => 'Ukryj obejrzane odcinki';

  @override
  String get hideWatchedHint =>
      'Odcinki oznaczone jako obejrzane znikają z Wkrótce';

  @override
  String get notAvailableYet =>
      'Jeszcze niedostępne, pojawi się w aktualizacji';

  @override
  String get showAll => 'Pokaż wszystkie';

  @override
  String get noNetworks =>
      'Na razie brak stacji. Śledź seriale, a ich stacje pojawią się tutaj.';

  @override
  String get networksHint => 'Wyłącz stację, aby ukryć jej odcinki w Wkrótce.';

  @override
  String get networkNothing => 'Nic w planach';

  @override
  String upcomingEpisodes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nadchodzących odcinków',
      many: '$n nadchodzących odcinków',
      few: '$n nadchodzące odcinki',
      one: '$n nadchodzący odcinek',
    );
    return '$_temp0';
  }

  @override
  String get servicesFailed =>
      'Nie udało się wczytać serwisów. Dotknij, aby spróbować ponownie.';

  @override
  String servicesIntro(Object country) {
    return 'Wybierz serwisy, za które płacisz lub z których korzystasz. W Gdzie obejrzeć będą na początku. Serwisy w kraju: $country.';
  }

  @override
  String get notConnected => 'Nie połączono';

  @override
  String get traktPerkSync =>
      'Dwustronna synchronizacja historii, ocen i listy';

  @override
  String get traktPerkDevices =>
      'Połącz raz, działa na wszystkich urządzeniach';

  @override
  String get traktPerkComments => 'Czytaj i pisz komentarze do każdego tytułu';

  @override
  String get traktPerkTaste => 'Lepsze propozycje według twojego gustu';

  @override
  String get connectTrakt => 'Połącz z Trakt';

  @override
  String get traktConnected => 'Trakt połączony.';

  @override
  String traktConnectedAs(Object name) {
    return 'Połączono jako $name';
  }

  @override
  String get traktYourAccount => 'twoje konto Trakt';

  @override
  String get syncingNow => 'Synchronizacja…';

  @override
  String get notSyncedYet => 'Jeszcze nie zsynchronizowano';

  @override
  String syncedAgo(Object ago) {
    return 'Zsynchronizowano $ago';
  }

  @override
  String get syncNow => 'Synchronizuj teraz';

  @override
  String changesWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n zmian czeka na wysłanie',
      many: '$n zmian czeka na wysłanie',
      few: '$n zmiany czekają na wysłanie',
      one: '$n zmiana czeka na wysłanie',
    );
    return '$_temp0';
  }

  @override
  String get autoSync => 'Automatyczna synchronizacja';

  @override
  String get autoSyncOn =>
      'Zmiany synchronizują się w kilka sekund, a Trakt jest sprawdzany przy otwarciu aplikacji i co 15 minut';

  @override
  String get autoSyncOff =>
      'Nic się nie synchronizuje, dopóki nie dotkniesz Synchronizuj teraz';

  @override
  String get whatToSync => 'Co synchronizować';

  @override
  String get syncHistory => 'Odcinki i filmy, które masz obejrzane';

  @override
  String get ratings => 'Oceny';

  @override
  String get syncRatings => 'Twoje gwiazdki (1–10 na Trakt)';

  @override
  String get watchlist => 'Do obejrzenia';

  @override
  String get syncWatchlist => 'Seriale i filmy na później';

  @override
  String get stoppedShows => 'Porzucone seriale';

  @override
  String get syncStopped => 'Na Trakt jako „dropped”';

  @override
  String get syncFavourites => 'Twoje ulubione na Trakt';

  @override
  String get disconnectTrakt => 'Odłącz Trakt';

  @override
  String get disconnectTraktQ => 'Odłączyć Trakt?';

  @override
  String get disconnectTraktBody =>
      'NextCue przestanie używać twojego konta Trakt na wszystkich urządzeniach. Historia na Trakt zostanie.';

  @override
  String get disconnect => 'Odłącz';

  @override
  String get traktDisconnected => 'Trakt odłączony.';

  @override
  String get traktLimitTitle => 'Limit aplikacji na Trakt';

  @override
  String get traktLimitBody =>
      'Twoje konto Trakt ma już tyle połączonych aplikacji, na ile pozwala darmowe konto, dlatego Trakt nie pozwolił połączyć NextCue.';

  @override
  String get traktLimitYouCan => 'Aby połączyć NextCue, możesz:';

  @override
  String get traktLimitDisconnect =>
      'Odłączyć na trakt.tv aplikację, z której już nie korzystasz, i ponownie dotknąć Połącz z Trakt.';

  @override
  String get traktLimitVip =>
      'Albo wykupić Trakt VIP, który pozwala połączyć więcej aplikacji.';

  @override
  String get manageApps => 'Zarządzaj połączonymi aplikacjami';

  @override
  String get learnVip => 'Więcej o Trakt VIP';

  @override
  String get traktSupport =>
      'Chcesz NextCue bez tego limitu? Twoje wsparcie pomaga nam opłacić płatne API Trakt, które znosi limit dla wszystkich. Dziękujemy za wsparcie i wyrozumiałość!';

  @override
  String get traktCodeExpired => 'Kod wygasł. Spróbuj ponownie.';

  @override
  String get traktDenied => 'Odmówiono dostępu na Trakt.';

  @override
  String get traktConnectTitle => 'Połącz Trakt';

  @override
  String traktOpenAndEnter(Object url) {
    return 'Otwórz $url i wpisz ten kod:';
  }

  @override
  String get traktWindowCloses => 'To okno zamknie się po zatwierdzeniu.';

  @override
  String get traktCopyAndOpen => 'Skopiuj kod i otwórz Trakt';

  @override
  String get traktFailed => 'Logowanie do Trakt nie powiodło się.';

  @override
  String get traktCancelled => 'Logowanie do Trakt zostało anulowane.';

  @override
  String get traktMismatch =>
      'Logowanie do Trakt się nie zgadza. Spróbuj ponownie.';

  @override
  String get traktNotSetUp => 'Trakt nie jest skonfigurowany.';

  @override
  String get traktConnectFirst => 'Najpierw połącz Trakt.';

  @override
  String get traktBusy => 'Trakt jest zajęty. Spróbuj za chwilę.';

  @override
  String get traktExpired => 'Logowanie do Trakt wygasło. Połącz ponownie.';

  @override
  String traktHttp(Object code) {
    return 'Trakt zwrócił błąd ($code).';
  }

  @override
  String get traktUnreachable =>
      'Trakt jest teraz niedostępny. Spróbuj za chwilę.';

  @override
  String get traktAccountLimit =>
      'Twoje konto Trakt osiągnęło tu swój limit. Trakt VIP go podnosi.';

  @override
  String get traktAppsLimit =>
      'Twoje konto Trakt osiągnęło limit połączonych aplikacji.';

  @override
  String get traktUnknownTitle => 'Trakt jeszcze nie zna tego tytułu.';

  @override
  String get syncTooMany =>
      'Teraz jest za dużo zapytań. Synchronizacja wkrótce się powtórzy.';

  @override
  String get syncProblem =>
      'Wystąpił problem z synchronizacją. Powtórzy się automatycznie.';

  @override
  String get importTitle => 'Zabierz ze sobą historię oglądania';

  @override
  String get importIntro =>
      'Trzy kroki, około pięciu minut. Import robi Trakt, a NextCue pobiera wszystko stamtąd.';

  @override
  String get importStep1 => 'Wyeksportuj dane ze starej aplikacji';

  @override
  String get importStep1Body =>
      'Większość aplikacji pozwala pobrać historię jako plik. Wybierz poniżej swoją, aby zobaczyć, gdzie go znaleźć.';

  @override
  String get importStep2 => 'Zaimportuj plik na Trakt';

  @override
  String get importStep2Body =>
      'Zaloguj się na trakt.tv, otwórz Settings, potem Data i w sekcji Import wybierz starą aplikację. Trakt sam dopasuje seriale i filmy.';

  @override
  String get importOpenTrakt => 'Otwórz import na Trakt';

  @override
  String get importStep3Sync => 'Zsynchronizuj NextCue';

  @override
  String get importStep3Connect => 'Połącz Trakt w NextCue';

  @override
  String get importStep3SyncBody =>
      'Wróć tu i dotknij Synchronizuj teraz. NextCue połączy historię, oceny i listę z Trakt z tym, co już tu śledzisz. Nic nie zostanie usunięte.';

  @override
  String get importStep3ConnectBody =>
      'Połącz Trakt w Ustawieniach. Przy pierwszym połączeniu historia, oceny i lista z Trakt połączą się z tym, co już tu śledzisz. Nic nie zostanie usunięte.';

  @override
  String get importNote =>
      'Duży import może chwilę potrwać. Jeśli czegoś brakuje, zsynchronizuj ponownie później.';

  @override
  String get importSyncing => 'Synchronizacja z Trakt…';

  @override
  String get importGoConnect => 'Przejdź do połączenia Trakt';

  @override
  String get importExportData => 'Eksportuj moje dane';

  @override
  String get importSaved => 'Zapisano history.csv';

  @override
  String get importApps => 'Aplikacje';

  @override
  String get importData => 'Dane';

  @override
  String get importWord => 'Import';

  @override
  String get connected => 'Połączono';

  @override
  String get importTvTime =>
      'Poproś TV Time o kopię swoich danych (w ustawieniach lub na stronie pomocy, „download my data”). Wyślą ci plik e-mailem.';

  @override
  String get importLetterboxd =>
      'Settings, potem Import & Export, potem Export your data.';

  @override
  String get importImdb =>
      'Twoje Ratings lub Watchlist, potem menu, potem Export.';

  @override
  String get importNetflix =>
      'Account, Profile, Viewing activity, potem Download all (na dole strony).';

  @override
  String get statEpisodeTime => 'Czas spędzony z odcinkami';

  @override
  String get statEpisodes => 'Obejrzane odcinki łącznie';

  @override
  String statAcross(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'W $n serialach',
      many: 'W $n serialach',
      few: 'W $n serialach',
      one: 'W $n serialu',
    );
    return '$_temp0';
  }

  @override
  String get statMostWatched => 'Najczęściej oglądane seriale';

  @override
  String get statShowsByStatus => 'Seriale według statusu';

  @override
  String get statAddedShows => 'Dodane seriale';

  @override
  String get statInLibrary => 'W twojej bibliotece';

  @override
  String get statMovieTime => 'Czas spędzony z filmami';

  @override
  String statOfLibrary(Object n) {
    return 'Z $n w twojej bibliotece';
  }

  @override
  String get statMoviesByStatus => 'Filmy według statusu';

  @override
  String get statNothing => 'Jeszcze niczego nie śledzisz.';

  @override
  String get advertisement => 'Reklama';

  @override
  String get sponsored => 'Sponsorowane';
}
