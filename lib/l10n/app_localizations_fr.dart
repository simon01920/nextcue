// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get cancel => 'Annuler';

  @override
  String get close => 'Fermer';

  @override
  String get save => 'Enregistrer';

  @override
  String get remove => 'Retirer';

  @override
  String get undo => 'Annuler';

  @override
  String get skip => 'Passer';

  @override
  String get back => 'Retour';

  @override
  String get add => 'Ajouter';

  @override
  String get share => 'Partager';

  @override
  String get reload => 'Recharger';

  @override
  String get loading => 'Chargement…';

  @override
  String get notSet => 'Non défini';

  @override
  String get loadingFailed => 'Échec du chargement.';

  @override
  String get errorTryAgain => 'Une erreur est survenue. Réessayez.';

  @override
  String errorWithCode(Object code) {
    return 'Ça n’a pas marché ($code). Réessayez.';
  }

  @override
  String get unknown => 'Inconnu';

  @override
  String get show => 'Série';

  @override
  String get shows => 'Séries';

  @override
  String get movie => 'Film';

  @override
  String get movies => 'Films';

  @override
  String get series => 'Série';

  @override
  String get explore => 'Explorer';

  @override
  String get profile => 'Profil';

  @override
  String get settings => 'Réglages';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Mot de passe';

  @override
  String get username => 'Nom d’utilisateur';

  @override
  String get country => 'Pays';

  @override
  String get comments => 'Commentaires';

  @override
  String get privacy => 'Confidentialité';

  @override
  String get today => 'Aujourd’hui';

  @override
  String get yesterday => 'Hier';

  @override
  String get earlier => 'Avant';

  @override
  String get justNow => 'à l’instant';

  @override
  String minutesAgo(Object n) {
    return 'il y a $n min';
  }

  @override
  String hoursAgo(Object n) {
    return 'il y a $n h';
  }

  @override
  String daysAgo(Object n) {
    return 'il y a $n j';
  }

  @override
  String monthsAgo(Object n) {
    return 'il y a $n mois';
  }

  @override
  String get nowShort => 'maintenant';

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
    return '$n j';
  }

  @override
  String showsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n séries',
      one: '$n série',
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
    return 'Épisode $n';
  }

  @override
  String seasonN(Object n) {
    return 'Saison $n';
  }

  @override
  String seasonsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n saisons',
      one: '$n saison',
    );
    return '$_temp0';
  }

  @override
  String get watching => 'En cours';

  @override
  String get planToWatch => 'À voir';

  @override
  String get completed => 'Terminé';

  @override
  String get stopped => 'Abandonné';

  @override
  String get notStarted => 'Pas commencé';

  @override
  String get watchLater => 'À regarder plus tard';

  @override
  String get notAdded => 'Non ajouté';

  @override
  String get newEpisode => 'Nouvel épisode';

  @override
  String get statusEnded => 'Terminée';

  @override
  String get statusContinuing => 'En cours de diffusion';

  @override
  String get statusUpcoming => 'À venir';

  @override
  String get statusReleased => 'Sorti';

  @override
  String get statusAnnounced => 'Annoncé';

  @override
  String get statusInProduction => 'En production';

  @override
  String get statusCancelled => 'Annulé';

  @override
  String get genreAction => 'Action';

  @override
  String get genreAdventure => 'Aventure';

  @override
  String get genreAnimation => 'Animation';

  @override
  String get genreAnime => 'Anime';

  @override
  String get genreChildren => 'Jeunesse';

  @override
  String get genreComedy => 'Comédie';

  @override
  String get genreCrime => 'Policier';

  @override
  String get genreDocumentary => 'Documentaire';

  @override
  String get genreDrama => 'Drame';

  @override
  String get genreFamily => 'Famille';

  @override
  String get genreFantasy => 'Fantasy';

  @override
  String get genreFood => 'Cuisine';

  @override
  String get genreGameShow => 'Jeu télévisé';

  @override
  String get genreHistory => 'Histoire';

  @override
  String get genreHorror => 'Horreur';

  @override
  String get genreMartialArts => 'Arts martiaux';

  @override
  String get genreMiniSeries => 'Mini-série';

  @override
  String get genreMusic => 'Musique';

  @override
  String get genreMusical => 'Comédie musicale';

  @override
  String get genreMystery => 'Mystère';

  @override
  String get genreNews => 'Actualités';

  @override
  String get genrePsychological => 'Psychologique';

  @override
  String get genreReality => 'Téléréalité';

  @override
  String get genreRomance => 'Romance';

  @override
  String get genreSciFi => 'Science-fiction';

  @override
  String get genreSliceOfLife => 'Tranche de vie';

  @override
  String get genreSoap => 'Feuilleton';

  @override
  String get genreSport => 'Sport';

  @override
  String get genreSupernatural => 'Surnaturel';

  @override
  String get genreSuspense => 'Suspense';

  @override
  String get genreTalkShow => 'Talk-show';

  @override
  String get genreThriller => 'Thriller';

  @override
  String get genreTravel => 'Voyage';

  @override
  String get genreWar => 'Guerre';

  @override
  String get genreWestern => 'Western';

  @override
  String get introTitle1a => 'Suivez mieux.';

  @override
  String get introTitle1b => 'Sachez la suite.';

  @override
  String get introBody1 =>
      'NextCue est la maison de vos séries et de vos films. Vous savez toujours exactement quel épisode vient ensuite.';

  @override
  String get introTitle2a => 'Glissez. Vu.';

  @override
  String get introTitle2b => 'Terminé.';

  @override
  String get introBody2 =>
      'Un geste marque un épisode comme vu, le geste inverse l’annule. Rester à jour n’a jamais été aussi rapide.';

  @override
  String get introTitle3a => 'Vous hésitez ?';

  @override
  String get introTitle3b => 'Tournez la roue.';

  @override
  String get introBody3 =>
      'Laissez la roue ou une pièce choisir le programme du soir dans votre liste, pour passer la soirée à regarder, pas à chercher.';

  @override
  String get introTitle4a => 'Votre étagère.';

  @override
  String get introTitle4b => 'Vos statistiques.';

  @override
  String get introBody4 =>
      'Les titres terminés s’alignent sur une étagère de collection, et chaque épisode vu nourrit vos statistiques et vos graphiques.';

  @override
  String get introContinue => 'Continuer';

  @override
  String get introJoin => 'S’inscrire';

  @override
  String introLegal(Object terms, Object privacy) {
    return 'En continuant, vous acceptez ces documents : $terms et $privacy.';
  }

  @override
  String get introTerms => 'Conditions d’utilisation';

  @override
  String get introPrivacy => 'Politique de confidentialité';

  @override
  String get tagline => 'Suivez toutes vos séries. Ne manquez rien.';

  @override
  String get displayName => 'Nom affiché';

  @override
  String get logIn => 'Se connecter';

  @override
  String get register => 'S’inscrire';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get continueWithApple => 'Continuer avec Apple';

  @override
  String get continueWithGoogle => 'Continuer avec Google';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get enterEmailFirst =>
      'Saisissez votre e-mail ci-dessus, puis touchez à nouveau.';

  @override
  String resetLinkSent(Object email) {
    return 'Si un compte existe pour $email, un lien de réinitialisation est en route.';
  }

  @override
  String get haveAccount => 'Vous avez déjà un compte ?';

  @override
  String get noAccount => 'Pas encore de compte ?';

  @override
  String get tryDemo => 'Essayer la démo';

  @override
  String get tryDemoHint => 'Un compte tout prêt avec des séries à explorer';

  @override
  String get hidePassword => 'Masquer le mot de passe';

  @override
  String get showPassword => 'Afficher le mot de passe';

  @override
  String get ruleLength => 'Au moins 8 caractères';

  @override
  String get ruleUpper => 'Une majuscule';

  @override
  String get ruleLower => 'Une minuscule';

  @override
  String get ruleNumber => 'Un chiffre';

  @override
  String get ruleNoName => 'Aucune partie de votre nom ni de votre e-mail';

  @override
  String passwordNeeds(Object rules) {
    return 'Le mot de passe doit respecter : $rules.';
  }

  @override
  String get authNeedsOnline => 'Il faut un compte en ligne pour cela.';

  @override
  String get authCancelled => 'Connexion annulée.';

  @override
  String get authInvalidEmail => 'Saisissez une adresse e-mail valide.';

  @override
  String get authShortPassword =>
      'Le mot de passe doit contenir au moins 6 caractères.';

  @override
  String get authEmailTaken => 'Un compte existe déjà avec cet e-mail.';

  @override
  String get authNoAccount =>
      'Aucun compte pour cet e-mail, inscrivez-vous d’abord.';

  @override
  String get authWrongPassword => 'Mot de passe incorrect.';

  @override
  String get authNotSignedIn => 'Vous n’êtes pas connecté.';

  @override
  String get authGoogleFailed =>
      'Échec de la connexion avec Google. Réessayez.';

  @override
  String get authNotAllowedHere =>
      'La connexion n’est pas autorisée depuis cette adresse.';

  @override
  String get authWeakPassword => 'Ce mot de passe est trop faible.';

  @override
  String get authLinkUsed =>
      'Ce lien a expiré ou a déjà servi. Demandez un nouvel e-mail.';

  @override
  String get authLoginAgain =>
      'Par sécurité, déconnectez-vous, reconnectez-vous, puis réessayez.';

  @override
  String get authEmailSentRecently =>
      'Un e-mail vient de vous être envoyé. Regardez votre boîte de réception ou patientez une minute.';

  @override
  String get authWrongLogin => 'E-mail ou mot de passe incorrect.';

  @override
  String get authDisabled => 'Ce compte a été désactivé.';

  @override
  String get authTooManyTries =>
      'Trop de tentatives. Patientez un instant et réessayez.';

  @override
  String get authNoConnection =>
      'Pas de connexion. Vérifiez votre réseau et réessayez.';

  @override
  String get authMethodOff =>
      'Ce mode de connexion n’est pas encore activé dans l’application.';

  @override
  String get authUsePassword =>
      'Cet e-mail a déjà un compte. Connectez-vous avec votre mot de passe.';

  @override
  String get authAllowPopups =>
      'Autorisez les fenêtres pop-up pour ce site, puis réessayez.';

  @override
  String get authEmailConfirmed =>
      'E-mail confirmé. Connectez-vous pour continuer.';

  @override
  String get authNameLength => 'Le nom doit contenir de 1 à 40 caractères.';

  @override
  String get authSessionExpired => 'Votre session a expiré. Reconnectez-vous.';

  @override
  String get emailNotSent => 'L’e-mail n’a pas pu être envoyé. Réessayez.';

  @override
  String get codeNotSent => 'Le code n’a pas pu être envoyé.';

  @override
  String get codeNotChecked => 'Le code n’a pas pu être vérifié. Réessayez.';

  @override
  String codeWait(Object seconds) {
    return 'Patientez $seconds secondes avant de demander un autre code.';
  }

  @override
  String get codeTooManyToday =>
      'Trop de codes demandés aujourd’hui. Réessayez demain.';

  @override
  String get codeAskFirst => 'Demandez d’abord un nouveau code.';

  @override
  String get codeExpiredAsk => 'Ce code a expiré. Demandez-en un nouveau.';

  @override
  String get codeTooManyTries =>
      'Trop d’essais incorrects. Demandez un nouveau code.';

  @override
  String codeWrong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ce code est incorrect. Il reste $n essais.',
      one: 'Ce code est incorrect. Il reste $n essai.',
    );
    return '$_temp0';
  }

  @override
  String get verifyTitle => 'Confirmez votre e-mail';

  @override
  String get verifySixDigits => 'Saisissez les 6 chiffres du code.';

  @override
  String get verifyYourAddress => 'votre adresse';

  @override
  String verifyCodeResent(Object email) {
    return 'Un nouveau code a été envoyé à $email.';
  }

  @override
  String verifyLinkResent(Object email, Object button) {
    return 'Un lien de confirmation a été envoyé à $email. Ouvrez-le, puis touchez « $button ».';
  }

  @override
  String verifyLinkIntro(Object email) {
    return 'Nous avons envoyé un lien de confirmation à $email. Ouvrez-le sur cet appareil, puis revenez ici. S’il n’apparaît pas, regardez dans vos spams.';
  }

  @override
  String verifyCodeIntro(Object email) {
    return 'Nous avons envoyé un code à 6 chiffres à $email. Saisissez-le ci-dessous. S’il n’apparaît pas, regardez dans vos spams.';
  }

  @override
  String get verifyOpenedLink => 'J’ai ouvert le lien';

  @override
  String get verifyNotYet =>
      'Pas encore confirmé. Ouvrez d’abord le lien reçu par e-mail.';

  @override
  String get confirm => 'Confirmer';

  @override
  String verifySendAgainIn(Object seconds) {
    return 'Renvoyer dans $seconds s';
  }

  @override
  String get verifySendAgain => 'Renvoyer l’e-mail';

  @override
  String get verifyOtherAccount => 'Utiliser un autre compte';

  @override
  String get watchList => 'Ma liste';

  @override
  String get upcoming => 'À venir';

  @override
  String get watchlistEmpty => 'Votre liste est vide !';

  @override
  String get watchlistEmptyHint => 'Ajoutez les séries que vous voulez voir.';

  @override
  String get browseAllShows => 'Parcourir toutes les séries';

  @override
  String get browseAllMovies => 'Parcourir tous les films';

  @override
  String get continueWatching => 'Reprendre';

  @override
  String get staleShows => 'Pas vues depuis un moment';

  @override
  String get allFiltered => 'Tout est masqué par le filtre';

  @override
  String get allFilteredHint =>
      'Modifiez le filtre des chaînes dans Réglages > À venir.';

  @override
  String get filterNetworks => 'Filtrer les chaînes';

  @override
  String get nothingUpcoming => 'Rien à venir pour l’instant !';

  @override
  String get nothingUpcomingHint =>
      'Les épisodes des séries que vous suivez apparaîtront ici.';

  @override
  String get thisWeek => 'Cette semaine';

  @override
  String get later => 'Plus tard';

  @override
  String get scrollUpForHistory =>
      'Faites défiler vers le haut pour voir l’historique';

  @override
  String get nothingAiring => 'Rien ce jour-là.';

  @override
  String caughtUpCount(Object n) {
    return 'À jour ($n)';
  }

  @override
  String get allCaughtUp => 'À jour';

  @override
  String unwatchedSnack(Object title, Object episode) {
    return '$title $episode marqué comme non vu';
  }

  @override
  String watchedSnack(Object title, Object episode) {
    return '$title $episode marqué comme vu';
  }

  @override
  String get latest => 'Dernier';

  @override
  String get days => 'Jours';

  @override
  String get unwatch => 'Non vu';

  @override
  String get upcomingMoviesEmpty => 'Aucun film à venir !';

  @override
  String get upcomingMoviesHint => 'Ajoutez les films que vous voulez voir.';

  @override
  String get watchNext => 'À suivre';

  @override
  String get watchHistory => 'Historique';

  @override
  String get historyEmpty =>
      'Rien de vu pour l’instant.\nLes épisodes cochés apparaissent ici pour que vous puissiez corriger une erreur.';

  @override
  String historyLast(Object n) {
    return 'Vos $n derniers épisodes';
  }

  @override
  String get historyAll => 'C’est tout ce que vous avez vu';

  @override
  String historySeeAll(Object n) {
    return 'Tout l’historique ($n)';
  }

  @override
  String watchedAgo(Object ago) {
    return 'Vu $ago';
  }

  @override
  String get markNotWatched => 'Marquer comme non vu';

  @override
  String get markedNotWatched => 'Marqué comme non vu';

  @override
  String markEpisodeWatched(Object episode) {
    return 'Marquer $episode comme vu';
  }

  @override
  String get unwatchLast => 'Annuler le dernier épisode';

  @override
  String markAllWatched(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Marquer les $n épisodes comme vus',
      one: 'Marquer $n épisode comme vu',
    );
    return '$_temp0';
  }

  @override
  String get clearHistoryOfTitle => 'Effacer l’historique de ce titre';

  @override
  String get addFavourite => 'Ajouter aux favoris';

  @override
  String get removeFavourite => 'Retirer des favoris';

  @override
  String shelfFull(Object n) {
    return 'L’étagère des favoris est pleine ($n). Retirez-en un d’abord.';
  }

  @override
  String get openDetails => 'Ouvrir la fiche';

  @override
  String get removeFromLists => 'Retirer de mes listes';

  @override
  String episodesOf(Object watched, Object total) {
    return '$watched épisodes sur $total';
  }

  @override
  String episodesWatchedOf(Object watched, Object total) {
    return '$watched épisodes vus sur $total';
  }

  @override
  String get status => 'Statut';

  @override
  String removedFromLists(Object title) {
    return '$title retiré de vos listes';
  }

  @override
  String addedToPlan(Object title) {
    return '$title ajouté à « À voir »';
  }

  @override
  String get removeShowQ => 'Retirer cette série ?';

  @override
  String get removeMovieQ => 'Retirer ce film ?';

  @override
  String removeManyQ(Object titles) {
    return 'Retirer $titles ?';
  }

  @override
  String removeSure(Object titles) {
    return 'Voulez-vous vraiment retirer $titles de votre bibliothèque ?';
  }

  @override
  String removeKeepQ(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Vous avez vu $n épisodes.',
      one: 'Vous avez vu $n épisode.',
    );
    return '$_temp0 Le garder dans l’historique et les statistiques, ou le supprimer aussi ?';
  }

  @override
  String get keepHistory => 'Garder l’historique';

  @override
  String get deleteEpisodes => 'Supprimer les épisodes';

  @override
  String removedTitles(Object titles) {
    return '$titles : retrait effectué';
  }

  @override
  String removedTitlesHistory(Object titles) {
    return '$titles : retrait effectué, épisodes vus compris';
  }

  @override
  String get upNext => 'À suivre';

  @override
  String episodeMarkedWatched(Object episode) {
    return '$episode marqué comme vu';
  }

  @override
  String get markWatched => 'Marquer comme vu';

  @override
  String get markedWatched => 'Marqué comme vu';

  @override
  String get watchedRewind => 'Vu. N’oubliez pas de rembobiner.';

  @override
  String get tape => 'Cassette';

  @override
  String get tapeHint => 'Touchez deux fois pour l’examiner';

  @override
  String get tapeTurnHint => 'Cassette. Glissez sur le côté pour la tourner.';

  @override
  String get tapeTurned => 'Tournée';

  @override
  String get tapeFront => 'Face avant';

  @override
  String get tapeSpine => 'Tranche';

  @override
  String get tapeOpenSide => 'Côté ouvert, étiquette de la cassette';

  @override
  String get tapeBack => 'Face arrière';

  @override
  String tapeDegrees(Object n) {
    return '$n degrés';
  }

  @override
  String tapeNext(Object episode) {
    return 'ensuite $episode';
  }

  @override
  String get favourites => 'Favoris';

  @override
  String get favouritesEmpty =>
      'Touchez le cœur d’une série ou d’un film pour ranger sa cassette ici.';

  @override
  String get about => 'Infos';

  @override
  String get episodes => 'Épisodes';

  @override
  String get more => 'Plus';

  @override
  String get startWatching => 'Commencer';

  @override
  String get customize => 'Personnaliser';

  @override
  String get takeOffShelf => 'Retirer de l’étagère';

  @override
  String get addToShelf => 'Mettre sur l’étagère des favoris';

  @override
  String get stopWatching => 'Arrêter de regarder';

  @override
  String get removeShow => 'Retirer la série';

  @override
  String get removeMovie => 'Retirer le film';

  @override
  String shareTitle(Object title) {
    return '$title : je le suis sur NextCue';
  }

  @override
  String get copied => 'Copié dans le presse-papiers';

  @override
  String get changePoster => 'Changer l’affiche';

  @override
  String get changeBanner => 'Changer la bannière';

  @override
  String get cast => 'Distribution';

  @override
  String get peopleAlsoWatched => 'Ils ont aussi regardé';

  @override
  String get whereToWatch => 'Où regarder';

  @override
  String get lookingUp => 'Recherche…';

  @override
  String get offersFailed =>
      'Vérification impossible pour l’instant. Réessayez plus tard.';

  @override
  String notOnJustWatch(Object country) {
    return 'Absent de JustWatch pour $country';
  }

  @override
  String get dataFromJustWatch => 'Données de JustWatch';

  @override
  String get offerStream => 'Streaming';

  @override
  String get offerFree => 'Gratuit';

  @override
  String get offerRent => 'Louer';

  @override
  String get offerBuy => 'Acheter';

  @override
  String get offerYours => 'À vous';

  @override
  String get offerYourService => 'votre service';

  @override
  String get askInterestShow =>
      'Qu’est-ce qui vous attire le plus dans cette série ?';

  @override
  String get askInterestMovie =>
      'Qu’est-ce qui vous attire le plus dans ce film ?';

  @override
  String get pickAny => 'Plusieurs choix possibles';

  @override
  String get interestCast => 'La distribution';

  @override
  String get interestPremise => 'L’histoire';

  @override
  String get interestCreators => 'Les créateurs';

  @override
  String get interestNetwork => 'La chaîne/plateforme';

  @override
  String get interestStudio => 'Le studio';

  @override
  String get interestFranchise => 'La saga ou l’univers';

  @override
  String get interestReviews => 'Les critiques';

  @override
  String get interestFriend => 'Un ami me l’a conseillé';

  @override
  String get askRecommend => 'Le recommanderiez-vous ?';

  @override
  String get yes => 'Oui';

  @override
  String get maybe => 'Peut-être';

  @override
  String get no => 'Non';

  @override
  String get showInfo => 'À propos de la série';

  @override
  String get movieInfo => 'À propos du film';

  @override
  String addedByShow(Object n) {
    return '$n personnes ont ajouté cette série';
  }

  @override
  String addedByMovie(Object n) {
    return '$n personnes ont ajouté ce film';
  }

  @override
  String traktRating(Object rating, Object votes) {
    return 'Note Trakt : $rating sur 10 pour $votes votes';
  }

  @override
  String get continueTracking => 'Continuer le suivi';

  @override
  String get allEpisodes => 'Tous les épisodes';

  @override
  String markedUnwatchedX(Object what) {
    return '$what : marqué comme non vu';
  }

  @override
  String markedWatchedX(Object what) {
    return '$what : marqué comme vu';
  }

  @override
  String get whereWatched => 'Où l’avez-vous regardé ?';

  @override
  String get whereTheater => 'Cinéma';

  @override
  String get whereOther => 'Autre';

  @override
  String get whereUnofficial => 'Non officiel';

  @override
  String get rateShow => 'Notez cette série';

  @override
  String get rateMovie => 'Notez ce film';

  @override
  String get showRating => 'Note de la série';

  @override
  String get movieRating => 'Note du film';

  @override
  String get noArtwork => 'Aucune autre image disponible.';

  @override
  String get posterUpdated => 'Affiche modifiée';

  @override
  String get bannerUpdated => 'Bannière modifiée';

  @override
  String get selected => 'Choisie';

  @override
  String get spoilersAhead => 'Attention, spoilers';

  @override
  String get spoilersBody =>
      'Vous n’avez pas encore marqué cet épisode comme vu, et la discussion parle de tout ce qui s’y passe.\n\nMarquez-le d’abord comme vu, ou regardez à vos risques et périls.';

  @override
  String get notYet => 'Pas encore';

  @override
  String get peekAnyway => 'Regarder quand même';

  @override
  String get markAsWatched => 'Marquer comme vu';

  @override
  String get watched => 'Vu';

  @override
  String get notWatched => 'Non vu';

  @override
  String get markToRate =>
      'Marquez l’épisode comme vu pour le noter, réagir et choisir votre personnage préféré.';

  @override
  String get watchedOn => 'Regardé sur';

  @override
  String get devicePhone => 'Téléphone';

  @override
  String get deviceTablet => 'Tablette';

  @override
  String get deviceLaptop => 'Ordinateur';

  @override
  String get rateBad => 'Mauvais';

  @override
  String get rateOk => 'OK';

  @override
  String get rateGood => 'Bon';

  @override
  String get rateGreat => 'Super';

  @override
  String get rateWow => 'Waouh';

  @override
  String get rateEpisode => 'Notez cet épisode';

  @override
  String get episodeRating => 'Note de l’épisode';

  @override
  String get rating => 'Note';

  @override
  String get notRated => 'non noté';

  @override
  String starsOf(Object n) {
    return '$n étoiles sur 5';
  }

  @override
  String get howFeel => 'Qu’avez-vous ressenti ?';

  @override
  String get feelShocked => 'Choc';

  @override
  String get feelFrustrated => 'Frustration';

  @override
  String get feelSad => 'Tristesse';

  @override
  String get feelReflective => 'Réflexion';

  @override
  String get feelTouched => 'Émotion';

  @override
  String get feelAmused => 'Amusement';

  @override
  String get feelScared => 'Peur';

  @override
  String get feelBored => 'Ennui';

  @override
  String get feelUnderstood => 'Empathie';

  @override
  String get feelThrilled => 'Exaltation';

  @override
  String get feelConfused => 'Confusion';

  @override
  String get feelTense => 'Tension';

  @override
  String get favoriteQ => 'Qui était votre favori ?';

  @override
  String get episodeInfo => 'À propos de l’épisode';

  @override
  String get noSynopsis => 'Pas encore de description.';

  @override
  String get pullForDiscussion => 'Tirez vers le haut pour la discussion';

  @override
  String get discussionLocked => 'Discussion verrouillée';

  @override
  String get discussionLockedHint =>
      'Terminez d’abord l’épisode : ici, ça spoile.';

  @override
  String get unlockDiscussion => 'Déverrouiller la discussion';

  @override
  String get discussion => 'Discussion';

  @override
  String get write => 'Écrire';

  @override
  String get commentsFailed =>
      'Impossible de charger les commentaires. Réessayez plus tard.';

  @override
  String get noEpisodeComments => 'Pas encore de commentaire sur cet épisode.';

  @override
  String get commentMinWords => 'Écrivez au moins 5 mots.';

  @override
  String get commentDemo =>
      'Pour commenter, il vous faut votre propre compte. Le compte de démo sert juste à découvrir.';

  @override
  String get commentConnectTitle => 'Connectez Trakt pour participer';

  @override
  String get commentConnectBody =>
      'Les commentaires, réponses et « j’aime » sont publiés avec votre compte Trakt. Connectez-le une fois dans les Réglages.';

  @override
  String get notNow => 'Pas maintenant';

  @override
  String get openSettings => 'Ouvrir les Réglages';

  @override
  String get postFailed => 'Publication impossible. Réessayez.';

  @override
  String get addComment => 'Ajouter un commentaire';

  @override
  String replyTo(Object user) {
    return 'Répondre à $user';
  }

  @override
  String get commentRules => 'Publié sur Trakt, en anglais. Au moins 5 mots.';

  @override
  String get commentHint => 'Qu’en avez-vous pensé ?';

  @override
  String commentReview(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n mots',
      one: '$n mot',
    );
    return '$_temp0 : Trakt le publiera comme critique.';
  }

  @override
  String get containsSpoilers => 'Contient des spoilers';

  @override
  String get containsSpoilersHint =>
      'Les autres le verront masqué jusqu’à ce qu’ils le touchent.';

  @override
  String get posting => 'Publication…';

  @override
  String get post => 'Publier';

  @override
  String get fromTrakt => 'de Trakt';

  @override
  String get writeComment => 'Écrire un commentaire';

  @override
  String get sortBy => 'Trier par';

  @override
  String get popular => 'Populaires';

  @override
  String get newest => 'Récents';

  @override
  String get noComments => 'Pas encore de commentaire.';

  @override
  String get spoilerTap => 'Spoiler · touchez pour afficher';

  @override
  String get review => 'Critique';

  @override
  String ratedOf(Object n) {
    return 'noté $n/10';
  }

  @override
  String get like => 'J’aime';

  @override
  String get unlike => 'Je n’aime plus';

  @override
  String get reply => 'Répondre';

  @override
  String get repliesFailed => 'Impossible de charger les réponses.';

  @override
  String repliesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n réponses',
      one: '$n réponse',
    );
    return '$_temp0';
  }

  @override
  String get traktUser => 'Utilisateur Trakt';

  @override
  String get feed => 'Fil';

  @override
  String get discover => 'Découvrir';

  @override
  String get activity => 'Activité';

  @override
  String get search => 'Rechercher';

  @override
  String get searchShowsMovies => 'Rechercher des séries et des films';

  @override
  String get showsAndMovies => 'Séries et films';

  @override
  String get users => 'Utilisateurs';

  @override
  String get groups => 'Groupes';

  @override
  String get keepTyping => 'Continuez à écrire…';

  @override
  String get sorry => 'Désolé !';

  @override
  String noMatchesFor(Object query) {
    return 'Aucun résultat pour « $query »';
  }

  @override
  String get noMatches => 'Aucun résultat';

  @override
  String get trendingFallback => 'Un titre en vogue cette semaine sur NextCue.';

  @override
  String get tasteProfile => 'Vos goûts';

  @override
  String get tastePersonalise => 'Personnalisez vos suggestions';

  @override
  String get tasteIn30s => 'Dites-nous ce que vous aimez en 30 secondes';

  @override
  String favouritesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n favoris',
      one: '$n favori',
    );
    return '$_temp0';
  }

  @override
  String get topShowsForYou => 'Les meilleures séries pour vous';

  @override
  String get moviesForYou => 'Des films pour vous';

  @override
  String get mostAnticipated => 'Les séries les plus attendues';

  @override
  String get trendingMovies => 'Films en vogue';

  @override
  String get decideForMe => 'Vous hésitez ? On choisit pour vous';

  @override
  String decideCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Tirez au sort une de vos $n séries',
      one: 'Tirez au sort votre $n série',
    );
    return '$_temp0';
  }

  @override
  String get decideNeedsTwo => 'Ajoutez au moins 2 séries à votre liste';

  @override
  String watchedByCount(Object n) {
    return 'Vu par $n personnes';
  }

  @override
  String get browse => 'Parcourir';

  @override
  String get tvShows => 'Séries';

  @override
  String get browseFailed => 'Impossible de charger les titres.';

  @override
  String get browseEmpty => 'Rien à parcourir pour l’instant.';

  @override
  String get decide => 'Choisir';

  @override
  String get decideEmpty => 'Ajoutez au moins 2 séries\nà votre liste.';

  @override
  String get flipAgain => 'Relancer la pièce';

  @override
  String get spinAgain => 'Tourner encore';

  @override
  String get rollAgain => 'Tirer encore';

  @override
  String get pickIs => 'Et c’est…';

  @override
  String get spinning => 'Ça tourne…';

  @override
  String get flickWheel => 'Lancez la roue ou touchez Tourner';

  @override
  String get spin => 'Tourner';

  @override
  String showsInDrum(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n séries dans le tambour',
      one: '$n série dans le tambour',
    );
    return '$_temp0';
  }

  @override
  String get rolling => 'Tirage…';

  @override
  String get roll => 'Tirer';

  @override
  String get flipping => 'Lancer en cours…';

  @override
  String get flip => 'Lancer la pièce';

  @override
  String get tonightWatching => 'Ce soir, vous regardez';

  @override
  String get collection => 'Collection';

  @override
  String get noTapes => 'Pas encore de cassette';

  @override
  String get noTapesHint =>
      'Suivez des séries et des films pour remplir vos étagères.';

  @override
  String tapesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n cassettes',
      one: '$n cassette',
    );
    return '$_temp0';
  }

  @override
  String shelfRange(Object from, Object to, Object total) {
    return '$from–$to sur $total';
  }

  @override
  String selectedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sélectionnés',
      one: '$n sélectionné',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Effacer la sélection';

  @override
  String get listView => 'Vue en liste';

  @override
  String get tileView => 'Vue en grille';

  @override
  String get noShowsYet => 'Pas encore de série';

  @override
  String get noMoviesYet => 'Pas encore de film';

  @override
  String get addShowsHint =>
      'Ajoutez des séries depuis Explorer et elles apparaîtront ici.';

  @override
  String get addMoviesHint =>
      'Ajoutez des films depuis Explorer et ils apparaîtront ici.';

  @override
  String removeTitles(Object titles) {
    return 'Retirer $titles';
  }

  @override
  String get selectForRemoval => 'Sélectionner pour retirer';

  @override
  String watchedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n vus',
      one: '$n vu',
    );
    return '$_temp0';
  }

  @override
  String get next => 'Suivant';

  @override
  String get showMyPicks => 'Voir mes suggestions';

  @override
  String get quizGenresTitle => 'Qu’aimez-vous regarder ?';

  @override
  String get quizGenresHint =>
      'Choisissez-en autant que vous voulez. NextCue s’en sert pour ses suggestions.';

  @override
  String get quizPlenty =>
      'C’est largement suffisant. Nous avons saisi vos goûts.';

  @override
  String get quizTap =>
      'Touchez un titre et nous en suggérerons de semblables.';

  @override
  String quizProgress(Object percent) {
    return 'Profil de goûts : $percent %. Continuez, ou arrêtez quand vous voulez.';
  }

  @override
  String get quizTitlesTitle => 'Choisissez quelques favoris';

  @override
  String get quizTitlesHint =>
      'Touchez les séries et films que vous avez aimés.';

  @override
  String get quizThreeBest => 'Trois ou plus, c’est l’idéal.';

  @override
  String quizPicked(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n choisis.',
      one: '$n choisi.',
    );
    return '$_temp0';
  }

  @override
  String likeTitle(Object title) {
    return 'Comme $title';
  }

  @override
  String get tasteIntro =>
      'NextCue apprend de ce que vous aimez, notez et regardez. Affinez ici ; les suggestions d’Explorer changent aussitôt.';

  @override
  String get tasteWeThink => 'Ce que vous aimez, selon nous';

  @override
  String get tasteGenres => 'Vos genres';

  @override
  String get tasteLoved => 'Les titres que vous adorez';

  @override
  String get tasteLovedEmpty =>
      'Ajoutez des titres que vous adorez et nous en trouverons d’autres.';

  @override
  String get tasteNotForYou => 'Pas pour vous';

  @override
  String get tasteNotForYouEmpty =>
      'Les titres d’ici, et ceux qui leur ressemblent, sont moins montrés.';

  @override
  String get tasteAlso => 'Nous apprenons aussi de';

  @override
  String tasteSourceRated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n titres notés 8 ou plus',
      one: '$n titre noté 8 ou plus',
    );
    return '$_temp0';
  }

  @override
  String get tasteSourceWatched => 'Les séries que vous regardez le plus';

  @override
  String get tasteSourceTrakt =>
      'Les suggestions personnelles de Trakt, s’il est connecté';

  @override
  String get tasteStart =>
      'Choisissez ci-dessous quelques genres ou titres pour commencer.';

  @override
  String tasteLess(Object genres) {
    return 'Vous aimez moins : $genres';
  }

  @override
  String removeTitle(Object title) {
    return 'Retirer $title';
  }

  @override
  String get tasteAddLoved => 'Une série ou un film que vous adorez';

  @override
  String get tasteAddNot => 'Une série ou un film qui n’est pas pour vous';

  @override
  String get guest => 'Invité';

  @override
  String get tvTime => 'Temps de séries';

  @override
  String get episodesWatched => 'Épisodes vus';

  @override
  String get movieTime => 'Temps de films';

  @override
  String get moviesWatched => 'Films vus';

  @override
  String get favouritesShelf => 'Étagère des favoris';

  @override
  String get stats => 'Statistiques';

  @override
  String get trackShowsHint => 'Suivez des séries pour les voir ici';

  @override
  String get trackMoviesHint => 'Suivez des films pour les voir ici';

  @override
  String get edit => 'Modifier';

  @override
  String get inviteText => 'Suis tes séries avec moi sur NextCue !';

  @override
  String get inviteCopied => 'Invitation copiée';

  @override
  String get helpCenter => 'Aide';

  @override
  String get helpText =>
      '• Touchez la coche à côté d’un épisode pour le marquer comme vu.\n• Appuyez longuement sur une série ou un film pour les actions rapides.\n• Tirez votre liste vers le bas pour voir l’historique et corriger une erreur.\n• Le bouton + dans Explorer ajoute un titre à « À voir ».';

  @override
  String get helpCredit => 'Données fournies par TheTVDB.';

  @override
  String get gotIt => 'Compris';

  @override
  String get following => 'Abonnements';

  @override
  String get followers => 'Abonnés';

  @override
  String get months => 'Mois';

  @override
  String get daysAmount => 'Jours';

  @override
  String get hours => 'Heures';

  @override
  String get searchFollowing => 'Rechercher dans vos abonnements';

  @override
  String get peopleYouFollow => 'Personnes que vous suivez';

  @override
  String get followsYou => 'Vous suit';

  @override
  String get follow => 'Suivre';

  @override
  String get notifications => 'Notifications';

  @override
  String get editProfile => 'Modifier le profil';

  @override
  String get female => 'Femme';

  @override
  String get male => 'Homme';

  @override
  String get nonBinary => 'Non binaire';

  @override
  String get otherGender => 'Autre';

  @override
  String get preferNotToSay => 'Ne pas préciser';

  @override
  String get birthYear => 'Année de naissance';

  @override
  String get gender => 'Genre';

  @override
  String get personalInfo => 'Informations personnelles';

  @override
  String get onlyYouSee => 'Vous êtes seul à les voir.';

  @override
  String get saving => 'Enregistrement…';

  @override
  String get removing => 'Suppression…';

  @override
  String get coverUpdated => 'Couverture modifiée';

  @override
  String get demoReadOnly => 'Le profil de démo ne peut pas être modifié.';

  @override
  String get demoReadOnlyHint =>
      'Créez un compte gratuit pour choisir votre photo et votre couverture.';

  @override
  String get coverPhoto => 'Photo de couverture';

  @override
  String get coverSet => 'Une image de l’un de vos titres';

  @override
  String get coverHint => 'Choisissez une image de vos séries et films';

  @override
  String get searchCountries => 'Rechercher un pays';

  @override
  String get chooseTitle => 'Choisissez un titre';

  @override
  String get coverNeedsTitles =>
      'Ajoutez d’abord des séries ou des films : les couvertures viennent de leurs images.';

  @override
  String get noTvdbArtwork => 'TVDB n’a pas encore d’image pour ce titre.';

  @override
  String artworkN(Object n) {
    return 'Image $n';
  }

  @override
  String get profilePhoto => 'Photo de profil';

  @override
  String get yourPhoto => 'Votre photo';

  @override
  String get changePicture => 'Changer la photo de profil';

  @override
  String get photoHintWeb =>
      'Choisissez un fichier, glissez-le ici ou collez-le (Ctrl+V)';

  @override
  String get photoHintPhone => 'Choisissez parmi vos photos';

  @override
  String get pictureUpdated => 'Photo de profil modifiée';

  @override
  String get photosFailed => 'Impossible d’ouvrir vos photos.';

  @override
  String get checkingPicture => 'Vérification de votre image…';

  @override
  String get pictureRules =>
      'Toute image de votre choix convient : vous, votre animal, un personnage, une affiche. Interdit : nudité, contenu sexuel ou choquant, automutilation, haine et symboles extrémistes.';

  @override
  String get pictureChecked =>
      'Chaque image est vérifiée automatiquement par Cloudflare avant d’apparaître. Cloudflare ne la conserve pas.';

  @override
  String get pictureRefused => 'Image refusée';

  @override
  String get pictureRefusedNotice =>
      'La vérification automatique n’est pas parfaite. Si vous pensez qu’elle se trompe, une personne peut regarder.';

  @override
  String get askForReview => 'Demander une vérification manuelle';

  @override
  String get sendingForReview => 'Envoi pour vérification…';

  @override
  String get sentForReview => 'Envoyée pour vérification';

  @override
  String get sentForReviewBody =>
      'Envoyée pour vérification. Si elle est acceptée, elle devient votre photo de profil ; le résultat s’affichera sous Photo de profil.';

  @override
  String get reviewPending =>
      'Votre dernière image attend une vérification manuelle.';

  @override
  String get reviewRejected =>
      'Votre image a été vérifiée par une personne et refusée.';

  @override
  String get dropPicture => 'Déposez une image ici\nou collez-la avec Ctrl+V';

  @override
  String get noFilePicker =>
      'Ce navigateur ne peut pas ouvrir de sélecteur de fichiers. Glissez une image ici ou collez-la avec Ctrl+V.';

  @override
  String get chooseAnother => 'En choisir une autre';

  @override
  String get chooseFile => 'Choisir un fichier';

  @override
  String get refusedSexual => 'Cette image semble trop dénudée ou sexuelle.';

  @override
  String get refusedGore => 'Cette image semble choquante ou sanglante.';

  @override
  String get refusedHate => 'Cette image semble montrer un symbole extrémiste.';

  @override
  String get refusedOther =>
      'Cette image ne peut pas servir de photo de profil.';

  @override
  String get pictureUnreadable => 'Ce fichier n’est pas une image lisible.';

  @override
  String get pictureTooLarge => 'Cette image est trop volumineuse.';

  @override
  String get pictureTooMany => 'Trop de nouvelles images. Réessayez demain.';

  @override
  String get pictureCheckDown =>
      'Les images ne peuvent pas être vérifiées pour l’instant. Réessayez plus tard.';

  @override
  String get pictureGone =>
      'Cette image n’est plus disponible. Envoyez-la à nouveau.';

  @override
  String get profileNeedsOnline =>
      'Il faut un compte en ligne pour modifier le profil.';

  @override
  String get nextCueUnreachable =>
      'NextCue est injoignable. Vérifiez votre connexion.';

  @override
  String get account => 'Compte';

  @override
  String get app => 'Appli';

  @override
  String get identification => 'Identification';

  @override
  String get userId => 'ID utilisateur';

  @override
  String get changePassword => 'Changer le mot de passe';

  @override
  String get currentPassword => 'Mot de passe actuel';

  @override
  String get newPassword => 'Nouveau mot de passe';

  @override
  String get passwordChanged => 'Mot de passe modifié';

  @override
  String get connectedApps => 'Applications connectées';

  @override
  String get traktDemo =>
      'Trakt n’est pas disponible sur le compte de démo. Créez votre propre compte pour le connecter.';

  @override
  String get importFromApps => 'Importer depuis d’autres applications';

  @override
  String get importFromAppsHint =>
      'Récupérez votre historique de TV Time, Letterboxd, IMDb et d’autres via Trakt';

  @override
  String get traktOff => 'Trakt n’est pas configuré dans cette version.';

  @override
  String get streamingServices => 'Services de streaming';

  @override
  String get myServices => 'Mes services';

  @override
  String get pickServices => 'Choisissez vos services';

  @override
  String get readPrivacy => 'Lire confidentialité et mentions légales';

  @override
  String get privateProfile => 'Profil privé';

  @override
  String get privateProfileHint =>
      'Si votre profil est privé, vous devez approuver les demandes. Seuls vos abonnés voient votre activité.';

  @override
  String get logOut => 'Se déconnecter';

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String get deleteAccountQ => 'Supprimer le compte ?';

  @override
  String get deleteAccountBody =>
      'Votre compte, votre historique, vos listes et vos notes seront supprimés définitivement sur tous les appareils. C’est irréversible.';

  @override
  String get passwordToConfirm => 'Mot de passe pour confirmer';

  @override
  String get deleteFailed => 'Le compte n’a pas pu être supprimé. Réessayez.';

  @override
  String get deleteForever => 'Supprimer définitivement';

  @override
  String get language => 'Langue';

  @override
  String get languageDevice => 'Comme cet appareil';

  @override
  String get languageHint =>
      'Les titres restent en anglais. Les descriptions sont dans votre langue quand TheTVDB les a.';

  @override
  String get commentLanguages => 'Choisir les langues des commentaires';

  @override
  String get commentLanguagesHint =>
      'Par défaut, les commentaires s’affichent en anglais et dans la langue de l’appareil';

  @override
  String get theme => 'Thème';

  @override
  String get themeSystem => 'Suivre le réglage de l’appareil';

  @override
  String get themeLight => 'Mode clair';

  @override
  String get themeDark => 'Mode sombre';

  @override
  String get accentColour => 'Couleur d’accent';

  @override
  String get purple => 'Violet';

  @override
  String get red => 'Rouge';

  @override
  String get blue => 'Bleu';

  @override
  String get green => 'Vert';

  @override
  String get yellow => 'Jaune';

  @override
  String get orange => 'Orange';

  @override
  String get pink => 'Rose';

  @override
  String get teal => 'Turquoise';

  @override
  String get recommendations => 'Recommandations';

  @override
  String get manageDisliked => 'Gérer les séries et films que vous n’aimez pas';

  @override
  String get clearCache => 'Vider le cache';

  @override
  String get cacheCleared => 'Cache vidé';

  @override
  String get tvDataCredit => 'Données des séries : TheTVDB';

  @override
  String get episodesToDisplay => 'Épisodes à afficher';

  @override
  String get showingAllNetworks => 'Toutes les chaînes sont affichées';

  @override
  String hidingNetworks(Object networks) {
    return 'Masquées : $networks';
  }

  @override
  String get hideWatched => 'Masquer les épisodes vus';

  @override
  String get hideWatchedHint =>
      'Les épisodes déjà marqués comme vus quittent À venir';

  @override
  String get notAvailableYet =>
      'Pas encore disponible, bientôt dans une mise à jour';

  @override
  String get showAll => 'Tout afficher';

  @override
  String get noNetworks =>
      'Pas encore de chaîne. Suivez des séries et leurs chaînes apparaîtront ici.';

  @override
  String get networksHint =>
      'Désactivez une chaîne pour masquer ses épisodes dans À venir.';

  @override
  String get networkNothing => 'Rien à venir';

  @override
  String upcomingEpisodes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n épisodes à venir',
      one: '$n épisode à venir',
    );
    return '$_temp0';
  }

  @override
  String get servicesFailed =>
      'Impossible de charger les services. Touchez pour réessayer.';

  @override
  String servicesIntro(Object country) {
    return 'Choisissez les services que vous payez ou utilisez. Ils seront en tête dans Où regarder. Services : $country.';
  }

  @override
  String get notConnected => 'Non connecté';

  @override
  String get traktPerkSync =>
      'Synchronisation dans les deux sens : historique, notes et liste';

  @override
  String get traktPerkDevices => 'Une seule connexion pour tous vos appareils';

  @override
  String get traktPerkComments =>
      'Lisez et écrivez des commentaires sur chaque titre';

  @override
  String get traktPerkTaste => 'De meilleures suggestions selon vos goûts';

  @override
  String get connectTrakt => 'Se connecter à Trakt';

  @override
  String get traktConnected => 'Trakt est connecté.';

  @override
  String traktConnectedAs(Object name) {
    return 'Connecté en tant que $name';
  }

  @override
  String get traktYourAccount => 'votre compte Trakt';

  @override
  String get syncingNow => 'Synchronisation…';

  @override
  String get notSyncedYet => 'Pas encore synchronisé';

  @override
  String syncedAgo(Object ago) {
    return 'Synchronisé $ago';
  }

  @override
  String get syncNow => 'Synchroniser';

  @override
  String changesWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n modifications à envoyer',
      one: '$n modification à envoyer',
    );
    return '$_temp0';
  }

  @override
  String get autoSync => 'Synchronisation auto';

  @override
  String get autoSyncOn =>
      'Les modifications partent en quelques secondes, et Trakt est consulté à l’ouverture puis toutes les 15 minutes';

  @override
  String get autoSyncOff =>
      'Rien ne se synchronise tant que vous ne touchez pas Synchroniser';

  @override
  String get whatToSync => 'Que synchroniser';

  @override
  String get syncHistory => 'Les épisodes et films que vous avez vus';

  @override
  String get ratings => 'Notes';

  @override
  String get syncRatings => 'Vos étoiles (1 à 10 sur Trakt)';

  @override
  String get watchlist => 'Liste à voir';

  @override
  String get syncWatchlist => 'Séries et films pour plus tard';

  @override
  String get stoppedShows => 'Séries abandonnées';

  @override
  String get syncStopped => 'Affichées « dropped » sur Trakt';

  @override
  String get syncFavourites => 'Vos favoris sur Trakt';

  @override
  String get disconnectTrakt => 'Déconnecter Trakt';

  @override
  String get disconnectTraktQ => 'Déconnecter Trakt ?';

  @override
  String get disconnectTraktBody =>
      'NextCue n’utilisera plus votre compte Trakt sur aucun appareil. Votre historique reste sur Trakt.';

  @override
  String get disconnect => 'Déconnecter';

  @override
  String get traktDisconnected => 'Trakt est déconnecté.';

  @override
  String get traktLimitTitle => 'Limite d’applications Trakt atteinte';

  @override
  String get traktLimitBody =>
      'Votre compte Trakt a déjà le nombre maximal d’applications d’un compte gratuit ; Trakt n’a donc pas laissé NextCue se connecter.';

  @override
  String get traktLimitYouCan => 'Pour connecter NextCue, vous pouvez :';

  @override
  String get traktLimitDisconnect =>
      'Déconnectez sur trakt.tv une application que vous n’utilisez plus, puis touchez à nouveau Se connecter à Trakt.';

  @override
  String get traktLimitVip =>
      'Ou prenez Trakt VIP, qui permet de connecter plus d’applications.';

  @override
  String get manageApps => 'Gérer les applications connectées';

  @override
  String get learnVip => 'En savoir plus sur Trakt VIP';

  @override
  String get traktSupport =>
      'Envie de NextCue sans cette limite ? Votre soutien nous aide à payer l’API de Trakt, qui la supprime pour tout le monde. Merci de votre soutien et de votre compréhension !';

  @override
  String get traktCodeExpired => 'Le code a expiré. Réessayez.';

  @override
  String get traktDenied => 'L’accès a été refusé sur Trakt.';

  @override
  String get traktConnectTitle => 'Connecter Trakt';

  @override
  String traktOpenAndEnter(Object url) {
    return 'Ouvrez $url et saisissez ce code :';
  }

  @override
  String get traktWindowCloses =>
      'Cette fenêtre se ferme dès que vous approuvez.';

  @override
  String get traktCopyAndOpen => 'Copier le code et ouvrir Trakt';

  @override
  String get traktFailed => 'Échec de la connexion à Trakt.';

  @override
  String get traktCancelled => 'La connexion à Trakt a été annulée.';

  @override
  String get traktMismatch =>
      'La connexion à Trakt ne correspond pas. Réessayez.';

  @override
  String get traktNotSetUp => 'Trakt n’est pas configuré.';

  @override
  String get traktConnectFirst => 'Connectez d’abord Trakt.';

  @override
  String get traktBusy => 'Trakt est surchargé. Réessayez dans un instant.';

  @override
  String get traktExpired => 'La connexion à Trakt a expiré. Reconnectez-vous.';

  @override
  String traktHttp(Object code) {
    return 'Trakt a renvoyé une erreur ($code).';
  }

  @override
  String get traktUnreachable =>
      'Trakt est injoignable pour l’instant. Réessayez dans un instant.';

  @override
  String get traktAccountLimit =>
      'Votre compte Trakt a atteint sa limite ici. Trakt VIP l’augmente.';

  @override
  String get traktAppsLimit =>
      'Votre compte Trakt a atteint sa limite d’applications connectées.';

  @override
  String get traktUnknownTitle => 'Trakt ne connaît pas encore ce titre.';

  @override
  String get syncTooMany =>
      'Trop de requêtes pour l’instant. La synchronisation reprendra bientôt.';

  @override
  String get syncProblem =>
      'La synchronisation a rencontré un problème. Elle reprendra automatiquement.';

  @override
  String get importTitle => 'Emportez votre historique';

  @override
  String get importIntro =>
      'Trois étapes, environ cinq minutes. Trakt fait l’import, NextCue le récupère chez Trakt.';

  @override
  String get importStep1 =>
      'Exportez les données de votre ancienne application';

  @override
  String get importStep1Body =>
      'La plupart des applications permettent de télécharger l’historique dans un fichier. Choisissez la vôtre ci-dessous pour savoir où.';

  @override
  String get importStep2 => 'Importez le fichier sur Trakt';

  @override
  String get importStep2Body =>
      'Connectez-vous à trakt.tv, ouvrez Settings, puis Data, et choisissez votre ancienne application sous Import. Trakt associe les séries et films pour vous.';

  @override
  String get importOpenTrakt => 'Ouvrir l’import Trakt';

  @override
  String get importStep3Sync => 'Synchronisez NextCue';

  @override
  String get importStep3Connect => 'Connectez Trakt dans NextCue';

  @override
  String get importStep3SyncBody =>
      'Revenez et touchez Synchroniser. NextCue fusionne l’historique, les notes et la liste de Trakt avec ce que vous suivez déjà ici. Rien n’est supprimé.';

  @override
  String get importStep3ConnectBody =>
      'Connectez Trakt dans les Réglages. La première fois, l’historique, les notes et la liste de Trakt fusionnent avec ce que vous suivez déjà ici. Rien n’est supprimé.';

  @override
  String get importNote =>
      'Les gros imports peuvent prendre du temps chez Trakt. S’il manque quelque chose, synchronisez à nouveau plus tard.';

  @override
  String get importSyncing => 'Synchronisation avec Trakt…';

  @override
  String get importGoConnect => 'Aller à la connexion Trakt';

  @override
  String get importExportData => 'Exporter mes données';

  @override
  String get importSaved => 'history.csv enregistré';

  @override
  String get importApps => 'Applis';

  @override
  String get importData => 'Données';

  @override
  String get importWord => 'Importer';

  @override
  String get connected => 'Connecté';

  @override
  String get importTvTime =>
      'Demandez à TV Time une copie de vos données (réglages ou page d’assistance, « download my data »). Vous recevrez un fichier par e-mail.';

  @override
  String get importLetterboxd =>
      'Settings, puis Import & Export, puis Export your data.';

  @override
  String get importImdb =>
      'Vos Ratings ou votre Watchlist, puis le menu, puis Export.';

  @override
  String get importNetflix =>
      'Account, Profile, Viewing activity, puis Download all (en bas de la page).';

  @override
  String get statEpisodeTime => 'Temps passé devant des épisodes';

  @override
  String get statEpisodes => 'Total d’épisodes vus';

  @override
  String statAcross(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Dans $n séries',
      one: 'Dans $n série',
    );
    return '$_temp0';
  }

  @override
  String get statMostWatched => 'Séries les plus vues';

  @override
  String get statShowsByStatus => 'Séries par statut';

  @override
  String get statAddedShows => 'Séries ajoutées';

  @override
  String get statInLibrary => 'Dans votre bibliothèque';

  @override
  String get statMovieTime => 'Temps passé devant des films';

  @override
  String statOfLibrary(Object n) {
    return 'Sur $n dans votre bibliothèque';
  }

  @override
  String get statMoviesByStatus => 'Films par statut';

  @override
  String get statNothing => 'Rien de suivi pour l’instant.';

  @override
  String get advertisement => 'Publicité';

  @override
  String get sponsored => 'Sponsorisé';
}
