// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get cancel => 'Cancelar';

  @override
  String get close => 'Cerrar';

  @override
  String get save => 'Guardar';

  @override
  String get remove => 'Quitar';

  @override
  String get undo => 'Deshacer';

  @override
  String get skip => 'Omitir';

  @override
  String get back => 'Atrás';

  @override
  String get add => 'Añadir';

  @override
  String get share => 'Compartir';

  @override
  String get reload => 'Recargar';

  @override
  String get loading => 'Cargando…';

  @override
  String get notSet => 'Sin definir';

  @override
  String get loadingFailed => 'No se pudo cargar.';

  @override
  String get errorTryAgain => 'Algo ha salido mal. Inténtalo de nuevo.';

  @override
  String errorWithCode(Object code) {
    return 'No ha funcionado ($code). Inténtalo de nuevo.';
  }

  @override
  String get unknown => 'Desconocido';

  @override
  String get show => 'Serie';

  @override
  String get shows => 'Series';

  @override
  String get movie => 'Película';

  @override
  String get movies => 'Películas';

  @override
  String get series => 'Serie';

  @override
  String get explore => 'Explorar';

  @override
  String get profile => 'Perfil';

  @override
  String get settings => 'Ajustes';

  @override
  String get email => 'Correo electrónico';

  @override
  String get password => 'Contraseña';

  @override
  String get username => 'Nombre de usuario';

  @override
  String get country => 'País';

  @override
  String get comments => 'Comentarios';

  @override
  String get privacy => 'Privacidad';

  @override
  String get today => 'Hoy';

  @override
  String get yesterday => 'Ayer';

  @override
  String get earlier => 'Antes';

  @override
  String get justNow => 'ahora mismo';

  @override
  String minutesAgo(Object n) {
    return 'hace $n min';
  }

  @override
  String hoursAgo(Object n) {
    return 'hace $n h';
  }

  @override
  String daysAgo(Object n) {
    return 'hace $n d';
  }

  @override
  String monthsAgo(Object n) {
    return 'hace $n meses';
  }

  @override
  String get nowShort => 'ahora';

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
      other: '$n películas',
      one: '$n película',
    );
    return '$_temp0';
  }

  @override
  String episodeN(Object n) {
    return 'Episodio $n';
  }

  @override
  String seasonN(Object n) {
    return 'Temporada $n';
  }

  @override
  String seasonsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n temporadas',
      one: '$n temporada',
    );
    return '$_temp0';
  }

  @override
  String get watching => 'Viendo';

  @override
  String get planToWatch => 'Quiero ver';

  @override
  String get completed => 'Vista';

  @override
  String get stopped => 'Abandonada';

  @override
  String get notStarted => 'Sin empezar';

  @override
  String get watchLater => 'Ver más tarde';

  @override
  String get notAdded => 'Sin añadir';

  @override
  String get newEpisode => 'Nuevo episodio';

  @override
  String get statusEnded => 'Finalizada';

  @override
  String get statusContinuing => 'En emisión';

  @override
  String get statusUpcoming => 'Próximamente';

  @override
  String get statusReleased => 'Estrenada';

  @override
  String get statusAnnounced => 'Anunciada';

  @override
  String get statusInProduction => 'En producción';

  @override
  String get statusCancelled => 'Cancelada';

  @override
  String get genreAction => 'Acción';

  @override
  String get genreAdventure => 'Aventura';

  @override
  String get genreAnimation => 'Animación';

  @override
  String get genreAnime => 'Anime';

  @override
  String get genreChildren => 'Infantil';

  @override
  String get genreComedy => 'Comedia';

  @override
  String get genreCrime => 'Crimen';

  @override
  String get genreDocumentary => 'Documental';

  @override
  String get genreDrama => 'Drama';

  @override
  String get genreFamily => 'Familiar';

  @override
  String get genreFantasy => 'Fantasía';

  @override
  String get genreFood => 'Cocina';

  @override
  String get genreGameShow => 'Concurso';

  @override
  String get genreHistory => 'Historia';

  @override
  String get genreHorror => 'Terror';

  @override
  String get genreMartialArts => 'Artes marciales';

  @override
  String get genreMiniSeries => 'Miniserie';

  @override
  String get genreMusic => 'Música';

  @override
  String get genreMusical => 'Musical';

  @override
  String get genreMystery => 'Misterio';

  @override
  String get genreNews => 'Noticias';

  @override
  String get genrePsychological => 'Psicológico';

  @override
  String get genreReality => 'Telerrealidad';

  @override
  String get genreRomance => 'Romance';

  @override
  String get genreSciFi => 'Ciencia ficción';

  @override
  String get genreSliceOfLife => 'Vida cotidiana';

  @override
  String get genreSoap => 'Telenovela';

  @override
  String get genreSport => 'Deporte';

  @override
  String get genreSupernatural => 'Sobrenatural';

  @override
  String get genreSuspense => 'Suspense';

  @override
  String get genreTalkShow => 'Entrevistas';

  @override
  String get genreThriller => 'Thriller';

  @override
  String get genreTravel => 'Viajes';

  @override
  String get genreWar => 'Bélico';

  @override
  String get genreWestern => 'Western';

  @override
  String get introTitle1a => 'Lleva la cuenta.';

  @override
  String get introTitle1b => 'Sabe qué sigue.';

  @override
  String get introBody1 =>
      'NextCue es la casa de tus series y películas. Siempre sabrás exactamente qué episodio sigue.';

  @override
  String get introTitle2a => 'Desliza. Visto.';

  @override
  String get introTitle2b => 'Listo.';

  @override
  String get introBody2 =>
      'Un gesto marca un episodio como visto y el gesto contrario lo deshace. Ponerse al día nunca fue tan rápido.';

  @override
  String get introTitle3a => '¿No te decides?';

  @override
  String get introTitle3b => 'Gira la ruleta.';

  @override
  String get introBody3 =>
      'Deja que la ruleta o una moneda elija de tu lista qué ver esta noche. Así pasas la noche viendo, no buscando.';

  @override
  String get introTitle4a => 'Tu estante.';

  @override
  String get introTitle4b => 'Tus estadísticas.';

  @override
  String get introBody4 =>
      'Los títulos terminados se alinean en un estante de coleccionista, y cada episodio que ves da forma a tus estadísticas y gráficos.';

  @override
  String get introContinue => 'Continuar';

  @override
  String get introJoin => 'Unirme';

  @override
  String introLegal(Object terms, Object privacy) {
    return 'Al continuar, aceptas estos documentos: $terms y $privacy.';
  }

  @override
  String get introTerms => 'Términos';

  @override
  String get introPrivacy => 'Política de privacidad';

  @override
  String get tagline => 'Sigue todas tus series. No te pierdas nada.';

  @override
  String get displayName => 'Nombre visible';

  @override
  String get logIn => 'Iniciar sesión';

  @override
  String get register => 'Registrarse';

  @override
  String get createAccount => 'Crear cuenta';

  @override
  String get continueWithApple => 'Continuar con Apple';

  @override
  String get continueWithGoogle => 'Continuar con Google';

  @override
  String get forgotPassword => '¿Has olvidado la contraseña?';

  @override
  String get enterEmailFirst => 'Escribe tu correo arriba y toca otra vez.';

  @override
  String resetLinkSent(Object email) {
    return 'Si existe una cuenta para $email, el enlace para restablecer la contraseña va en camino.';
  }

  @override
  String get haveAccount => '¿Ya tienes cuenta?';

  @override
  String get noAccount => '¿No tienes cuenta?';

  @override
  String get tryDemo => 'Probar la demo';

  @override
  String get tryDemoHint => 'Cuenta lista con series para explorar';

  @override
  String get hidePassword => 'Ocultar contraseña';

  @override
  String get showPassword => 'Mostrar contraseña';

  @override
  String get ruleLength => 'Al menos 8 caracteres';

  @override
  String get ruleUpper => 'Una letra mayúscula';

  @override
  String get ruleLower => 'Una letra minúscula';

  @override
  String get ruleNumber => 'Un número';

  @override
  String get ruleNoName => 'Ninguna parte de tu nombre ni de tu correo';

  @override
  String passwordNeeds(Object rules) {
    return 'La contraseña necesita: $rules.';
  }

  @override
  String get authNeedsOnline => 'Para esto necesitas una cuenta en línea.';

  @override
  String get authCancelled => 'Inicio de sesión cancelado.';

  @override
  String get authInvalidEmail => 'Escribe un correo electrónico válido.';

  @override
  String get authShortPassword =>
      'La contraseña debe tener al menos 6 caracteres.';

  @override
  String get authEmailTaken => 'Ya existe una cuenta con este correo.';

  @override
  String get authNoAccount =>
      'No hay ninguna cuenta con este correo; regístrate primero.';

  @override
  String get authWrongPassword => 'Contraseña incorrecta.';

  @override
  String get authNotSignedIn => 'No has iniciado sesión.';

  @override
  String get authGoogleFailed =>
      'No se pudo iniciar sesión con Google. Inténtalo de nuevo.';

  @override
  String get authNotAllowedHere =>
      'No se puede iniciar sesión desde esta dirección.';

  @override
  String get authWeakPassword => 'Esa contraseña es demasiado débil.';

  @override
  String get authLinkUsed =>
      'Ese enlace ha caducado o ya se ha usado. Pide un correo nuevo.';

  @override
  String get authLoginAgain =>
      'Por seguridad, cierra la sesión, vuelve a entrar e inténtalo de nuevo.';

  @override
  String get authEmailSentRecently =>
      'Te enviamos un correo hace poco. Mira tu bandeja de entrada o espera un minuto.';

  @override
  String get authWrongLogin => 'Correo o contraseña incorrectos.';

  @override
  String get authDisabled => 'Esta cuenta está desactivada.';

  @override
  String get authTooManyTries =>
      'Demasiados intentos. Espera un momento e inténtalo de nuevo.';

  @override
  String get authNoConnection =>
      'Sin conexión. Comprueba tu red e inténtalo de nuevo.';

  @override
  String get authMethodOff =>
      'Esta forma de iniciar sesión aún no está activada en la app.';

  @override
  String get authUsePassword =>
      'Este correo ya tiene una cuenta. Inicia sesión con tu contraseña.';

  @override
  String get authAllowPopups =>
      'Permite las ventanas emergentes en este sitio e inténtalo de nuevo.';

  @override
  String get authEmailConfirmed =>
      'Correo confirmado. Inicia sesión para continuar.';

  @override
  String get authNameLength => 'El nombre debe tener entre 1 y 40 caracteres.';

  @override
  String get authSessionExpired =>
      'Tu sesión ha caducado. Inicia sesión de nuevo.';

  @override
  String get emailNotSent => 'No se pudo enviar el correo. Inténtalo de nuevo.';

  @override
  String get codeNotSent => 'No se pudo enviar el código.';

  @override
  String get codeNotChecked =>
      'No se pudo comprobar el código. Inténtalo de nuevo.';

  @override
  String codeWait(Object seconds) {
    return 'Espera $seconds segundos antes de pedir otro código.';
  }

  @override
  String get codeTooManyToday =>
      'Has pedido demasiados códigos hoy. Inténtalo mañana.';

  @override
  String get codeAskFirst => 'Pide primero un código nuevo.';

  @override
  String get codeExpiredAsk => 'Ese código ha caducado. Pide uno nuevo.';

  @override
  String get codeTooManyTries =>
      'Demasiados intentos fallidos. Pide un código nuevo.';

  @override
  String codeWrong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'El código no es correcto. Quedan $n intentos.',
      one: 'El código no es correcto. Queda $n intento.',
    );
    return '$_temp0';
  }

  @override
  String get verifyTitle => 'Confirma tu correo';

  @override
  String get verifySixDigits => 'Escribe los 6 dígitos del código.';

  @override
  String get verifyYourAddress => 'tu dirección';

  @override
  String verifyCodeResent(Object email) {
    return 'Hemos enviado un código nuevo a $email.';
  }

  @override
  String verifyLinkResent(Object email, Object button) {
    return 'Hemos enviado un enlace de confirmación a $email. Ábrelo y luego toca «$button».';
  }

  @override
  String verifyLinkIntro(Object email) {
    return 'Hemos enviado un enlace de confirmación a $email. Ábrelo en este dispositivo y vuelve aquí. Si no lo ves, mira en la carpeta de spam.';
  }

  @override
  String verifyCodeIntro(Object email) {
    return 'Hemos enviado un código de 6 dígitos a $email. Escríbelo abajo. Si no lo ves, mira en la carpeta de spam.';
  }

  @override
  String get verifyOpenedLink => 'Ya he abierto el enlace';

  @override
  String get verifyNotYet =>
      'Aún sin confirmar. Abre primero el enlace del correo.';

  @override
  String get confirm => 'Confirmar';

  @override
  String verifySendAgainIn(Object seconds) {
    return 'Reenviar en $seconds s';
  }

  @override
  String get verifySendAgain => 'Reenviar el correo';

  @override
  String get verifyOtherAccount => 'Usar otra cuenta';

  @override
  String get watchList => 'Mi lista';

  @override
  String get upcoming => 'Próximamente';

  @override
  String get watchlistEmpty => '¡Tu lista está vacía!';

  @override
  String get watchlistEmptyHint => 'Añade las series que quieres ver.';

  @override
  String get browseAllShows => 'Ver todas las series';

  @override
  String get browseAllMovies => 'Ver todas las películas';

  @override
  String get continueWatching => 'Seguir viendo';

  @override
  String get staleShows => 'Hace tiempo que no las ves';

  @override
  String get allFiltered => 'El filtro lo oculta todo';

  @override
  String get allFilteredHint =>
      'Cambia el filtro de cadenas en Ajustes > Próximamente.';

  @override
  String get filterNetworks => 'Filtrar cadenas';

  @override
  String get nothingUpcoming => '¡Nada a la vista todavía!';

  @override
  String get nothingUpcomingHint =>
      'Aquí aparecerán los episodios de las series que sigues.';

  @override
  String get thisWeek => 'Esta semana';

  @override
  String get later => 'Más adelante';

  @override
  String get scrollUpForHistory =>
      'Desliza hacia arriba para ver lo último visto';

  @override
  String get nothingAiring => 'Este día no se emite nada.';

  @override
  String caughtUpCount(Object n) {
    return 'Al día ($n)';
  }

  @override
  String get allCaughtUp => 'Al día';

  @override
  String unwatchedSnack(Object title, Object episode) {
    return '$title $episode: marcado como no visto';
  }

  @override
  String watchedSnack(Object title, Object episode) {
    return '$title $episode: marcado como visto';
  }

  @override
  String get latest => 'Lo último';

  @override
  String get days => 'Días';

  @override
  String get unwatch => 'No visto';

  @override
  String get upcomingMoviesEmpty => '¡Aún no hay películas próximas!';

  @override
  String get upcomingMoviesHint => 'Añade las películas que quieres ver.';

  @override
  String get watchNext => 'A continuación';

  @override
  String get watchHistory => 'Historial';

  @override
  String get historyEmpty =>
      'Todavía no has visto nada.\nLos episodios que marques aparecerán aquí para que puedas corregir errores.';

  @override
  String historyLast(Object n) {
    return 'Tus últimos $n episodios';
  }

  @override
  String get historyAll => 'Eso es todo lo que has visto';

  @override
  String historySeeAll(Object n) {
    return 'Ver todo el historial ($n)';
  }

  @override
  String watchedAgo(Object ago) {
    return 'Visto $ago';
  }

  @override
  String get markNotWatched => 'Marcar como no visto';

  @override
  String get markedNotWatched => 'Marcado como no visto';

  @override
  String markEpisodeWatched(Object episode) {
    return 'Marcar $episode como visto';
  }

  @override
  String get unwatchLast => 'Desmarcar el último episodio';

  @override
  String markAllWatched(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Marcar los $n episodios como vistos',
      one: 'Marcar $n episodio como visto',
    );
    return '$_temp0';
  }

  @override
  String get clearHistoryOfTitle => 'Borrar el historial de este título';

  @override
  String get addFavourite => 'Añadir a favoritos';

  @override
  String get removeFavourite => 'Quitar de favoritos';

  @override
  String shelfFull(Object n) {
    return 'El estante de favoritos está lleno ($n). Quita uno primero.';
  }

  @override
  String get openDetails => 'Abrir detalles';

  @override
  String get removeFromLists => 'Quitar de mis listas';

  @override
  String episodesOf(Object watched, Object total) {
    return '$watched de $total episodios';
  }

  @override
  String episodesWatchedOf(Object watched, Object total) {
    return '$watched de $total episodios vistos';
  }

  @override
  String get status => 'Estado';

  @override
  String removedFromLists(Object title) {
    return '$title: quitado de tus listas';
  }

  @override
  String addedToPlan(Object title) {
    return '$title: añadido a Quiero ver';
  }

  @override
  String get removeShowQ => '¿Quitar esta serie?';

  @override
  String get removeMovieQ => '¿Quitar esta película?';

  @override
  String removeManyQ(Object titles) {
    return '¿Quitar $titles?';
  }

  @override
  String removeSure(Object titles) {
    return '¿Seguro que quieres quitar $titles de tu biblioteca?';
  }

  @override
  String removeKeepQ(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Has visto $n episodios.',
      one: 'Has visto $n episodio.',
    );
    return '$_temp0 ¿Quieres conservarlos en tu historial y tus estadísticas, o borrarlos también?';
  }

  @override
  String get keepHistory => 'Conservar historial';

  @override
  String get deleteEpisodes => 'Borrar episodios';

  @override
  String removedTitles(Object titles) {
    return 'Quitado: $titles';
  }

  @override
  String removedTitlesHistory(Object titles) {
    return 'Quitado junto con los episodios vistos: $titles';
  }

  @override
  String get upNext => 'A continuación';

  @override
  String episodeMarkedWatched(Object episode) {
    return '$episode: marcado como visto';
  }

  @override
  String get markWatched => 'Marcar como visto';

  @override
  String get markedWatched => 'Marcado como visto';

  @override
  String get watchedRewind => 'Visto. No olvides rebobinar.';

  @override
  String get tape => 'Cinta';

  @override
  String get tapeHint => 'Toca dos veces para verla de cerca';

  @override
  String get tapeTurnHint => 'Cinta. Arrastra hacia un lado para girarla.';

  @override
  String get tapeTurned => 'Girada';

  @override
  String get tapeFront => 'Portada';

  @override
  String get tapeSpine => 'Lomo';

  @override
  String get tapeOpenSide => 'Lado abierto, etiqueta de la cinta';

  @override
  String get tapeBack => 'Contraportada';

  @override
  String tapeDegrees(Object n) {
    return '$n grados';
  }

  @override
  String tapeNext(Object episode) {
    return 'siguiente: $episode';
  }

  @override
  String get favourites => 'Favoritos';

  @override
  String get favouritesEmpty =>
      'Toca el corazón de una serie o película para poner su cinta en el estante.';

  @override
  String get about => 'Información';

  @override
  String get episodes => 'Episodios';

  @override
  String get more => 'Más';

  @override
  String get startWatching => 'Empezar a ver';

  @override
  String get customize => 'Personalizar';

  @override
  String get takeOffShelf => 'Quitar del estante';

  @override
  String get addToShelf => 'Poner en el estante de favoritos';

  @override
  String get stopWatching => 'Dejar de ver';

  @override
  String get removeShow => 'Quitar serie';

  @override
  String get removeMovie => 'Quitar película';

  @override
  String shareTitle(Object title) {
    return '$title: la sigo en NextCue';
  }

  @override
  String get copied => 'Copiado al portapapeles';

  @override
  String get changePoster => 'Cambiar póster';

  @override
  String get changeBanner => 'Cambiar banner';

  @override
  String get cast => 'Reparto';

  @override
  String get peopleAlsoWatched => 'También vieron';

  @override
  String get whereToWatch => 'Dónde ver';

  @override
  String get lookingUp => 'Buscando…';

  @override
  String get offersFailed =>
      'Ahora mismo no se puede comprobar. Inténtalo más tarde.';

  @override
  String notOnJustWatch(Object country) {
    return 'No aparece en JustWatch para $country';
  }

  @override
  String get dataFromJustWatch => 'Datos de JustWatch';

  @override
  String get offerStream => 'Streaming';

  @override
  String get offerFree => 'Gratis';

  @override
  String get offerRent => 'Alquilar';

  @override
  String get offerBuy => 'Comprar';

  @override
  String get offerYours => 'Tuyo';

  @override
  String get offerYourService => 'tu servicio';

  @override
  String get askInterestShow => '¿Qué es lo que más te interesa de esta serie?';

  @override
  String get askInterestMovie =>
      '¿Qué es lo que más te interesa de esta película?';

  @override
  String get pickAny => 'Elige las que quieras';

  @override
  String get interestCast => 'El reparto';

  @override
  String get interestPremise => 'La premisa';

  @override
  String get interestCreators => 'Los creadores';

  @override
  String get interestNetwork => 'La cadena/plataforma';

  @override
  String get interestStudio => 'El estudio';

  @override
  String get interestFranchise => 'La saga o el universo';

  @override
  String get interestReviews => 'Las críticas';

  @override
  String get interestFriend => 'Me la recomendaron';

  @override
  String get askRecommend => '¿La recomendarías?';

  @override
  String get yes => 'Sí';

  @override
  String get maybe => 'Quizás';

  @override
  String get no => 'No';

  @override
  String get showInfo => 'Sobre la serie';

  @override
  String get movieInfo => 'Sobre la película';

  @override
  String addedByShow(Object n) {
    return '$n personas han añadido esta serie';
  }

  @override
  String addedByMovie(Object n) {
    return '$n personas han añadido esta película';
  }

  @override
  String traktRating(Object rating, Object votes) {
    return 'Nota en Trakt: $rating de 10, con $votes votos';
  }

  @override
  String get continueTracking => 'Seguir con la serie';

  @override
  String get allEpisodes => 'Todos los episodios';

  @override
  String markedUnwatchedX(Object what) {
    return '$what: marcado como no visto';
  }

  @override
  String markedWatchedX(Object what) {
    return '$what: marcado como visto';
  }

  @override
  String get whereWatched => '¿Dónde la viste?';

  @override
  String get whereTheater => 'Cine';

  @override
  String get whereOther => 'Otro';

  @override
  String get whereUnofficial => 'No oficial';

  @override
  String get rateShow => 'Puntúa esta serie';

  @override
  String get rateMovie => 'Puntúa esta película';

  @override
  String get showRating => 'Nota de la serie';

  @override
  String get movieRating => 'Nota de la película';

  @override
  String get noArtwork => 'No hay otras imágenes disponibles.';

  @override
  String get posterUpdated => 'Póster cambiado';

  @override
  String get bannerUpdated => 'Banner cambiado';

  @override
  String get selected => 'Elegida';

  @override
  String get spoilersAhead => 'Cuidado, spoilers';

  @override
  String get spoilersBody =>
      'Aún no has marcado este episodio como visto, y en la conversación se habla de todo lo que pasa en él.\n\nMárcalo primero como visto, o mira bajo tu propio riesgo.';

  @override
  String get notYet => 'Aún no';

  @override
  String get peekAnyway => 'Mirar igualmente';

  @override
  String get markAsWatched => 'Marcar como visto';

  @override
  String get watched => 'Visto';

  @override
  String get notWatched => 'No visto';

  @override
  String get markToRate =>
      'Marca el episodio como visto para puntuarlo, reaccionar y elegir a tu favorito.';

  @override
  String get watchedOn => 'Visto en';

  @override
  String get devicePhone => 'Móvil';

  @override
  String get deviceTablet => 'Tableta';

  @override
  String get deviceLaptop => 'Portátil';

  @override
  String get rateBad => 'Malo';

  @override
  String get rateOk => 'OK';

  @override
  String get rateGood => 'Bueno';

  @override
  String get rateGreat => 'Genial';

  @override
  String get rateWow => 'Guau';

  @override
  String get rateEpisode => 'Puntúa este episodio';

  @override
  String get episodeRating => 'Nota del episodio';

  @override
  String get rating => 'Nota';

  @override
  String get notRated => 'sin puntuar';

  @override
  String starsOf(Object n) {
    return '$n de 5 estrellas';
  }

  @override
  String get howFeel => '¿Cómo te sentiste?';

  @override
  String get feelShocked => 'Impacto';

  @override
  String get feelFrustrated => 'Frustración';

  @override
  String get feelSad => 'Tristeza';

  @override
  String get feelReflective => 'Reflexión';

  @override
  String get feelTouched => 'Emoción';

  @override
  String get feelAmused => 'Diversión';

  @override
  String get feelScared => 'Miedo';

  @override
  String get feelBored => 'Aburrimiento';

  @override
  String get feelUnderstood => 'Comprensión';

  @override
  String get feelThrilled => 'Euforia';

  @override
  String get feelConfused => 'Confusión';

  @override
  String get feelTense => 'Tensión';

  @override
  String get favoriteQ => '¿Quién fue tu favorito?';

  @override
  String get episodeInfo => 'Sobre el episodio';

  @override
  String get noSynopsis => 'Aún no hay descripción.';

  @override
  String get pullForDiscussion =>
      'Desliza hacia arriba para ver la conversación';

  @override
  String get discussionLocked => 'Conversación bloqueada';

  @override
  String get discussionLockedHint =>
      'Termina antes el episodio: aquí hay spoilers.';

  @override
  String get unlockDiscussion => 'Desbloquear conversación';

  @override
  String get discussion => 'Conversación';

  @override
  String get write => 'Escribir';

  @override
  String get commentsFailed =>
      'No se pudieron cargar los comentarios. Inténtalo más tarde.';

  @override
  String get noEpisodeComments => 'Este episodio aún no tiene comentarios.';

  @override
  String get commentMinWords => 'Escribe al menos 5 palabras.';

  @override
  String get commentDemo =>
      'Para comentar necesitas tu propia cuenta. La cuenta de demostración es solo para echar un vistazo.';

  @override
  String get commentConnectTitle => 'Conecta Trakt para participar';

  @override
  String get commentConnectBody =>
      'Los comentarios, respuestas y «me gusta» se publican con tu cuenta de Trakt. Conéctala una vez en Ajustes.';

  @override
  String get notNow => 'Ahora no';

  @override
  String get openSettings => 'Abrir Ajustes';

  @override
  String get postFailed => 'No se pudo publicar. Inténtalo de nuevo.';

  @override
  String get addComment => 'Añadir un comentario';

  @override
  String replyTo(Object user) {
    return 'Responder a $user';
  }

  @override
  String get commentRules =>
      'Se publica en Trakt, en inglés. Al menos 5 palabras.';

  @override
  String get commentHint => '¿Qué te pareció?';

  @override
  String commentReview(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n palabras',
      one: '$n palabra',
    );
    return '$_temp0: Trakt lo publicará como reseña.';
  }

  @override
  String get containsSpoilers => 'Contiene spoilers';

  @override
  String get containsSpoilersHint =>
      'Los demás lo verán oculto hasta que lo toquen.';

  @override
  String get posting => 'Publicando…';

  @override
  String get post => 'Publicar';

  @override
  String get fromTrakt => 'de Trakt';

  @override
  String get writeComment => 'Escribir un comentario';

  @override
  String get sortBy => 'Ordenar por';

  @override
  String get popular => 'Populares';

  @override
  String get newest => 'Recientes';

  @override
  String get noComments => 'Aún no hay comentarios.';

  @override
  String get spoilerTap => 'Spoiler · toca para verlo';

  @override
  String get review => 'Reseña';

  @override
  String ratedOf(Object n) {
    return 'nota $n/10';
  }

  @override
  String get like => 'Me gusta';

  @override
  String get unlike => 'Ya no me gusta';

  @override
  String get reply => 'Responder';

  @override
  String get repliesFailed => 'No se pudieron cargar las respuestas.';

  @override
  String repliesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n respuestas',
      one: '$n respuesta',
    );
    return '$_temp0';
  }

  @override
  String get traktUser => 'Usuario de Trakt';

  @override
  String get feed => 'Novedades';

  @override
  String get discover => 'Descubrir';

  @override
  String get activity => 'Actividad';

  @override
  String get search => 'Buscar';

  @override
  String get searchShowsMovies => 'Buscar series y películas';

  @override
  String get showsAndMovies => 'Series y películas';

  @override
  String get users => 'Usuarios';

  @override
  String get groups => 'Grupos';

  @override
  String get keepTyping => 'Sigue escribiendo…';

  @override
  String get sorry => '¡Lo sentimos!';

  @override
  String noMatchesFor(Object query) {
    return 'No hemos encontrado nada para «$query»';
  }

  @override
  String get noMatches => 'Sin resultados';

  @override
  String get trendingFallback => 'Un título de moda en NextCue esta semana.';

  @override
  String get tasteProfile => 'Tus gustos';

  @override
  String get tastePersonalise => 'Personaliza tus sugerencias';

  @override
  String get tasteIn30s => 'Cuéntanos qué te gusta en 30 segundos';

  @override
  String favouritesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n favoritos',
      one: '$n favorito',
    );
    return '$_temp0';
  }

  @override
  String get topShowsForYou => 'Las mejores series para ti';

  @override
  String get moviesForYou => 'Películas para ti';

  @override
  String get mostAnticipated => 'Las series más esperadas';

  @override
  String get trendingMovies => 'Películas de moda';

  @override
  String get decideForMe => '¿No te decides? Elegimos por ti';

  @override
  String decideCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Sortea una de tus $n series',
      one: 'Sortea tu $n serie',
    );
    return '$_temp0';
  }

  @override
  String get decideNeedsTwo => 'Añade al menos 2 series a tu lista';

  @override
  String watchedByCount(Object n) {
    return 'La han visto $n personas';
  }

  @override
  String get browse => 'Ver todo';

  @override
  String get tvShows => 'Series';

  @override
  String get browseFailed => 'No se pudieron cargar los títulos.';

  @override
  String get browseEmpty => 'Ahora mismo no hay nada que ver aquí.';

  @override
  String get decide => 'Elegir';

  @override
  String get decideEmpty => 'Añade al menos 2 series\na tu lista para sortear.';

  @override
  String get flipAgain => 'Lanzar otra vez';

  @override
  String get spinAgain => 'Girar otra vez';

  @override
  String get rollAgain => 'Sortear otra vez';

  @override
  String get pickIs => 'Y la elegida es…';

  @override
  String get spinning => 'Girando…';

  @override
  String get flickWheel => 'Empuja la ruleta o toca Girar';

  @override
  String get spin => 'Girar';

  @override
  String showsInDrum(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n series en el bombo',
      one: '$n serie en el bombo',
    );
    return '$_temp0';
  }

  @override
  String get rolling => 'Sorteando…';

  @override
  String get roll => 'Sortear';

  @override
  String get flipping => 'Lanzando…';

  @override
  String get flip => 'Lanzar moneda';

  @override
  String get tonightWatching => 'Esta noche ves';

  @override
  String get collection => 'Colección';

  @override
  String get noTapes => 'Aún no hay cintas';

  @override
  String get noTapesHint =>
      'Sigue series y películas para llenar tus estantes.';

  @override
  String tapesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n cintas',
      one: '$n cinta',
    );
    return '$_temp0';
  }

  @override
  String shelfRange(Object from, Object to, Object total) {
    return '$from–$to de $total';
  }

  @override
  String selectedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n seleccionados',
      one: '$n seleccionado',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Borrar selección';

  @override
  String get listView => 'Vista de lista';

  @override
  String get tileView => 'Vista de cuadrícula';

  @override
  String get noShowsYet => 'Aún no hay series';

  @override
  String get noMoviesYet => 'Aún no hay películas';

  @override
  String get addShowsHint => 'Añade series desde Explorar y aparecerán aquí.';

  @override
  String get addMoviesHint =>
      'Añade películas desde Explorar y aparecerán aquí.';

  @override
  String removeTitles(Object titles) {
    return 'Quitar $titles';
  }

  @override
  String get selectForRemoval => 'Seleccionar para quitar';

  @override
  String watchedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n vistos',
      one: '$n visto',
    );
    return '$_temp0';
  }

  @override
  String get next => 'Siguiente';

  @override
  String get showMyPicks => 'Ver mis sugerencias';

  @override
  String get quizGenresTitle => '¿Qué te gusta ver?';

  @override
  String get quizGenresHint =>
      'Elige todos los que quieras. Con eso NextCue afina sus recomendaciones.';

  @override
  String get quizPlenty => 'Con eso basta. Ya conocemos tus gustos.';

  @override
  String get quizTap => 'Toca un título y te sugeriremos otros parecidos.';

  @override
  String quizProgress(Object percent) {
    return 'Perfil de gustos: $percent %. Sigue o termina cuando quieras.';
  }

  @override
  String get quizTitlesTitle => 'Elige algunos que te encanten';

  @override
  String get quizTitlesHint => 'Toca las series y películas que te gustaron.';

  @override
  String get quizThreeBest => 'Mejor tres o más.';

  @override
  String quizPicked(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n elegidos.',
      one: '$n elegido.',
    );
    return '$_temp0';
  }

  @override
  String likeTitle(Object title) {
    return 'Parecido a $title';
  }

  @override
  String get tasteIntro =>
      'NextCue aprende de lo que te encanta, puntúas y ves. Ajústalo aquí; las sugerencias de Explorar cambian al momento.';

  @override
  String get tasteWeThink => 'Lo que creemos que te gusta';

  @override
  String get tasteGenres => 'Tus géneros';

  @override
  String get tasteLoved => 'Títulos que te encantan';

  @override
  String get tasteLovedEmpty =>
      'Añade títulos que te encanten y encontraremos más como ellos.';

  @override
  String get tasteNotForYou => 'No es para ti';

  @override
  String get tasteNotForYouEmpty =>
      'Los títulos de aquí, y los parecidos, se muestran menos.';

  @override
  String get tasteAlso => 'También aprendemos de';

  @override
  String tasteSourceRated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n títulos que puntuaste con 8 o más',
      one: '$n título que puntuaste con 8 o más',
    );
    return '$_temp0';
  }

  @override
  String get tasteSourceWatched => 'Las series que más ves';

  @override
  String get tasteSourceTrakt =>
      'Las sugerencias personales de Trakt, si está conectado';

  @override
  String get tasteStart =>
      'Elige abajo algunos géneros o títulos para empezar.';

  @override
  String tasteLess(Object genres) {
    return 'Te gusta menos: $genres';
  }

  @override
  String removeTitle(Object title) {
    return 'Quitar $title';
  }

  @override
  String get tasteAddLoved => 'Una serie o película que te encanta';

  @override
  String get tasteAddNot => 'Una serie o película que no es para ti';

  @override
  String get guest => 'Invitado';

  @override
  String get tvTime => 'Tiempo de series';

  @override
  String get episodesWatched => 'Episodios vistos';

  @override
  String get movieTime => 'Tiempo de cine';

  @override
  String get moviesWatched => 'Películas vistas';

  @override
  String get favouritesShelf => 'Estante de favoritos';

  @override
  String get stats => 'Estadísticas';

  @override
  String get trackShowsHint => 'Sigue series y las verás aquí';

  @override
  String get trackMoviesHint => 'Sigue películas y las verás aquí';

  @override
  String get edit => 'Editar';

  @override
  String get inviteText => '¡Sigue series conmigo en NextCue!';

  @override
  String get inviteCopied => 'Invitación copiada';

  @override
  String get helpCenter => 'Ayuda';

  @override
  String get helpText =>
      '• Toca la marca junto a un episodio para darlo por visto.\n• Mantén pulsada una serie o película para ver acciones rápidas.\n• Arrastra tu lista hacia abajo para ver tu historial y deshacer errores.\n• Usa el botón + en Explorar para añadir un título a Quiero ver.';

  @override
  String get helpCredit => 'Datos proporcionados por TheTVDB.';

  @override
  String get gotIt => 'Entendido';

  @override
  String get following => 'Siguiendo';

  @override
  String get followers => 'Seguidores';

  @override
  String get months => 'Meses';

  @override
  String get daysAmount => 'Días';

  @override
  String get hours => 'Horas';

  @override
  String get searchFollowing => 'Buscar entre los que sigues';

  @override
  String get peopleYouFollow => 'Personas a las que sigues';

  @override
  String get followsYou => 'Te sigue';

  @override
  String get follow => 'Seguir';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get editProfile => 'Editar perfil';

  @override
  String get female => 'Mujer';

  @override
  String get male => 'Hombre';

  @override
  String get nonBinary => 'No binario';

  @override
  String get otherGender => 'Otro';

  @override
  String get preferNotToSay => 'Prefiero no decirlo';

  @override
  String get birthYear => 'Año de nacimiento';

  @override
  String get gender => 'Género';

  @override
  String get personalInfo => 'Información personal';

  @override
  String get onlyYouSee => 'Solo la ves tú.';

  @override
  String get saving => 'Guardando…';

  @override
  String get removing => 'Quitando…';

  @override
  String get coverUpdated => 'Portada cambiada';

  @override
  String get demoReadOnly => 'El perfil de demostración no se puede editar.';

  @override
  String get demoReadOnlyHint =>
      'Crea una cuenta gratis para poner tu propia foto y portada.';

  @override
  String get coverPhoto => 'Foto de portada';

  @override
  String get coverSet => 'Imagen de uno de tus títulos';

  @override
  String get coverHint => 'Elige una imagen de tus series y películas';

  @override
  String get searchCountries => 'Buscar países';

  @override
  String get chooseTitle => 'Elige un título';

  @override
  String get coverNeedsTitles =>
      'Añade primero series o películas: las portadas salen de sus imágenes.';

  @override
  String get noTvdbArtwork => 'TVDB aún no tiene imágenes de este título.';

  @override
  String artworkN(Object n) {
    return 'Imagen $n';
  }

  @override
  String get profilePhoto => 'Foto de perfil';

  @override
  String get yourPhoto => 'Tu foto';

  @override
  String get changePicture => 'Cambiar la foto de perfil';

  @override
  String get photoHintWeb =>
      'Elige un archivo, arrástralo aquí o pégalo (Ctrl+V)';

  @override
  String get photoHintPhone => 'Elige entre tus fotos';

  @override
  String get pictureUpdated => 'Foto de perfil cambiada';

  @override
  String get photosFailed => 'No se pudieron abrir tus fotos.';

  @override
  String get checkingPicture => 'Comprobando tu imagen…';

  @override
  String get pictureRules =>
      'Vale cualquier imagen que quieras: tú, tu mascota, un personaje, un póster. No se permite: desnudos, contenido sexual o violento explícito, autolesiones, odio ni símbolos extremistas.';

  @override
  String get pictureChecked =>
      'Cloudflare revisa cada imagen automáticamente antes de que aparezca. Cloudflare no la guarda.';

  @override
  String get pictureRefused => 'Imagen no aceptada';

  @override
  String get pictureRefusedNotice =>
      'La revisión automática no es perfecta. Si crees que se ha equivocado, puede mirarla una persona.';

  @override
  String get askForReview => 'Pedir una revisión manual';

  @override
  String get sendingForReview => 'Enviando a revisión…';

  @override
  String get sentForReview => 'Enviada a revisión';

  @override
  String get sentForReviewBody =>
      'Enviada a revisión. Si se aprueba, será tu foto de perfil; verás el resultado en Foto de perfil.';

  @override
  String get reviewPending =>
      'Tu última imagen está pendiente de una revisión manual.';

  @override
  String get reviewRejected => 'Una persona revisó tu imagen y no la aprobó.';

  @override
  String get dropPicture => 'Suelta una imagen aquí\no pégala con Ctrl+V';

  @override
  String get noFilePicker =>
      'Este navegador no puede abrir el selector de archivos. Arrastra una imagen aquí o pégala con Ctrl+V.';

  @override
  String get chooseAnother => 'Elegir otra';

  @override
  String get chooseFile => 'Elegir archivo';

  @override
  String get refusedSexual =>
      'Esta imagen parece demasiado reveladora o sexual.';

  @override
  String get refusedGore => 'Esta imagen parece violenta o sangrienta.';

  @override
  String get refusedHate =>
      'Parece que esta imagen muestra un símbolo extremista.';

  @override
  String get refusedOther =>
      'Esta imagen no se puede usar como foto de perfil.';

  @override
  String get pictureUnreadable =>
      'Ese archivo no es una imagen que podamos leer.';

  @override
  String get pictureTooLarge => 'Esa imagen es demasiado grande.';

  @override
  String get pictureTooMany => 'Demasiadas imágenes nuevas. Inténtalo mañana.';

  @override
  String get pictureCheckDown =>
      'Ahora mismo no se pueden revisar imágenes. Inténtalo más tarde.';

  @override
  String get pictureGone =>
      'Esa imagen ya no está disponible. Súbela de nuevo.';

  @override
  String get profileNeedsOnline =>
      'Para editar el perfil necesitas una cuenta en línea.';

  @override
  String get nextCueUnreachable =>
      'No se pudo conectar con NextCue. Comprueba tu conexión.';

  @override
  String get account => 'Cuenta';

  @override
  String get app => 'App';

  @override
  String get identification => 'Identificación';

  @override
  String get userId => 'ID de usuario';

  @override
  String get changePassword => 'Cambiar contraseña';

  @override
  String get currentPassword => 'Contraseña actual';

  @override
  String get newPassword => 'Contraseña nueva';

  @override
  String get passwordChanged => 'Contraseña cambiada';

  @override
  String get connectedApps => 'Apps conectadas';

  @override
  String get traktDemo =>
      'Trakt no está disponible en la cuenta de demostración. Crea tu propia cuenta para conectarlo.';

  @override
  String get importFromApps => 'Importar de otras apps';

  @override
  String get importFromAppsHint =>
      'Trae tu historial de TV Time, Letterboxd, IMDb y más, a través de Trakt';

  @override
  String get traktOff => 'Trakt no está configurado en esta versión.';

  @override
  String get streamingServices => 'Servicios de streaming';

  @override
  String get myServices => 'Mis servicios';

  @override
  String get pickServices => 'Elige los servicios que tienes';

  @override
  String get readPrivacy => 'Leer privacidad y aviso legal';

  @override
  String get privateProfile => 'Perfil privado';

  @override
  String get privateProfileHint =>
      'Si tu perfil es privado, tendrás que aprobar las solicitudes. Solo tus seguidores verán tu actividad.';

  @override
  String get logOut => 'Cerrar sesión';

  @override
  String get deleteAccount => 'Eliminar cuenta';

  @override
  String get deleteAccountQ => '¿Eliminar la cuenta?';

  @override
  String get deleteAccountBody =>
      'Se eliminarán para siempre tu cuenta, historial, listas y notas en todos los dispositivos. No se puede deshacer.';

  @override
  String get passwordToConfirm => 'Contraseña para confirmar';

  @override
  String get deleteFailed =>
      'No se pudo eliminar la cuenta. Inténtalo de nuevo.';

  @override
  String get deleteForever => 'Eliminar para siempre';

  @override
  String get language => 'Idioma';

  @override
  String get languageDevice => 'El de este dispositivo';

  @override
  String get languageHint =>
      'Los títulos siguen en inglés. Las descripciones usan tu idioma cuando TheTVDB las tiene.';

  @override
  String get commentLanguages => 'Elegir idiomas de los comentarios';

  @override
  String get commentLanguagesHint =>
      'Por defecto, los comentarios se muestran en inglés y en el idioma del dispositivo';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystem => 'Igual que el ajuste del dispositivo';

  @override
  String get themeLight => 'Modo claro';

  @override
  String get themeDark => 'Modo oscuro';

  @override
  String get accentColour => 'Color de acento';

  @override
  String get purple => 'Morado';

  @override
  String get red => 'Rojo';

  @override
  String get blue => 'Azul';

  @override
  String get green => 'Verde';

  @override
  String get yellow => 'Amarillo';

  @override
  String get orange => 'Naranja';

  @override
  String get pink => 'Rosa';

  @override
  String get teal => 'Turquesa';

  @override
  String get recommendations => 'Recomendaciones';

  @override
  String get manageDisliked => 'Gestionar series y películas que no te gustan';

  @override
  String get clearCache => 'Vaciar la caché';

  @override
  String get cacheCleared => 'Caché vaciada';

  @override
  String get tvDataCredit => 'Datos de series de TheTVDB';

  @override
  String get episodesToDisplay => 'Episodios que se muestran';

  @override
  String get showingAllNetworks => 'Se muestran todas las cadenas';

  @override
  String hidingNetworks(Object networks) {
    return 'Ocultas: $networks';
  }

  @override
  String get hideWatched => 'Ocultar episodios vistos';

  @override
  String get hideWatchedHint =>
      'Los episodios marcados como vistos desaparecen de Próximamente';

  @override
  String get notAvailableYet =>
      'Aún no disponible; llegará en una actualización';

  @override
  String get showAll => 'Mostrar todo';

  @override
  String get noNetworks =>
      'Aún no hay cadenas. Sigue algunas series y sus cadenas aparecerán aquí.';

  @override
  String get networksHint =>
      'Desactiva una cadena para ocultar sus episodios en Próximamente.';

  @override
  String get networkNothing => 'Nada próximo';

  @override
  String upcomingEpisodes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n episodios próximos',
      one: '$n episodio próximo',
    );
    return '$_temp0';
  }

  @override
  String get servicesFailed =>
      'No se pudieron cargar los servicios. Toca para reintentar.';

  @override
  String servicesIntro(Object country) {
    return 'Elige los servicios que pagas o usas. En Dónde ver saldrán primero. Servicios en $country.';
  }

  @override
  String get notConnected => 'Sin conectar';

  @override
  String get traktPerkSync =>
      'Sincronización en ambos sentidos del historial, las notas y la lista';

  @override
  String get traktPerkDevices =>
      'Conéctalo una vez y funciona en todos tus dispositivos';

  @override
  String get traktPerkComments => 'Lee y escribe comentarios en cada título';

  @override
  String get traktPerkTaste => 'Mejores recomendaciones según tus gustos';

  @override
  String get connectTrakt => 'Conectar con Trakt';

  @override
  String get traktConnected => 'Trakt conectado.';

  @override
  String traktConnectedAs(Object name) {
    return 'Conectado como $name';
  }

  @override
  String get traktYourAccount => 'tu cuenta de Trakt';

  @override
  String get syncingNow => 'Sincronizando…';

  @override
  String get notSyncedYet => 'Aún sin sincronizar';

  @override
  String syncedAgo(Object ago) {
    return 'Sincronizado $ago';
  }

  @override
  String get syncNow => 'Sincronizar ahora';

  @override
  String changesWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n cambios por enviar',
      one: '$n cambio por enviar',
    );
    return '$_temp0';
  }

  @override
  String get autoSync => 'Sincronización automática';

  @override
  String get autoSyncOn =>
      'Los cambios se sincronizan en segundos y Trakt se consulta al abrir la app y cada 15 minutos';

  @override
  String get autoSyncOff =>
      'No se sincroniza nada hasta que tocas Sincronizar ahora';

  @override
  String get whatToSync => 'Qué sincronizar';

  @override
  String get syncHistory => 'Episodios y películas que has visto';

  @override
  String get ratings => 'Notas';

  @override
  String get syncRatings => 'Tus estrellas (1-10 en Trakt)';

  @override
  String get watchlist => 'Lista de pendientes';

  @override
  String get syncWatchlist => 'Series y películas para más tarde';

  @override
  String get stoppedShows => 'Series abandonadas';

  @override
  String get syncStopped => 'Aparecen como «dropped» en Trakt';

  @override
  String get syncFavourites => 'Tus favoritos en Trakt';

  @override
  String get disconnectTrakt => 'Desconectar Trakt';

  @override
  String get disconnectTraktQ => '¿Desconectar Trakt?';

  @override
  String get disconnectTraktBody =>
      'NextCue dejará de usar tu cuenta de Trakt en todos tus dispositivos. Tu historial en Trakt se conserva.';

  @override
  String get disconnect => 'Desconectar';

  @override
  String get traktDisconnected => 'Trakt desconectado.';

  @override
  String get traktLimitTitle => 'Límite de apps en Trakt';

  @override
  String get traktLimitBody =>
      'Tu cuenta de Trakt ya tiene todas las apps conectadas que permite una cuenta gratuita, así que Trakt no dejó conectar NextCue.';

  @override
  String get traktLimitYouCan => 'Para conectar NextCue, puedes:';

  @override
  String get traktLimitDisconnect =>
      'Desconecta en trakt.tv una app que ya no uses y vuelve a tocar Conectar con Trakt.';

  @override
  String get traktLimitVip =>
      'O consigue Trakt VIP, que permite conectar más apps.';

  @override
  String get manageApps => 'Gestionar apps conectadas';

  @override
  String get learnVip => 'Más sobre Trakt VIP';

  @override
  String get traktSupport =>
      '¿Quieres NextCue sin este límite? Tu apoyo nos ayuda a pagar la API de Trakt, que lo elimina para todo el mundo. ¡Gracias por tu apoyo y tu comprensión!';

  @override
  String get traktCodeExpired => 'El código ha caducado. Inténtalo de nuevo.';

  @override
  String get traktDenied => 'Se denegó el acceso en Trakt.';

  @override
  String get traktConnectTitle => 'Conectar Trakt';

  @override
  String traktOpenAndEnter(Object url) {
    return 'Abre $url y escribe este código:';
  }

  @override
  String get traktWindowCloses => 'Esta ventana se cierra cuando lo apruebes.';

  @override
  String get traktCopyAndOpen => 'Copiar código y abrir Trakt';

  @override
  String get traktFailed => 'No se pudo iniciar sesión en Trakt.';

  @override
  String get traktCancelled => 'Se canceló el inicio de sesión en Trakt.';

  @override
  String get traktMismatch =>
      'El inicio de sesión en Trakt no coincide. Inténtalo de nuevo.';

  @override
  String get traktNotSetUp => 'Trakt no está configurado.';

  @override
  String get traktConnectFirst => 'Conecta Trakt primero.';

  @override
  String get traktBusy => 'Trakt está saturado. Inténtalo en un momento.';

  @override
  String get traktExpired =>
      'La sesión de Trakt ha caducado. Conéctalo de nuevo.';

  @override
  String traktHttp(Object code) {
    return 'Trakt respondió con un error ($code).';
  }

  @override
  String get traktUnreachable =>
      'Ahora mismo no se puede acceder a Trakt. Inténtalo en un momento.';

  @override
  String get traktAccountLimit =>
      'Tu cuenta de Trakt ha llegado a su límite para esto. Trakt VIP lo amplía.';

  @override
  String get traktAppsLimit =>
      'Tu cuenta de Trakt ha llegado al límite de apps conectadas.';

  @override
  String get traktUnknownTitle => 'Trakt aún no conoce este título.';

  @override
  String get syncTooMany =>
      'Demasiadas peticiones ahora mismo. La sincronización se reintentará pronto.';

  @override
  String get syncProblem =>
      'Hubo un problema al sincronizar. Se reintentará automáticamente.';

  @override
  String get importTitle => 'Trae contigo tu historial';

  @override
  String get importIntro =>
      'Tres pasos, unos cinco minutos. Trakt hace la importación y NextCue la recoge de allí.';

  @override
  String get importStep1 => 'Exporta tus datos de la app anterior';

  @override
  String get importStep1Body =>
      'La mayoría de las apps te dejan descargar el historial en un archivo. Elige la tuya abajo para ver dónde está.';

  @override
  String get importStep2 => 'Importa el archivo en Trakt';

  @override
  String get importStep2Body =>
      'Entra en trakt.tv, abre Settings, luego Data, y elige tu app anterior en Import. Trakt empareja las series y películas por ti.';

  @override
  String get importOpenTrakt => 'Abrir la importación de Trakt';

  @override
  String get importStep3Sync => 'Sincroniza NextCue';

  @override
  String get importStep3Connect => 'Conecta Trakt en NextCue';

  @override
  String get importStep3SyncBody =>
      'Vuelve y toca Sincronizar ahora. NextCue combina tu historial, notas y lista de Trakt con lo que ya sigues aquí. No se borra nada.';

  @override
  String get importStep3ConnectBody =>
      'Conecta Trakt en Ajustes. La primera vez se combinan tu historial, notas y lista de Trakt con lo que ya sigues aquí. No se borra nada.';

  @override
  String get importNote =>
      'Las importaciones grandes pueden tardar un rato en Trakt. Si falta algo, sincroniza de nuevo más tarde.';

  @override
  String get importSyncing => 'Sincronizando con Trakt…';

  @override
  String get importGoConnect => 'Ir a conectar Trakt';

  @override
  String get importExportData => 'Exportar mis datos';

  @override
  String get importSaved => 'history.csv guardado';

  @override
  String get importApps => 'Apps';

  @override
  String get importData => 'Datos';

  @override
  String get importWord => 'Importar';

  @override
  String get connected => 'Conectado';

  @override
  String get importTvTime =>
      'Pide a TV Time una copia de tus datos (en los ajustes o en su página de ayuda, «download my data»). Te enviarán un archivo por correo.';

  @override
  String get importLetterboxd =>
      'Settings, luego Import & Export, luego Export your data.';

  @override
  String get importImdb =>
      'Tus Ratings o Watchlist, luego el menú, luego Export.';

  @override
  String get importNetflix =>
      'Account, Profile, Viewing activity, luego Download all (al final de la página).';

  @override
  String get statEpisodeTime => 'Tiempo viendo episodios';

  @override
  String get statEpisodes => 'Total de episodios vistos';

  @override
  String statAcross(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'En $n series',
      one: 'En $n serie',
    );
    return '$_temp0';
  }

  @override
  String get statMostWatched => 'Series más vistas';

  @override
  String get statShowsByStatus => 'Series por estado';

  @override
  String get statAddedShows => 'Series añadidas';

  @override
  String get statInLibrary => 'En tu biblioteca';

  @override
  String get statMovieTime => 'Tiempo viendo películas';

  @override
  String statOfLibrary(Object n) {
    return 'De $n en tu biblioteca';
  }

  @override
  String get statMoviesByStatus => 'Películas por estado';

  @override
  String get statNothing => 'Todavía no sigues nada.';

  @override
  String get advertisement => 'Publicidad';

  @override
  String get sponsored => 'Patrocinado';
}
