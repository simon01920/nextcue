// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get cancel => 'Annulla';

  @override
  String get close => 'Chiudi';

  @override
  String get save => 'Salva';

  @override
  String get remove => 'Rimuovi';

  @override
  String get undo => 'Annulla';

  @override
  String get skip => 'Salta';

  @override
  String get back => 'Indietro';

  @override
  String get add => 'Aggiungi';

  @override
  String get share => 'Condividi';

  @override
  String get reload => 'Ricarica';

  @override
  String get loading => 'Caricamento…';

  @override
  String get notSet => 'Non impostato';

  @override
  String get loadingFailed => 'Caricamento non riuscito.';

  @override
  String get errorTryAgain => 'Qualcosa è andato storto. Riprova.';

  @override
  String errorWithCode(Object code) {
    return 'Non ha funzionato ($code). Riprova.';
  }

  @override
  String get unknown => 'Sconosciuto';

  @override
  String get show => 'Serie';

  @override
  String get shows => 'Serie';

  @override
  String get movie => 'Film';

  @override
  String get movies => 'Film';

  @override
  String get series => 'Serie';

  @override
  String get explore => 'Esplora';

  @override
  String get profile => 'Profilo';

  @override
  String get settings => 'Impostazioni';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get username => 'Nome utente';

  @override
  String get country => 'Paese';

  @override
  String get comments => 'Commenti';

  @override
  String get privacy => 'Privacy';

  @override
  String get today => 'Oggi';

  @override
  String get yesterday => 'Ieri';

  @override
  String get earlier => 'Prima';

  @override
  String get justNow => 'proprio ora';

  @override
  String minutesAgo(Object n) {
    return '$n min fa';
  }

  @override
  String hoursAgo(Object n) {
    return '$n h fa';
  }

  @override
  String daysAgo(Object n) {
    return '$n g fa';
  }

  @override
  String monthsAgo(Object n) {
    return '$n mesi fa';
  }

  @override
  String get nowShort => 'ora';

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
    return '$n g';
  }

  @override
  String showsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n serie',
      one: '$n serie',
    );
    return '$_temp0';
  }

  @override
  String moviesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n film',
      one: '$n film',
    );
    return '$_temp0';
  }

  @override
  String episodeN(Object n) {
    return 'Episodio $n';
  }

  @override
  String seasonN(Object n) {
    return 'Stagione $n';
  }

  @override
  String seasonsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n stagioni',
      one: '$n stagione',
    );
    return '$_temp0';
  }

  @override
  String get watching => 'In corso';

  @override
  String get planToWatch => 'Da vedere';

  @override
  String get completed => 'Completato';

  @override
  String get stopped => 'Interrotto';

  @override
  String get notStarted => 'Non iniziato';

  @override
  String get watchLater => 'Guarda più tardi';

  @override
  String get notAdded => 'Non aggiunto';

  @override
  String get newEpisode => 'Nuovo episodio';

  @override
  String get statusEnded => 'Conclusa';

  @override
  String get statusContinuing => 'In corso';

  @override
  String get statusUpcoming => 'In arrivo';

  @override
  String get statusReleased => 'Uscito';

  @override
  String get statusAnnounced => 'Annunciato';

  @override
  String get statusInProduction => 'In produzione';

  @override
  String get statusCancelled => 'Cancellato';

  @override
  String get genreAction => 'Azione';

  @override
  String get genreAdventure => 'Avventura';

  @override
  String get genreAnimation => 'Animazione';

  @override
  String get genreAnime => 'Anime';

  @override
  String get genreChildren => 'Bambini';

  @override
  String get genreComedy => 'Commedia';

  @override
  String get genreCrime => 'Poliziesco';

  @override
  String get genreDocumentary => 'Documentario';

  @override
  String get genreDrama => 'Drammatico';

  @override
  String get genreFamily => 'Famiglia';

  @override
  String get genreFantasy => 'Fantasy';

  @override
  String get genreFood => 'Cucina';

  @override
  String get genreGameShow => 'Quiz';

  @override
  String get genreHistory => 'Storico';

  @override
  String get genreHorror => 'Horror';

  @override
  String get genreMartialArts => 'Arti marziali';

  @override
  String get genreMiniSeries => 'Miniserie';

  @override
  String get genreMusic => 'Musica';

  @override
  String get genreMusical => 'Musical';

  @override
  String get genreMystery => 'Mistero';

  @override
  String get genreNews => 'Notizie';

  @override
  String get genrePsychological => 'Psicologico';

  @override
  String get genreReality => 'Reality';

  @override
  String get genreRomance => 'Romantico';

  @override
  String get genreSciFi => 'Fantascienza';

  @override
  String get genreSliceOfLife => 'Vita quotidiana';

  @override
  String get genreSoap => 'Soap opera';

  @override
  String get genreSport => 'Sport';

  @override
  String get genreSupernatural => 'Soprannaturale';

  @override
  String get genreSuspense => 'Suspense';

  @override
  String get genreTalkShow => 'Talk show';

  @override
  String get genreThriller => 'Thriller';

  @override
  String get genreTravel => 'Viaggi';

  @override
  String get genreWar => 'Guerra';

  @override
  String get genreWestern => 'Western';

  @override
  String get introTitle1a => 'Tieni traccia.';

  @override
  String get introTitle1b => 'Sai cosa viene dopo.';

  @override
  String get introBody1 =>
      'NextCue è la casa delle tue serie e dei tuoi film. Sai sempre esattamente qual è il prossimo episodio.';

  @override
  String get introTitle2a => 'Scorri. Visto.';

  @override
  String get introTitle2b => 'Fatto.';

  @override
  String get introBody2 =>
      'Uno scorrimento segna l’episodio come visto, quello opposto lo annulla. Restare in pari non è mai stato così veloce.';

  @override
  String get introTitle3a => 'Non sai scegliere?';

  @override
  String get introTitle3b => 'Gira la ruota.';

  @override
  String get introBody3 =>
      'Lascia che la ruota o una moneta scelga dalla tua lista cosa guardare stasera, così passi la serata a guardare, non a cercare.';

  @override
  String get introTitle4a => 'Il tuo scaffale.';

  @override
  String get introTitle4b => 'Le tue statistiche.';

  @override
  String get introBody4 =>
      'I titoli finiti si allineano su uno scaffale da collezione, e ogni episodio che guardi crea le tue statistiche e i tuoi grafici.';

  @override
  String get introContinue => 'Continua';

  @override
  String get introJoin => 'Iscriviti';

  @override
  String introLegal(Object terms, Object privacy) {
    return 'Continuando accetti questi documenti: $terms e $privacy.';
  }

  @override
  String get introTerms => 'Termini';

  @override
  String get introPrivacy => 'Informativa sulla privacy';

  @override
  String get tagline => 'Segui ogni serie. Non perderti nulla.';

  @override
  String get displayName => 'Nome visualizzato';

  @override
  String get logIn => 'Accedi';

  @override
  String get register => 'Registrati';

  @override
  String get createAccount => 'Crea account';

  @override
  String get continueWithApple => 'Continua con Apple';

  @override
  String get continueWithGoogle => 'Continua con Google';

  @override
  String get forgotPassword => 'Password dimenticata?';

  @override
  String get enterEmailFirst =>
      'Scrivi la tua email qui sopra, poi tocca di nuovo.';

  @override
  String resetLinkSent(Object email) {
    return 'Se esiste un account per $email, il link per reimpostare la password è in arrivo.';
  }

  @override
  String get haveAccount => 'Hai già un account?';

  @override
  String get noAccount => 'Non hai un account?';

  @override
  String get tryDemo => 'Prova la demo';

  @override
  String get tryDemoHint => 'Account già pronto con serie da esplorare';

  @override
  String get hidePassword => 'Nascondi password';

  @override
  String get showPassword => 'Mostra password';

  @override
  String get ruleLength => 'Almeno 8 caratteri';

  @override
  String get ruleUpper => 'Una lettera maiuscola';

  @override
  String get ruleLower => 'Una lettera minuscola';

  @override
  String get ruleNumber => 'Un numero';

  @override
  String get ruleNoName => 'Nessuna parte del tuo nome o della tua email';

  @override
  String passwordNeeds(Object rules) {
    return 'La password deve avere: $rules.';
  }

  @override
  String get authNeedsOnline => 'Per questo serve un account online.';

  @override
  String get authCancelled => 'Accesso annullato.';

  @override
  String get authInvalidEmail => 'Inserisci un indirizzo email valido.';

  @override
  String get authShortPassword => 'La password deve avere almeno 6 caratteri.';

  @override
  String get authEmailTaken => 'Esiste già un account con questa email.';

  @override
  String get authNoAccount =>
      'Nessun account con questa email: prima registrati.';

  @override
  String get authWrongPassword => 'Password errata.';

  @override
  String get authNotSignedIn => 'Accesso non effettuato.';

  @override
  String get authGoogleFailed => 'Accesso con Google non riuscito. Riprova.';

  @override
  String get authNotAllowedHere =>
      'Non è possibile accedere da questo indirizzo.';

  @override
  String get authWeakPassword => 'Questa password è troppo debole.';

  @override
  String get authLinkUsed =>
      'Il link è scaduto o è già stato usato. Chiedi una nuova email.';

  @override
  String get authLoginAgain =>
      'Per sicurezza, esci, accedi di nuovo e riprova.';

  @override
  String get authEmailSentRecently =>
      'Ti abbiamo appena inviato un’email. Controlla la posta o aspetta un minuto.';

  @override
  String get authWrongLogin => 'Email o password errata.';

  @override
  String get authDisabled => 'Questo account è stato disattivato.';

  @override
  String get authTooManyTries =>
      'Troppi tentativi. Aspetta un momento e riprova.';

  @override
  String get authNoConnection =>
      'Nessuna connessione. Controlla la rete e riprova.';

  @override
  String get authMethodOff =>
      'Questo metodo di accesso non è ancora attivo nell’app.';

  @override
  String get authUsePassword =>
      'Questa email ha già un account. Accedi con la password.';

  @override
  String get authAllowPopups => 'Consenti i pop-up per questo sito e riprova.';

  @override
  String get authEmailConfirmed => 'Email confermata. Accedi per continuare.';

  @override
  String get authNameLength => 'Il nome deve avere da 1 a 40 caratteri.';

  @override
  String get authSessionExpired => 'La sessione è scaduta. Accedi di nuovo.';

  @override
  String get emailNotSent => 'Impossibile inviare l’email. Riprova.';

  @override
  String get codeNotSent => 'Impossibile inviare il codice.';

  @override
  String get codeNotChecked => 'Impossibile verificare il codice. Riprova.';

  @override
  String codeWait(Object seconds) {
    return 'Aspetta $seconds secondi prima di chiedere un altro codice.';
  }

  @override
  String get codeTooManyToday =>
      'Troppi codici richiesti oggi. Riprova domani.';

  @override
  String get codeAskFirst => 'Prima chiedi un nuovo codice.';

  @override
  String get codeExpiredAsk => 'Il codice è scaduto. Chiedine uno nuovo.';

  @override
  String get codeTooManyTries =>
      'Troppi tentativi sbagliati. Chiedi un nuovo codice.';

  @override
  String codeWrong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Il codice non è corretto. Restano $n tentativi.',
      one: 'Il codice non è corretto. Resta $n tentativo.',
    );
    return '$_temp0';
  }

  @override
  String get verifyTitle => 'Conferma la tua email';

  @override
  String get verifySixDigits => 'Inserisci tutte le 6 cifre del codice.';

  @override
  String get verifyYourAddress => 'il tuo indirizzo';

  @override
  String verifyCodeResent(Object email) {
    return 'Nuovo codice inviato a $email.';
  }

  @override
  String verifyLinkResent(Object email, Object button) {
    return 'Link di conferma inviato a $email. Aprilo, poi tocca «$button».';
  }

  @override
  String verifyLinkIntro(Object email) {
    return 'Abbiamo inviato un link di conferma a $email. Aprilo su questo dispositivo, poi torna qui. Se non lo vedi, controlla lo spam.';
  }

  @override
  String verifyCodeIntro(Object email) {
    return 'Abbiamo inviato un codice di 6 cifre a $email. Inseriscilo qui sotto. Se non lo vedi, controlla lo spam.';
  }

  @override
  String get verifyOpenedLink => 'Ho aperto il link';

  @override
  String get verifyNotYet =>
      'Non ancora confermata. Prima apri il link nell’email.';

  @override
  String get confirm => 'Conferma';

  @override
  String verifySendAgainIn(Object seconds) {
    return 'Reinvia tra $seconds s';
  }

  @override
  String get verifySendAgain => 'Reinvia l’email';

  @override
  String get verifyOtherAccount => 'Usa un altro account';

  @override
  String get watchList => 'Lista';

  @override
  String get upcoming => 'In arrivo';

  @override
  String get watchlistEmpty => 'La tua lista è vuota!';

  @override
  String get watchlistEmptyHint => 'Aggiungi le serie che vuoi vedere.';

  @override
  String get browseAllShows => 'Sfoglia tutte le serie';

  @override
  String get browseAllMovies => 'Sfoglia tutti i film';

  @override
  String get continueWatching => 'Continua a guardare';

  @override
  String get staleShows => 'Non le guardi da un po’';

  @override
  String get allFiltered => 'Il filtro nasconde tutto';

  @override
  String get allFilteredHint =>
      'Cambia il filtro delle reti in Impostazioni > In arrivo.';

  @override
  String get filterNetworks => 'Filtra le reti';

  @override
  String get nothingUpcoming => 'Ancora niente in arrivo!';

  @override
  String get nothingUpcomingHint =>
      'Qui appariranno gli episodi delle serie che segui.';

  @override
  String get thisWeek => 'Questa settimana';

  @override
  String get later => 'Più avanti';

  @override
  String get scrollUpForHistory => 'Scorri in su per vedere gli ultimi visti';

  @override
  String get nothingAiring => 'Niente in onda questo giorno.';

  @override
  String caughtUpCount(Object n) {
    return 'In pari ($n)';
  }

  @override
  String get allCaughtUp => 'In pari';

  @override
  String unwatchedSnack(Object title, Object episode) {
    return '$title $episode segnato come non visto';
  }

  @override
  String watchedSnack(Object title, Object episode) {
    return '$title $episode segnato come visto';
  }

  @override
  String get latest => 'Ultimo';

  @override
  String get days => 'Giorni';

  @override
  String get unwatch => 'Non visto';

  @override
  String get upcomingMoviesEmpty => 'Nessun film in arrivo!';

  @override
  String get upcomingMoviesHint => 'Aggiungi i film che vuoi vedere.';

  @override
  String get watchNext => 'Prossimi';

  @override
  String get watchHistory => 'Cronologia';

  @override
  String get historyEmpty =>
      'Ancora niente di visto.\nGli episodi che spunti appaiono qui, così puoi correggere gli errori.';

  @override
  String historyLast(Object n) {
    return 'I tuoi ultimi $n episodi';
  }

  @override
  String get historyAll => 'È tutto quello che hai visto';

  @override
  String historySeeAll(Object n) {
    return 'Tutta la cronologia ($n)';
  }

  @override
  String watchedAgo(Object ago) {
    return 'Visto $ago';
  }

  @override
  String get markNotWatched => 'Segna come non visto';

  @override
  String get markedNotWatched => 'Segnato come non visto';

  @override
  String markEpisodeWatched(Object episode) {
    return 'Segna $episode come visto';
  }

  @override
  String get unwatchLast => 'Annulla l’ultimo episodio';

  @override
  String markAllWatched(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Segna tutti i $n episodi come visti',
      one: 'Segna $n episodio come visto',
    );
    return '$_temp0';
  }

  @override
  String get clearHistoryOfTitle => 'Cancella la cronologia di questo titolo';

  @override
  String get addFavourite => 'Aggiungi ai preferiti';

  @override
  String get removeFavourite => 'Rimuovi dai preferiti';

  @override
  String shelfFull(Object n) {
    return 'Lo scaffale dei preferiti è pieno ($n). Prima togline uno.';
  }

  @override
  String get openDetails => 'Apri dettagli';

  @override
  String get removeFromLists => 'Rimuovi dalle mie liste';

  @override
  String episodesOf(Object watched, Object total) {
    return '$watched di $total episodi';
  }

  @override
  String episodesWatchedOf(Object watched, Object total) {
    return '$watched di $total episodi visti';
  }

  @override
  String get status => 'Stato';

  @override
  String removedFromLists(Object title) {
    return '$title rimosso dalle tue liste';
  }

  @override
  String addedToPlan(Object title) {
    return '$title aggiunto a Da vedere';
  }

  @override
  String get removeShowQ => 'Rimuovere questa serie?';

  @override
  String get removeMovieQ => 'Rimuovere questo film?';

  @override
  String removeManyQ(Object titles) {
    return 'Rimuovere $titles?';
  }

  @override
  String removeSure(Object titles) {
    return 'Vuoi davvero rimuovere $titles dalla tua libreria?';
  }

  @override
  String removeKeepQ(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Hai visto $n episodi.',
      one: 'Hai visto $n episodio.',
    );
    return '$_temp0 Vuoi tenerli nella cronologia e nelle statistiche, o eliminarli?';
  }

  @override
  String get keepHistory => 'Tieni la cronologia';

  @override
  String get deleteEpisodes => 'Elimina gli episodi';

  @override
  String removedTitles(Object titles) {
    return 'Rimossi: $titles';
  }

  @override
  String removedTitlesHistory(Object titles) {
    return 'Rimossi con gli episodi visti: $titles';
  }

  @override
  String get upNext => 'Prossimo';

  @override
  String episodeMarkedWatched(Object episode) {
    return '$episode segnato come visto';
  }

  @override
  String get markWatched => 'Segna come visto';

  @override
  String get markedWatched => 'Segnato come visto';

  @override
  String get watchedRewind => 'Visto. Ricordati di riavvolgere.';

  @override
  String get tape => 'Cassetta';

  @override
  String get tapeHint => 'Tocca due volte per esaminarla';

  @override
  String get tapeTurnHint => 'Cassetta. Trascina di lato per girarla.';

  @override
  String get tapeTurned => 'Girata';

  @override
  String get tapeFront => 'Fronte';

  @override
  String get tapeSpine => 'Dorso';

  @override
  String get tapeOpenSide => 'Lato aperto, etichetta della cassetta';

  @override
  String get tapeBack => 'Retro';

  @override
  String tapeDegrees(Object n) {
    return '$n gradi';
  }

  @override
  String tapeNext(Object episode) {
    return 'prossimo $episode';
  }

  @override
  String get favourites => 'Preferiti';

  @override
  String get favouritesEmpty =>
      'Tocca il cuore su una serie o un film per mettere la sua cassetta sullo scaffale.';

  @override
  String get about => 'Info';

  @override
  String get episodes => 'Episodi';

  @override
  String get more => 'Altro';

  @override
  String get startWatching => 'Inizia a guardare';

  @override
  String get customize => 'Personalizza';

  @override
  String get takeOffShelf => 'Togli dallo scaffale';

  @override
  String get addToShelf => 'Metti sullo scaffale dei preferiti';

  @override
  String get stopWatching => 'Smetti di guardare';

  @override
  String get removeShow => 'Rimuovi serie';

  @override
  String get removeMovie => 'Rimuovi film';

  @override
  String shareTitle(Object title) {
    return '$title: lo seguo su NextCue';
  }

  @override
  String get copied => 'Copiato negli appunti';

  @override
  String get changePoster => 'Cambia locandina';

  @override
  String get changeBanner => 'Cambia banner';

  @override
  String get cast => 'Cast';

  @override
  String get peopleAlsoWatched => 'Hanno guardato anche';

  @override
  String get whereToWatch => 'Dove guardarlo';

  @override
  String get lookingUp => 'Ricerca in corso…';

  @override
  String get offersFailed =>
      'Ora non è possibile controllare. Riprova più tardi.';

  @override
  String notOnJustWatch(Object country) {
    return 'Non presente su JustWatch per $country';
  }

  @override
  String get dataFromJustWatch => 'Dati di JustWatch';

  @override
  String get offerStream => 'Streaming';

  @override
  String get offerFree => 'Gratis';

  @override
  String get offerRent => 'Noleggia';

  @override
  String get offerBuy => 'Compra';

  @override
  String get offerYours => 'Tuo';

  @override
  String get offerYourService => 'il tuo servizio';

  @override
  String get askInterestShow => 'Cosa ti interessa di più di questa serie?';

  @override
  String get askInterestMovie => 'Cosa ti interessa di più di questo film?';

  @override
  String get pickAny => 'Scegli quello che vuoi';

  @override
  String get interestCast => 'Il cast';

  @override
  String get interestPremise => 'La trama';

  @override
  String get interestCreators => 'Gli autori';

  @override
  String get interestNetwork => 'La rete/piattaforma';

  @override
  String get interestStudio => 'Lo studio';

  @override
  String get interestFranchise => 'La saga o l’universo';

  @override
  String get interestReviews => 'Le recensioni';

  @override
  String get interestFriend => 'Me l’ha consigliato un amico';

  @override
  String get askRecommend => 'Lo consiglieresti?';

  @override
  String get yes => 'Sì';

  @override
  String get maybe => 'Forse';

  @override
  String get no => 'No';

  @override
  String get showInfo => 'Info sulla serie';

  @override
  String get movieInfo => 'Info sul film';

  @override
  String addedByShow(Object n) {
    return '$n persone hanno aggiunto questa serie';
  }

  @override
  String addedByMovie(Object n) {
    return '$n persone hanno aggiunto questo film';
  }

  @override
  String traktRating(Object rating, Object votes) {
    return 'Voto su Trakt: $rating su 10 con $votes voti';
  }

  @override
  String get continueTracking => 'Continua a seguire';

  @override
  String get allEpisodes => 'Tutti gli episodi';

  @override
  String markedUnwatchedX(Object what) {
    return '$what: segnato come non visto';
  }

  @override
  String markedWatchedX(Object what) {
    return '$what: segnato come visto';
  }

  @override
  String get whereWatched => 'Dove l’hai guardato?';

  @override
  String get whereTheater => 'Cinema';

  @override
  String get whereOther => 'Altro';

  @override
  String get whereUnofficial => 'Non ufficiale';

  @override
  String get rateShow => 'Vota questa serie';

  @override
  String get rateMovie => 'Vota questo film';

  @override
  String get showRating => 'Voto della serie';

  @override
  String get movieRating => 'Voto del film';

  @override
  String get noArtwork => 'Nessun’altra immagine disponibile.';

  @override
  String get posterUpdated => 'Locandina cambiata';

  @override
  String get bannerUpdated => 'Banner cambiato';

  @override
  String get selected => 'Selezionata';

  @override
  String get spoilersAhead => 'Attenzione, spoiler';

  @override
  String get spoilersBody =>
      'Non hai ancora segnato questo episodio come visto, e nella discussione si parla di tutto quello che succede.\n\nPrima segnalo come visto, oppure sbircia a tuo rischio.';

  @override
  String get notYet => 'Non ancora';

  @override
  String get peekAnyway => 'Sbircia lo stesso';

  @override
  String get markAsWatched => 'Segna come visto';

  @override
  String get watched => 'Visto';

  @override
  String get notWatched => 'Non visto';

  @override
  String get markToRate =>
      'Segna l’episodio come visto per votarlo, reagire e scegliere il tuo preferito.';

  @override
  String get watchedOn => 'Visto su';

  @override
  String get devicePhone => 'Telefono';

  @override
  String get deviceTablet => 'Tablet';

  @override
  String get deviceLaptop => 'Portatile';

  @override
  String get rateBad => 'Brutto';

  @override
  String get rateOk => 'OK';

  @override
  String get rateGood => 'Buono';

  @override
  String get rateGreat => 'Ottimo';

  @override
  String get rateWow => 'Wow';

  @override
  String get rateEpisode => 'Vota questo episodio';

  @override
  String get episodeRating => 'Voto dell’episodio';

  @override
  String get rating => 'Voto';

  @override
  String get notRated => 'senza voto';

  @override
  String starsOf(Object n) {
    return '$n stelle su 5';
  }

  @override
  String get howFeel => 'Come ti sei sentito?';

  @override
  String get feelShocked => 'Shock';

  @override
  String get feelFrustrated => 'Frustrazione';

  @override
  String get feelSad => 'Tristezza';

  @override
  String get feelReflective => 'Riflessione';

  @override
  String get feelTouched => 'Commozione';

  @override
  String get feelAmused => 'Divertimento';

  @override
  String get feelScared => 'Paura';

  @override
  String get feelBored => 'Noia';

  @override
  String get feelUnderstood => 'Comprensione';

  @override
  String get feelThrilled => 'Euforia';

  @override
  String get feelConfused => 'Confusione';

  @override
  String get feelTense => 'Tensione';

  @override
  String get favoriteQ => 'Chi è stato il tuo preferito?';

  @override
  String get episodeInfo => 'Info sull’episodio';

  @override
  String get noSynopsis => 'Ancora nessuna descrizione.';

  @override
  String get pullForDiscussion => 'Tira su per la discussione';

  @override
  String get discussionLocked => 'Discussione bloccata';

  @override
  String get discussionLockedHint =>
      'Prima finisci l’episodio: qui ci sono spoiler.';

  @override
  String get unlockDiscussion => 'Sblocca la discussione';

  @override
  String get discussion => 'Discussione';

  @override
  String get write => 'Scrivi';

  @override
  String get commentsFailed =>
      'Impossibile caricare i commenti. Riprova più tardi.';

  @override
  String get noEpisodeComments => 'Ancora nessun commento su questo episodio.';

  @override
  String get commentMinWords => 'Scrivi almeno 5 parole.';

  @override
  String get commentDemo =>
      'Per commentare serve un tuo account. L’account demo è solo per dare un’occhiata.';

  @override
  String get commentConnectTitle => 'Collega Trakt per partecipare';

  @override
  String get commentConnectBody =>
      'Commenti, risposte e «mi piace» vengono pubblicati con il tuo account Trakt. Collegalo una volta nelle Impostazioni.';

  @override
  String get notNow => 'Non ora';

  @override
  String get openSettings => 'Apri Impostazioni';

  @override
  String get postFailed => 'Impossibile pubblicare. Riprova.';

  @override
  String get addComment => 'Aggiungi un commento';

  @override
  String replyTo(Object user) {
    return 'Rispondi a $user';
  }

  @override
  String get commentRules =>
      'Pubblicato su Trakt, in inglese. Almeno 5 parole.';

  @override
  String get commentHint => 'Che ne pensi?';

  @override
  String commentReview(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n parole',
      one: '$n parola',
    );
    return '$_temp0: Trakt lo pubblicherà come recensione.';
  }

  @override
  String get containsSpoilers => 'Contiene spoiler';

  @override
  String get containsSpoilersHint =>
      'Gli altri lo vedranno nascosto finché non lo toccano.';

  @override
  String get posting => 'Pubblicazione…';

  @override
  String get post => 'Pubblica';

  @override
  String get fromTrakt => 'da Trakt';

  @override
  String get writeComment => 'Scrivi un commento';

  @override
  String get sortBy => 'Ordina per';

  @override
  String get popular => 'Popolari';

  @override
  String get newest => 'Recenti';

  @override
  String get noComments => 'Ancora nessun commento.';

  @override
  String get spoilerTap => 'Spoiler · tocca per mostrare';

  @override
  String get review => 'Recensione';

  @override
  String ratedOf(Object n) {
    return 'voto $n/10';
  }

  @override
  String get like => 'Mi piace';

  @override
  String get unlike => 'Non mi piace più';

  @override
  String get reply => 'Rispondi';

  @override
  String get repliesFailed => 'Impossibile caricare le risposte.';

  @override
  String repliesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n risposte',
      one: '$n risposta',
    );
    return '$_temp0';
  }

  @override
  String get traktUser => 'Utente Trakt';

  @override
  String get feed => 'Novità';

  @override
  String get discover => 'Scopri';

  @override
  String get activity => 'Attività';

  @override
  String get search => 'Cerca';

  @override
  String get searchShowsMovies => 'Cerca serie e film';

  @override
  String get showsAndMovies => 'Serie e film';

  @override
  String get users => 'Utenti';

  @override
  String get groups => 'Gruppi';

  @override
  String get keepTyping => 'Continua a scrivere…';

  @override
  String get sorry => 'Ci dispiace!';

  @override
  String noMatchesFor(Object query) {
    return 'Nessun risultato per «$query»';
  }

  @override
  String get noMatches => 'Nessun risultato';

  @override
  String get trendingFallback =>
      'Un titolo di tendenza su NextCue questa settimana.';

  @override
  String get tasteProfile => 'I tuoi gusti';

  @override
  String get tastePersonalise => 'Personalizza i suggerimenti';

  @override
  String get tasteIn30s => 'Dicci cosa ti piace in 30 secondi';

  @override
  String favouritesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n preferiti',
      one: '$n preferito',
    );
    return '$_temp0';
  }

  @override
  String get topShowsForYou => 'Le migliori serie per te';

  @override
  String get moviesForYou => 'Film per te';

  @override
  String get mostAnticipated => 'Le serie più attese';

  @override
  String get trendingMovies => 'Film di tendenza';

  @override
  String get decideForMe => 'Non sai scegliere? Scegliamo noi';

  @override
  String decideCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Estrai una delle tue $n serie',
      one: 'Estrai la tua $n serie',
    );
    return '$_temp0';
  }

  @override
  String get decideNeedsTwo => 'Aggiungi almeno 2 serie alla tua lista';

  @override
  String watchedByCount(Object n) {
    return 'Visto da $n persone';
  }

  @override
  String get browse => 'Sfoglia';

  @override
  String get tvShows => 'Serie TV';

  @override
  String get browseFailed => 'Impossibile caricare i titoli.';

  @override
  String get browseEmpty => 'Qui per ora non c’è niente.';

  @override
  String get decide => 'Scegli';

  @override
  String get decideEmpty => 'Aggiungi almeno 2 serie\nalla tua lista.';

  @override
  String get flipAgain => 'Lancia di nuovo';

  @override
  String get spinAgain => 'Gira di nuovo';

  @override
  String get rollAgain => 'Estrai di nuovo';

  @override
  String get pickIs => 'E la scelta è…';

  @override
  String get spinning => 'Sta girando…';

  @override
  String get flickWheel => 'Spingi la ruota o tocca Gira';

  @override
  String get spin => 'Gira';

  @override
  String showsInDrum(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n serie nel tamburo',
      one: '$n serie nel tamburo',
    );
    return '$_temp0';
  }

  @override
  String get rolling => 'Estrazione…';

  @override
  String get roll => 'Estrai';

  @override
  String get flipping => 'Lancio…';

  @override
  String get flip => 'Lancia la moneta';

  @override
  String get tonightWatching => 'Stasera guardi';

  @override
  String get collection => 'Collezione';

  @override
  String get noTapes => 'Ancora nessuna cassetta';

  @override
  String get noTapesHint => 'Segui serie e film per riempire i tuoi scaffali.';

  @override
  String tapesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n cassette',
      one: '$n cassetta',
    );
    return '$_temp0';
  }

  @override
  String shelfRange(Object from, Object to, Object total) {
    return '$from–$to di $total';
  }

  @override
  String selectedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n selezionati',
      one: '$n selezionato',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Cancella selezione';

  @override
  String get listView => 'Vista elenco';

  @override
  String get tileView => 'Vista griglia';

  @override
  String get noShowsYet => 'Ancora nessuna serie';

  @override
  String get noMoviesYet => 'Ancora nessun film';

  @override
  String get addShowsHint => 'Aggiungi serie da Esplora e appariranno qui.';

  @override
  String get addMoviesHint => 'Aggiungi film da Esplora e appariranno qui.';

  @override
  String removeTitles(Object titles) {
    return 'Rimuovi $titles';
  }

  @override
  String get selectForRemoval => 'Seleziona per rimuovere';

  @override
  String watchedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n visti',
      one: '$n visto',
    );
    return '$_temp0';
  }

  @override
  String get next => 'Avanti';

  @override
  String get showMyPicks => 'Mostra i miei suggerimenti';

  @override
  String get quizGenresTitle => 'Cosa ti piace guardare?';

  @override
  String get quizGenresHint =>
      'Scegline quanti vuoi. NextCue li usa per i suggerimenti.';

  @override
  String get quizPlenty => 'Basta così. Abbiamo capito i tuoi gusti.';

  @override
  String get quizTap => 'Tocca un titolo e te ne suggeriremo altri simili.';

  @override
  String quizProgress(Object percent) {
    return 'Profilo dei gusti: $percent%. Continua o finisci quando vuoi.';
  }

  @override
  String get quizTitlesTitle => 'Scegli qualche preferito';

  @override
  String get quizTitlesHint => 'Tocca le serie e i film che ti sono piaciuti.';

  @override
  String get quizThreeBest => 'Meglio tre o più.';

  @override
  String quizPicked(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n scelti.',
      one: '$n scelto.',
    );
    return '$_temp0';
  }

  @override
  String likeTitle(Object title) {
    return 'Come $title';
  }

  @override
  String get tasteIntro =>
      'NextCue impara da ciò che ami, voti e guardi. Regolalo qui: i suggerimenti in Esplora cambiano subito.';

  @override
  String get tasteWeThink => 'Cosa pensiamo ti piaccia';

  @override
  String get tasteGenres => 'I tuoi generi';

  @override
  String get tasteLoved => 'I titoli che ami';

  @override
  String get tasteLovedEmpty =>
      'Aggiungi i titoli che ami e ne troveremo altri simili.';

  @override
  String get tasteNotForYou => 'Non fa per te';

  @override
  String get tasteNotForYouEmpty =>
      'I titoli qui, e quelli simili, vengono mostrati meno.';

  @override
  String get tasteAlso => 'Impariamo anche da';

  @override
  String tasteSourceRated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n titoli che hai votato 8 o più',
      one: '$n titolo che hai votato 8 o più',
    );
    return '$_temp0';
  }

  @override
  String get tasteSourceWatched => 'Le serie che guardi di più';

  @override
  String get tasteSourceTrakt =>
      'I suggerimenti personali di Trakt, se è collegato';

  @override
  String get tasteStart =>
      'Scegli qui sotto qualche genere o titolo per iniziare.';

  @override
  String tasteLess(Object genres) {
    return 'Ti piace meno: $genres';
  }

  @override
  String removeTitle(Object title) {
    return 'Rimuovi $title';
  }

  @override
  String get tasteAddLoved => 'Una serie o un film che ami';

  @override
  String get tasteAddNot => 'Una serie o un film che non fa per te';

  @override
  String get guest => 'Ospite';

  @override
  String get tvTime => 'Tempo di serie';

  @override
  String get episodesWatched => 'Episodi visti';

  @override
  String get movieTime => 'Tempo di film';

  @override
  String get moviesWatched => 'Film visti';

  @override
  String get favouritesShelf => 'Scaffale dei preferiti';

  @override
  String get stats => 'Statistiche';

  @override
  String get trackShowsHint => 'Segui delle serie per vederle qui';

  @override
  String get trackMoviesHint => 'Segui dei film per vederli qui';

  @override
  String get edit => 'Modifica';

  @override
  String get inviteText => 'Segui le serie con me su NextCue!';

  @override
  String get inviteCopied => 'Invito copiato';

  @override
  String get helpCenter => 'Aiuto';

  @override
  String get helpText =>
      '• Tocca la spunta accanto a un episodio per segnarlo come visto.\n• Tieni premuto su una serie o un film per le azioni rapide.\n• Trascina in giù la lista per vedere la cronologia e annullare gli errori.\n• Con il pulsante + in Esplora aggiungi un titolo a Da vedere.';

  @override
  String get helpCredit => 'Dati forniti da TheTVDB.';

  @override
  String get gotIt => 'Ho capito';

  @override
  String get following => 'Seguiti';

  @override
  String get followers => 'Follower';

  @override
  String get months => 'Mesi';

  @override
  String get daysAmount => 'Giorni';

  @override
  String get hours => 'Ore';

  @override
  String get searchFollowing => 'Cerca tra i seguiti';

  @override
  String get peopleYouFollow => 'Persone che segui';

  @override
  String get followsYou => 'Ti segue';

  @override
  String get follow => 'Segui';

  @override
  String get notifications => 'Notifiche';

  @override
  String get editProfile => 'Modifica profilo';

  @override
  String get female => 'Donna';

  @override
  String get male => 'Uomo';

  @override
  String get nonBinary => 'Non binario';

  @override
  String get otherGender => 'Altro';

  @override
  String get preferNotToSay => 'Preferisco non dirlo';

  @override
  String get birthYear => 'Anno di nascita';

  @override
  String get gender => 'Genere';

  @override
  String get personalInfo => 'Informazioni personali';

  @override
  String get onlyYouSee => 'Le vedi solo tu.';

  @override
  String get saving => 'Salvataggio…';

  @override
  String get removing => 'Rimozione…';

  @override
  String get coverUpdated => 'Copertina cambiata';

  @override
  String get demoReadOnly => 'Il profilo demo non si può modificare.';

  @override
  String get demoReadOnlyHint =>
      'Crea un account gratuito per avere la tua foto e la tua copertina.';

  @override
  String get coverPhoto => 'Foto di copertina';

  @override
  String get coverSet => 'Immagine di uno dei tuoi titoli';

  @override
  String get coverHint => 'Scegli un’immagine dalle tue serie e dai tuoi film';

  @override
  String get searchCountries => 'Cerca paesi';

  @override
  String get chooseTitle => 'Scegli un titolo';

  @override
  String get coverNeedsTitles =>
      'Prima aggiungi serie o film: le copertine vengono dalle loro immagini.';

  @override
  String get noTvdbArtwork => 'TVDB non ha ancora immagini per questo titolo.';

  @override
  String artworkN(Object n) {
    return 'Immagine $n';
  }

  @override
  String get profilePhoto => 'Foto del profilo';

  @override
  String get yourPhoto => 'La tua foto';

  @override
  String get changePicture => 'Cambia la foto del profilo';

  @override
  String get photoHintWeb =>
      'Scegli un file, trascinalo qui o incollalo (Ctrl+V)';

  @override
  String get photoHintPhone => 'Scegli tra le tue foto';

  @override
  String get pictureUpdated => 'Foto del profilo cambiata';

  @override
  String get photosFailed => 'Impossibile aprire le tue foto.';

  @override
  String get checkingPicture => 'Controllo dell’immagine…';

  @override
  String get pictureRules =>
      'Va bene qualsiasi immagine: tu, il tuo animale, un personaggio, una locandina. Non sono ammessi: nudità, contenuti sessuali o cruenti, autolesionismo, odio e simboli estremisti.';

  @override
  String get pictureChecked =>
      'Ogni immagine viene controllata automaticamente da Cloudflare prima di apparire. Cloudflare non la conserva.';

  @override
  String get pictureRefused => 'Immagine non accettata';

  @override
  String get pictureRefusedNotice =>
      'Il controllo automatico non è perfetto. Se pensi che abbia sbagliato, può guardarla una persona.';

  @override
  String get askForReview => 'Chiedi un controllo manuale';

  @override
  String get sendingForReview => 'Invio per il controllo…';

  @override
  String get sentForReview => 'Inviata per il controllo';

  @override
  String get sentForReviewBody =>
      'Inviata per il controllo. Se viene approvata diventa la tua foto del profilo; vedrai l’esito alla voce Foto del profilo.';

  @override
  String get reviewPending =>
      'La tua ultima immagine è in attesa di un controllo manuale.';

  @override
  String get reviewRejected =>
      'La tua immagine è stata controllata da una persona e non approvata.';

  @override
  String get dropPicture => 'Rilascia qui un’immagine\no incollala con Ctrl+V';

  @override
  String get noFilePicker =>
      'Questo browser non può aprire la scelta dei file. Trascina qui un’immagine o incollala con Ctrl+V.';

  @override
  String get chooseAnother => 'Scegline un’altra';

  @override
  String get chooseFile => 'Scegli un file';

  @override
  String get refusedSexual =>
      'Questa immagine sembra troppo esplicita o sessuale.';

  @override
  String get refusedGore => 'Questa immagine sembra cruenta o violenta.';

  @override
  String get refusedHate =>
      'Questa immagine sembra mostrare un simbolo estremista.';

  @override
  String get refusedOther =>
      'Questa immagine non può essere usata come foto del profilo.';

  @override
  String get pictureUnreadable => 'Questo file non è un’immagine leggibile.';

  @override
  String get pictureTooLarge => 'Questa immagine è troppo grande.';

  @override
  String get pictureTooMany => 'Troppe immagini nuove. Riprova domani.';

  @override
  String get pictureCheckDown =>
      'Ora non è possibile controllare le immagini. Riprova più tardi.';

  @override
  String get pictureGone =>
      'Questa immagine non è più disponibile. Caricala di nuovo.';

  @override
  String get profileNeedsOnline =>
      'Per modificare il profilo serve un account online.';

  @override
  String get nextCueUnreachable =>
      'NextCue non è raggiungibile. Controlla la connessione.';

  @override
  String get account => 'Account';

  @override
  String get app => 'App';

  @override
  String get identification => 'Identificazione';

  @override
  String get userId => 'ID utente';

  @override
  String get changePassword => 'Cambia password';

  @override
  String get currentPassword => 'Password attuale';

  @override
  String get newPassword => 'Nuova password';

  @override
  String get passwordChanged => 'Password cambiata';

  @override
  String get connectedApps => 'App collegate';

  @override
  String get traktDemo =>
      'Trakt non è disponibile sull’account demo. Crea un tuo account per collegarlo.';

  @override
  String get importFromApps => 'Importa da altre app';

  @override
  String get importFromAppsHint =>
      'Porta qui la cronologia da TV Time, Letterboxd, IMDb e altri, tramite Trakt';

  @override
  String get traktOff => 'Trakt non è configurato in questa versione.';

  @override
  String get streamingServices => 'Servizi di streaming';

  @override
  String get myServices => 'I miei servizi';

  @override
  String get pickServices => 'Scegli i servizi che hai';

  @override
  String get readPrivacy => 'Leggi privacy e note legali';

  @override
  String get privateProfile => 'Profilo privato';

  @override
  String get privateProfileHint =>
      'Se il profilo è privato, devi approvare le richieste. Solo i follower vedono la tua attività.';

  @override
  String get logOut => 'Esci';

  @override
  String get deleteAccount => 'Elimina account';

  @override
  String get deleteAccountQ => 'Eliminare l’account?';

  @override
  String get deleteAccountBody =>
      'Verranno eliminati per sempre account, cronologia, liste e voti su tutti i dispositivi. Non si può annullare.';

  @override
  String get passwordToConfirm => 'Password per confermare';

  @override
  String get deleteFailed => 'Impossibile eliminare l’account. Riprova.';

  @override
  String get deleteForever => 'Elimina per sempre';

  @override
  String get language => 'Lingua';

  @override
  String get languageDevice => 'Come questo dispositivo';

  @override
  String get languageHint =>
      'I titoli restano in inglese. Le descrizioni sono nella tua lingua quando TheTVDB le ha.';

  @override
  String get commentLanguages => 'Scegli le lingue dei commenti';

  @override
  String get commentLanguagesHint =>
      'Di base i commenti sono in inglese e nella lingua del dispositivo';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystem => 'Come l’impostazione del dispositivo';

  @override
  String get themeLight => 'Modalità chiara';

  @override
  String get themeDark => 'Modalità scura';

  @override
  String get accentColour => 'Colore principale';

  @override
  String get purple => 'Viola';

  @override
  String get red => 'Rosso';

  @override
  String get blue => 'Blu';

  @override
  String get green => 'Verde';

  @override
  String get yellow => 'Giallo';

  @override
  String get orange => 'Arancione';

  @override
  String get pink => 'Rosa';

  @override
  String get teal => 'Turchese';

  @override
  String get recommendations => 'Suggerimenti';

  @override
  String get manageDisliked => 'Gestisci serie e film che non ti piacciono';

  @override
  String get clearCache => 'Svuota la cache';

  @override
  String get cacheCleared => 'Cache svuotata';

  @override
  String get tvDataCredit => 'Dati delle serie da TheTVDB';

  @override
  String get episodesToDisplay => 'Episodi da mostrare';

  @override
  String get showingAllNetworks => 'Tutte le reti sono visibili';

  @override
  String hidingNetworks(Object networks) {
    return 'Nascoste: $networks';
  }

  @override
  String get hideWatched => 'Nascondi episodi visti';

  @override
  String get hideWatchedHint =>
      'Gli episodi già segnati come visti spariscono da In arrivo';

  @override
  String get notAvailableYet =>
      'Non ancora disponibile, arriverà con un aggiornamento';

  @override
  String get showAll => 'Mostra tutto';

  @override
  String get noNetworks =>
      'Ancora nessuna rete. Segui qualche serie e le sue reti appariranno qui.';

  @override
  String get networksHint =>
      'Disattiva una rete per nascondere i suoi episodi in In arrivo.';

  @override
  String get networkNothing => 'Niente in arrivo';

  @override
  String upcomingEpisodes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n episodi in arrivo',
      one: '$n episodio in arrivo',
    );
    return '$_temp0';
  }

  @override
  String get servicesFailed =>
      'Impossibile caricare i servizi. Tocca per riprovare.';

  @override
  String servicesIntro(Object country) {
    return 'Scegli i servizi che paghi o usi. In Dove guardarlo appariranno per primi. Servizi in: $country.';
  }

  @override
  String get notConnected => 'Non collegato';

  @override
  String get traktPerkSync =>
      'Sincronizzazione in due direzioni di cronologia, voti e lista';

  @override
  String get traktPerkDevices =>
      'Colleghi una volta, funziona su tutti i dispositivi';

  @override
  String get traktPerkComments => 'Leggi e scrivi commenti su ogni titolo';

  @override
  String get traktPerkTaste => 'Suggerimenti migliori in base ai tuoi gusti';

  @override
  String get connectTrakt => 'Collega Trakt';

  @override
  String get traktConnected => 'Trakt collegato.';

  @override
  String traktConnectedAs(Object name) {
    return 'Collegato come $name';
  }

  @override
  String get traktYourAccount => 'il tuo account Trakt';

  @override
  String get syncingNow => 'Sincronizzazione…';

  @override
  String get notSyncedYet => 'Non ancora sincronizzato';

  @override
  String syncedAgo(Object ago) {
    return 'Sincronizzato $ago';
  }

  @override
  String get syncNow => 'Sincronizza ora';

  @override
  String changesWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n modifiche da inviare',
      one: '$n modifica da inviare',
    );
    return '$_temp0';
  }

  @override
  String get autoSync => 'Sincronizzazione automatica';

  @override
  String get autoSyncOn =>
      'Le modifiche si sincronizzano in pochi secondi e Trakt viene controllato all’apertura dell’app e ogni 15 minuti';

  @override
  String get autoSyncOff =>
      'Non si sincronizza nulla finché non tocchi Sincronizza ora';

  @override
  String get whatToSync => 'Cosa sincronizzare';

  @override
  String get syncHistory => 'Episodi e film che hai visto';

  @override
  String get ratings => 'Voti';

  @override
  String get syncRatings => 'Le tue stelle (1-10 su Trakt)';

  @override
  String get watchlist => 'Lista da vedere';

  @override
  String get syncWatchlist => 'Serie e film per dopo';

  @override
  String get stoppedShows => 'Serie interrotte';

  @override
  String get syncStopped => 'Mostrate come «dropped» su Trakt';

  @override
  String get syncFavourites => 'I tuoi preferiti su Trakt';

  @override
  String get disconnectTrakt => 'Scollega Trakt';

  @override
  String get disconnectTraktQ => 'Scollegare Trakt?';

  @override
  String get disconnectTraktBody =>
      'NextCue smetterà di usare il tuo account Trakt su tutti i dispositivi. La cronologia su Trakt resta.';

  @override
  String get disconnect => 'Scollega';

  @override
  String get traktDisconnected => 'Trakt scollegato.';

  @override
  String get traktLimitTitle => 'Limite di app Trakt raggiunto';

  @override
  String get traktLimitBody =>
      'Il tuo account Trakt ha già il massimo di app collegate consentito da un account gratuito, quindi Trakt non ha permesso di collegare NextCue.';

  @override
  String get traktLimitYouCan => 'Per collegare NextCue puoi:';

  @override
  String get traktLimitDisconnect =>
      'Scollega su trakt.tv un’app che non usi più, poi tocca di nuovo Collega Trakt.';

  @override
  String get traktLimitVip =>
      'Oppure passa a Trakt VIP, che permette di collegare più app.';

  @override
  String get manageApps => 'Gestisci le app collegate';

  @override
  String get learnVip => 'Scopri Trakt VIP';

  @override
  String get traktSupport =>
      'Vuoi NextCue senza questo limite? Il tuo sostegno ci aiuta a pagare l’API di Trakt, che lo toglie per tutti. Grazie per il sostegno e la comprensione!';

  @override
  String get traktCodeExpired => 'Il codice è scaduto. Riprova.';

  @override
  String get traktDenied => 'Accesso negato su Trakt.';

  @override
  String get traktConnectTitle => 'Collega Trakt';

  @override
  String traktOpenAndEnter(Object url) {
    return 'Apri $url e inserisci questo codice:';
  }

  @override
  String get traktWindowCloses => 'Questa finestra si chiude quando approvi.';

  @override
  String get traktCopyAndOpen => 'Copia il codice e apri Trakt';

  @override
  String get traktFailed => 'Accesso a Trakt non riuscito.';

  @override
  String get traktCancelled => 'Accesso a Trakt annullato.';

  @override
  String get traktMismatch => 'L’accesso a Trakt non corrisponde. Riprova.';

  @override
  String get traktNotSetUp => 'Trakt non è configurato.';

  @override
  String get traktConnectFirst => 'Prima collega Trakt.';

  @override
  String get traktBusy => 'Trakt è sovraccarico. Riprova tra un momento.';

  @override
  String get traktExpired => 'L’accesso a Trakt è scaduto. Collegalo di nuovo.';

  @override
  String traktHttp(Object code) {
    return 'Trakt ha risposto con un errore ($code).';
  }

  @override
  String get traktUnreachable =>
      'Trakt non è raggiungibile ora. Riprova tra un momento.';

  @override
  String get traktAccountLimit =>
      'Il tuo account Trakt ha raggiunto il limite per questa funzione. Trakt VIP lo aumenta.';

  @override
  String get traktAppsLimit =>
      'Il tuo account Trakt ha raggiunto il limite di app collegate.';

  @override
  String get traktUnknownTitle => 'Trakt non conosce ancora questo titolo.';

  @override
  String get syncTooMany =>
      'Troppe richieste in questo momento. La sincronizzazione riproverà a breve.';

  @override
  String get syncProblem =>
      'La sincronizzazione ha avuto un problema. Riproverà da sola.';

  @override
  String get importTitle => 'Porta con te la cronologia';

  @override
  String get importIntro =>
      'Tre passaggi, circa cinque minuti. Trakt fa l’importazione, NextCue la recupera da lì.';

  @override
  String get importStep1 => 'Esporta i dati dalla vecchia app';

  @override
  String get importStep1Body =>
      'Quasi tutte le app permettono di scaricare la cronologia in un file. Scegli la tua qui sotto per vedere dove.';

  @override
  String get importStep2 => 'Importa il file su Trakt';

  @override
  String get importStep2Body =>
      'Accedi a trakt.tv, apri Settings, poi Data, e scegli la vecchia app sotto Import. Trakt abbina serie e film per te.';

  @override
  String get importOpenTrakt => 'Apri l’importazione di Trakt';

  @override
  String get importStep3Sync => 'Sincronizza NextCue';

  @override
  String get importStep3Connect => 'Collega Trakt in NextCue';

  @override
  String get importStep3SyncBody =>
      'Torna qui e tocca Sincronizza ora. NextCue unisce cronologia, voti e lista di Trakt a ciò che segui già qui. Non viene eliminato nulla.';

  @override
  String get importStep3ConnectBody =>
      'Collega Trakt nelle Impostazioni. La prima volta cronologia, voti e lista di Trakt si uniscono a ciò che segui già qui. Non viene eliminato nulla.';

  @override
  String get importNote =>
      'Le importazioni grandi possono richiedere un po’ di tempo. Se manca qualcosa, sincronizza di nuovo più tardi.';

  @override
  String get importSyncing => 'Sincronizzazione con Trakt…';

  @override
  String get importGoConnect => 'Vai a Collega Trakt';

  @override
  String get importExportData => 'Esporta i miei dati';

  @override
  String get importSaved => 'history.csv salvato';

  @override
  String get importApps => 'App';

  @override
  String get importData => 'Dati';

  @override
  String get importWord => 'Importa';

  @override
  String get connected => 'Collegato';

  @override
  String get importTvTime =>
      'Chiedi a TV Time una copia dei tuoi dati (nelle impostazioni o nella pagina di assistenza, «download my data»). Ti invieranno un file via email.';

  @override
  String get importLetterboxd =>
      'Settings, poi Import & Export, poi Export your data.';

  @override
  String get importImdb =>
      'Le tue Ratings o Watchlist, poi il menu, poi Export.';

  @override
  String get importNetflix =>
      'Account, Profile, Viewing activity, poi Download all (in fondo alla pagina).';

  @override
  String get statEpisodeTime => 'Tempo passato con gli episodi';

  @override
  String get statEpisodes => 'Totale episodi visti';

  @override
  String statAcross(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'In $n serie',
      one: 'In $n serie',
    );
    return '$_temp0';
  }

  @override
  String get statMostWatched => 'Serie più viste';

  @override
  String get statShowsByStatus => 'Serie per stato';

  @override
  String get statAddedShows => 'Serie aggiunte';

  @override
  String get statInLibrary => 'Nella tua libreria';

  @override
  String get statMovieTime => 'Tempo passato con i film';

  @override
  String statOfLibrary(Object n) {
    return 'Di $n nella tua libreria';
  }

  @override
  String get statMoviesByStatus => 'Film per stato';

  @override
  String get statNothing => 'Ancora niente da mostrare.';

  @override
  String get advertisement => 'Pubblicità';

  @override
  String get sponsored => 'Sponsorizzato';
}
