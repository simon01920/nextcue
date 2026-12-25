// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get cancel => 'Cancelar';

  @override
  String get close => 'Fechar';

  @override
  String get save => 'Salvar';

  @override
  String get remove => 'Remover';

  @override
  String get undo => 'Desfazer';

  @override
  String get skip => 'Pular';

  @override
  String get back => 'Voltar';

  @override
  String get add => 'Adicionar';

  @override
  String get share => 'Compartilhar';

  @override
  String get reload => 'Recarregar';

  @override
  String get loading => 'Carregando…';

  @override
  String get notSet => 'Não definido';

  @override
  String get loadingFailed => 'Falha ao carregar.';

  @override
  String get errorTryAgain => 'Algo deu errado. Tente de novo.';

  @override
  String errorWithCode(Object code) {
    return 'Não funcionou ($code). Tente de novo.';
  }

  @override
  String get unknown => 'Desconhecido';

  @override
  String get show => 'Série';

  @override
  String get shows => 'Séries';

  @override
  String get movie => 'Filme';

  @override
  String get movies => 'Filmes';

  @override
  String get series => 'Série';

  @override
  String get explore => 'Explorar';

  @override
  String get profile => 'Perfil';

  @override
  String get settings => 'Ajustes';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Senha';

  @override
  String get username => 'Nome de usuário';

  @override
  String get country => 'País';

  @override
  String get comments => 'Comentários';

  @override
  String get privacy => 'Privacidade';

  @override
  String get today => 'Hoje';

  @override
  String get yesterday => 'Ontem';

  @override
  String get earlier => 'Antes';

  @override
  String get justNow => 'agora mesmo';

  @override
  String minutesAgo(Object n) {
    return 'há $n min';
  }

  @override
  String hoursAgo(Object n) {
    return 'há $n h';
  }

  @override
  String daysAgo(Object n) {
    return 'há $n d';
  }

  @override
  String monthsAgo(Object n) {
    return 'há $n meses';
  }

  @override
  String get nowShort => 'agora';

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
      other: '$n filmes',
      one: '$n filme',
    );
    return '$_temp0';
  }

  @override
  String episodeN(Object n) {
    return 'Episódio $n';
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
  String get watching => 'Assistindo';

  @override
  String get planToWatch => 'Quero ver';

  @override
  String get completed => 'Concluído';

  @override
  String get stopped => 'Parado';

  @override
  String get notStarted => 'Não iniciado';

  @override
  String get watchLater => 'Ver depois';

  @override
  String get notAdded => 'Não adicionado';

  @override
  String get newEpisode => 'Novo episódio';

  @override
  String get statusEnded => 'Encerrada';

  @override
  String get statusContinuing => 'Em exibição';

  @override
  String get statusUpcoming => 'Em breve';

  @override
  String get statusReleased => 'Lançado';

  @override
  String get statusAnnounced => 'Anunciado';

  @override
  String get statusInProduction => 'Em produção';

  @override
  String get statusCancelled => 'Cancelado';

  @override
  String get genreAction => 'Ação';

  @override
  String get genreAdventure => 'Aventura';

  @override
  String get genreAnimation => 'Animação';

  @override
  String get genreAnime => 'Anime';

  @override
  String get genreChildren => 'Infantil';

  @override
  String get genreComedy => 'Comédia';

  @override
  String get genreCrime => 'Policial';

  @override
  String get genreDocumentary => 'Documentário';

  @override
  String get genreDrama => 'Drama';

  @override
  String get genreFamily => 'Família';

  @override
  String get genreFantasy => 'Fantasia';

  @override
  String get genreFood => 'Culinária';

  @override
  String get genreGameShow => 'Game show';

  @override
  String get genreHistory => 'História';

  @override
  String get genreHorror => 'Terror';

  @override
  String get genreMartialArts => 'Artes marciais';

  @override
  String get genreMiniSeries => 'Minissérie';

  @override
  String get genreMusic => 'Música';

  @override
  String get genreMusical => 'Musical';

  @override
  String get genreMystery => 'Mistério';

  @override
  String get genreNews => 'Notícias';

  @override
  String get genrePsychological => 'Psicológico';

  @override
  String get genreReality => 'Reality show';

  @override
  String get genreRomance => 'Romance';

  @override
  String get genreSciFi => 'Ficção científica';

  @override
  String get genreSliceOfLife => 'Cotidiano';

  @override
  String get genreSoap => 'Novela';

  @override
  String get genreSport => 'Esporte';

  @override
  String get genreSupernatural => 'Sobrenatural';

  @override
  String get genreSuspense => 'Suspense';

  @override
  String get genreTalkShow => 'Talk show';

  @override
  String get genreThriller => 'Thriller';

  @override
  String get genreTravel => 'Viagem';

  @override
  String get genreWar => 'Guerra';

  @override
  String get genreWestern => 'Faroeste';

  @override
  String get introTitle1a => 'Acompanhe melhor.';

  @override
  String get introTitle1b => 'Saiba o que vem.';

  @override
  String get introBody1 =>
      'O NextCue é a casa das suas séries e filmes. Você sempre sabe exatamente qual é o próximo episódio.';

  @override
  String get introTitle2a => 'Deslize. Visto.';

  @override
  String get introTitle2b => 'Pronto.';

  @override
  String get introBody2 =>
      'Um gesto marca o episódio como visto; o gesto contrário desfaz. Ficar em dia nunca foi tão rápido.';

  @override
  String get introTitle3a => 'Não se decide?';

  @override
  String get introTitle3b => 'Gire a roleta.';

  @override
  String get introBody3 =>
      'Deixe a roleta ou uma moeda escolher na sua lista o que ver hoje à noite. Assim você passa a noite assistindo, não procurando.';

  @override
  String get introTitle4a => 'Sua estante.';

  @override
  String get introTitle4b => 'Suas estatísticas.';

  @override
  String get introBody4 =>
      'Os títulos concluídos vão para uma estante de colecionador, e cada episódio que você vê monta suas estatísticas e gráficos.';

  @override
  String get introContinue => 'Continuar';

  @override
  String get introJoin => 'Participar';

  @override
  String introLegal(Object terms, Object privacy) {
    return 'Ao continuar, você aceita estes documentos: $terms e $privacy.';
  }

  @override
  String get introTerms => 'Termos';

  @override
  String get introPrivacy => 'Política de Privacidade';

  @override
  String get tagline => 'Acompanhe todas as séries. Não perca nada.';

  @override
  String get displayName => 'Nome de exibição';

  @override
  String get logIn => 'Entrar';

  @override
  String get register => 'Cadastrar-se';

  @override
  String get createAccount => 'Criar conta';

  @override
  String get continueWithApple => 'Continuar com a Apple';

  @override
  String get continueWithGoogle => 'Continuar com o Google';

  @override
  String get forgotPassword => 'Esqueceu a senha?';

  @override
  String get enterEmailFirst => 'Digite seu e-mail acima e toque de novo.';

  @override
  String resetLinkSent(Object email) {
    return 'Se existir uma conta para $email, o link de redefinição está a caminho.';
  }

  @override
  String get haveAccount => 'Já tem uma conta?';

  @override
  String get noAccount => 'Não tem uma conta?';

  @override
  String get tryDemo => 'Testar a demo';

  @override
  String get tryDemoHint => 'Conta pronta com séries para explorar';

  @override
  String get hidePassword => 'Ocultar senha';

  @override
  String get showPassword => 'Mostrar senha';

  @override
  String get ruleLength => 'Pelo menos 8 caracteres';

  @override
  String get ruleUpper => 'Uma letra maiúscula';

  @override
  String get ruleLower => 'Uma letra minúscula';

  @override
  String get ruleNumber => 'Um número';

  @override
  String get ruleNoName => 'Nenhuma parte do seu nome ou e-mail';

  @override
  String passwordNeeds(Object rules) {
    return 'A senha precisa de: $rules.';
  }

  @override
  String get authNeedsOnline => 'Isso precisa de uma conta on-line.';

  @override
  String get authCancelled => 'Login cancelado.';

  @override
  String get authInvalidEmail => 'Digite um e-mail válido.';

  @override
  String get authShortPassword =>
      'A senha precisa ter pelo menos 6 caracteres.';

  @override
  String get authEmailTaken => 'Já existe uma conta com este e-mail.';

  @override
  String get authNoAccount =>
      'Nenhuma conta com este e-mail. Cadastre-se primeiro.';

  @override
  String get authWrongPassword => 'Senha incorreta.';

  @override
  String get authNotSignedIn => 'Você não entrou na conta.';

  @override
  String get authGoogleFailed => 'Falha ao entrar com o Google. Tente de novo.';

  @override
  String get authNotAllowedHere =>
      'Não é possível entrar a partir deste endereço.';

  @override
  String get authWeakPassword => 'Essa senha é muito fraca.';

  @override
  String get authLinkUsed =>
      'Este link expirou ou já foi usado. Peça um novo e-mail.';

  @override
  String get authLoginAgain =>
      'Por segurança, saia da conta, entre de novo e tente outra vez.';

  @override
  String get authEmailSentRecently =>
      'Enviamos um e-mail há pouco. Veja sua caixa de entrada ou espere um minuto.';

  @override
  String get authWrongLogin => 'E-mail ou senha incorretos.';

  @override
  String get authDisabled => 'Esta conta foi desativada.';

  @override
  String get authTooManyTries =>
      'Muitas tentativas. Espere um momento e tente de novo.';

  @override
  String get authNoConnection =>
      'Sem conexão. Verifique sua rede e tente de novo.';

  @override
  String get authMethodOff =>
      'Esta forma de entrar ainda não está ativada no app.';

  @override
  String get authUsePassword =>
      'Este e-mail já tem uma conta. Entre com sua senha.';

  @override
  String get authAllowPopups => 'Permita pop-ups neste site e tente de novo.';

  @override
  String get authEmailConfirmed => 'E-mail confirmado. Entre para continuar.';

  @override
  String get authNameLength => 'O nome deve ter de 1 a 40 caracteres.';

  @override
  String get authSessionExpired => 'Sua sessão expirou. Entre de novo.';

  @override
  String get emailNotSent => 'Não foi possível enviar o e-mail. Tente de novo.';

  @override
  String get codeNotSent => 'Não foi possível enviar o código.';

  @override
  String get codeNotChecked =>
      'Não foi possível verificar o código. Tente de novo.';

  @override
  String codeWait(Object seconds) {
    return 'Espere $seconds segundos antes de pedir outro código.';
  }

  @override
  String get codeTooManyToday => 'Muitos códigos pedidos hoje. Tente amanhã.';

  @override
  String get codeAskFirst => 'Primeiro peça um novo código.';

  @override
  String get codeExpiredAsk => 'Esse código expirou. Peça um novo.';

  @override
  String get codeTooManyTries =>
      'Muitas tentativas erradas. Peça um novo código.';

  @override
  String codeWrong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'O código não está certo. Restam $n tentativas.',
      one: 'O código não está certo. Resta $n tentativa.',
    );
    return '$_temp0';
  }

  @override
  String get verifyTitle => 'Confirme seu e-mail';

  @override
  String get verifySixDigits => 'Digite os 6 dígitos do código.';

  @override
  String get verifyYourAddress => 'seu endereço';

  @override
  String verifyCodeResent(Object email) {
    return 'Enviamos um novo código para $email.';
  }

  @override
  String verifyLinkResent(Object email, Object button) {
    return 'Enviamos um link de confirmação para $email. Abra-o e depois toque em “$button”.';
  }

  @override
  String verifyLinkIntro(Object email) {
    return 'Enviamos um link de confirmação para $email. Abra-o neste aparelho e volte aqui. Se não encontrar, veja a pasta de spam.';
  }

  @override
  String verifyCodeIntro(Object email) {
    return 'Enviamos um código de 6 dígitos para $email. Digite-o abaixo. Se não encontrar, veja a pasta de spam.';
  }

  @override
  String get verifyOpenedLink => 'Já abri o link';

  @override
  String get verifyNotYet =>
      'Ainda não confirmado. Primeiro abra o link do e-mail.';

  @override
  String get confirm => 'Confirmar';

  @override
  String verifySendAgainIn(Object seconds) {
    return 'Reenviar em $seconds s';
  }

  @override
  String get verifySendAgain => 'Reenviar o e-mail';

  @override
  String get verifyOtherAccount => 'Usar outra conta';

  @override
  String get watchList => 'Lista';

  @override
  String get upcoming => 'Em breve';

  @override
  String get watchlistEmpty => 'Sua lista está vazia!';

  @override
  String get watchlistEmptyHint => 'Adicione as séries que você quer ver.';

  @override
  String get browseAllShows => 'Ver todas as séries';

  @override
  String get browseAllMovies => 'Ver todos os filmes';

  @override
  String get continueWatching => 'Continuar assistindo';

  @override
  String get staleShows => 'Faz tempo que você não vê';

  @override
  String get allFiltered => 'O filtro escondeu tudo';

  @override
  String get allFilteredHint =>
      'Mude o filtro de emissoras em Ajustes > Em breve.';

  @override
  String get filterNetworks => 'Filtrar emissoras';

  @override
  String get nothingUpcoming => 'Nada à vista ainda!';

  @override
  String get nothingUpcomingHint =>
      'Os episódios das séries que você acompanha aparecem aqui.';

  @override
  String get thisWeek => 'Esta semana';

  @override
  String get later => 'Mais tarde';

  @override
  String get scrollUpForHistory => 'Role para cima para ver os últimos vistos';

  @override
  String get nothingAiring => 'Nada vai ao ar neste dia.';

  @override
  String caughtUpCount(Object n) {
    return 'Em dia ($n)';
  }

  @override
  String get allCaughtUp => 'Em dia';

  @override
  String unwatchedSnack(Object title, Object episode) {
    return '$title $episode marcado como não visto';
  }

  @override
  String watchedSnack(Object title, Object episode) {
    return '$title $episode marcado como visto';
  }

  @override
  String get latest => 'Mais recente';

  @override
  String get days => 'Dias';

  @override
  String get unwatch => 'Não visto';

  @override
  String get upcomingMoviesEmpty => 'Nenhum filme em breve!';

  @override
  String get upcomingMoviesHint => 'Adicione os filmes que você quer ver.';

  @override
  String get watchNext => 'A seguir';

  @override
  String get watchHistory => 'Histórico';

  @override
  String get historyEmpty =>
      'Nada visto ainda.\nOs episódios marcados aparecem aqui para você corrigir enganos.';

  @override
  String historyLast(Object n) {
    return 'Seus últimos $n episódios';
  }

  @override
  String get historyAll => 'Isso é tudo o que você viu';

  @override
  String historySeeAll(Object n) {
    return 'Ver todo o histórico ($n)';
  }

  @override
  String watchedAgo(Object ago) {
    return 'Visto $ago';
  }

  @override
  String get markNotWatched => 'Marcar como não visto';

  @override
  String get markedNotWatched => 'Marcado como não visto';

  @override
  String markEpisodeWatched(Object episode) {
    return 'Marcar $episode como visto';
  }

  @override
  String get unwatchLast => 'Desmarcar o último episódio';

  @override
  String markAllWatched(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Marcar os $n episódios como vistos',
      one: 'Marcar $n episódio como visto',
    );
    return '$_temp0';
  }

  @override
  String get clearHistoryOfTitle => 'Limpar o histórico deste título';

  @override
  String get addFavourite => 'Adicionar aos favoritos';

  @override
  String get removeFavourite => 'Remover dos favoritos';

  @override
  String shelfFull(Object n) {
    return 'A estante de favoritos está cheia ($n). Tire um primeiro.';
  }

  @override
  String get openDetails => 'Abrir detalhes';

  @override
  String get removeFromLists => 'Remover das minhas listas';

  @override
  String episodesOf(Object watched, Object total) {
    return '$watched de $total episódios';
  }

  @override
  String episodesWatchedOf(Object watched, Object total) {
    return '$watched de $total episódios vistos';
  }

  @override
  String get status => 'Status';

  @override
  String removedFromLists(Object title) {
    return '$title removido das suas listas';
  }

  @override
  String addedToPlan(Object title) {
    return '$title adicionado a Quero ver';
  }

  @override
  String get removeShowQ => 'Remover esta série?';

  @override
  String get removeMovieQ => 'Remover este filme?';

  @override
  String removeManyQ(Object titles) {
    return 'Remover $titles?';
  }

  @override
  String removeSure(Object titles) {
    return 'Tem certeza de que quer remover $titles da sua biblioteca?';
  }

  @override
  String removeKeepQ(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Você viu $n episódios.',
      one: 'Você viu $n episódio.',
    );
    return '$_temp0 Manter no histórico e nas estatísticas ou apagar também?';
  }

  @override
  String get keepHistory => 'Manter histórico';

  @override
  String get deleteEpisodes => 'Apagar episódios';

  @override
  String removedTitles(Object titles) {
    return 'Removido: $titles';
  }

  @override
  String removedTitlesHistory(Object titles) {
    return 'Removido com os episódios vistos: $titles';
  }

  @override
  String get upNext => 'A seguir';

  @override
  String episodeMarkedWatched(Object episode) {
    return '$episode marcado como visto';
  }

  @override
  String get markWatched => 'Marcar como visto';

  @override
  String get markedWatched => 'Marcado como visto';

  @override
  String get watchedRewind => 'Visto. Não esqueça de rebobinar.';

  @override
  String get tape => 'Fita';

  @override
  String get tapeHint => 'Toque duas vezes para ver de perto';

  @override
  String get tapeTurnHint => 'Fita. Arraste para o lado para girar.';

  @override
  String get tapeTurned => 'Girada';

  @override
  String get tapeFront => 'Capa';

  @override
  String get tapeSpine => 'Lombada';

  @override
  String get tapeOpenSide => 'Lado aberto, etiqueta da fita';

  @override
  String get tapeBack => 'Contracapa';

  @override
  String tapeDegrees(Object n) {
    return '$n graus';
  }

  @override
  String tapeNext(Object episode) {
    return 'próximo $episode';
  }

  @override
  String get favourites => 'Favoritos';

  @override
  String get favouritesEmpty =>
      'Toque no coração de uma série ou filme para colocar a fita na estante.';

  @override
  String get about => 'Sobre';

  @override
  String get episodes => 'Episódios';

  @override
  String get more => 'Mais';

  @override
  String get startWatching => 'Começar a ver';

  @override
  String get customize => 'Personalizar';

  @override
  String get takeOffShelf => 'Tirar da estante';

  @override
  String get addToShelf => 'Pôr na estante de favoritos';

  @override
  String get stopWatching => 'Parar de ver';

  @override
  String get removeShow => 'Remover série';

  @override
  String get removeMovie => 'Remover filme';

  @override
  String shareTitle(Object title) {
    return '$title: estou acompanhando no NextCue';
  }

  @override
  String get copied => 'Copiado';

  @override
  String get changePoster => 'Trocar pôster';

  @override
  String get changeBanner => 'Trocar banner';

  @override
  String get cast => 'Elenco';

  @override
  String get peopleAlsoWatched => 'Também assistiram';

  @override
  String get whereToWatch => 'Onde assistir';

  @override
  String get lookingUp => 'Procurando…';

  @override
  String get offersFailed => 'Não dá para verificar agora. Tente mais tarde.';

  @override
  String notOnJustWatch(Object country) {
    return 'Não está no JustWatch para $country';
  }

  @override
  String get dataFromJustWatch => 'Dados do JustWatch';

  @override
  String get offerStream => 'Streaming';

  @override
  String get offerFree => 'Grátis';

  @override
  String get offerRent => 'Alugar';

  @override
  String get offerBuy => 'Comprar';

  @override
  String get offerYours => 'Seu';

  @override
  String get offerYourService => 'seu serviço';

  @override
  String get askInterestShow => 'O que mais interessa você nesta série?';

  @override
  String get askInterestMovie => 'O que mais interessa você neste filme?';

  @override
  String get pickAny => 'Escolha quantos quiser';

  @override
  String get interestCast => 'O elenco';

  @override
  String get interestPremise => 'A premissa';

  @override
  String get interestCreators => 'Os criadores';

  @override
  String get interestNetwork => 'A emissora/plataforma';

  @override
  String get interestStudio => 'O estúdio';

  @override
  String get interestFranchise => 'A franquia ou o universo';

  @override
  String get interestReviews => 'As críticas';

  @override
  String get interestFriend => 'Um amigo recomendou';

  @override
  String get askRecommend => 'Você recomendaria?';

  @override
  String get yes => 'Sim';

  @override
  String get maybe => 'Talvez';

  @override
  String get no => 'Não';

  @override
  String get showInfo => 'Sobre a série';

  @override
  String get movieInfo => 'Sobre o filme';

  @override
  String addedByShow(Object n) {
    return '$n pessoas adicionaram esta série';
  }

  @override
  String addedByMovie(Object n) {
    return '$n pessoas adicionaram este filme';
  }

  @override
  String traktRating(Object rating, Object votes) {
    return 'Nota no Trakt: $rating de 10, com $votes votos';
  }

  @override
  String get continueTracking => 'Continuar acompanhando';

  @override
  String get allEpisodes => 'Todos os episódios';

  @override
  String markedUnwatchedX(Object what) {
    return '$what: marcado como não visto';
  }

  @override
  String markedWatchedX(Object what) {
    return '$what: marcado como visto';
  }

  @override
  String get whereWatched => 'Onde você assistiu?';

  @override
  String get whereTheater => 'Cinema';

  @override
  String get whereOther => 'Outro';

  @override
  String get whereUnofficial => 'Não oficial';

  @override
  String get rateShow => 'Avalie esta série';

  @override
  String get rateMovie => 'Avalie este filme';

  @override
  String get showRating => 'Nota da série';

  @override
  String get movieRating => 'Nota do filme';

  @override
  String get noArtwork => 'Nenhuma outra imagem disponível.';

  @override
  String get posterUpdated => 'Pôster trocado';

  @override
  String get bannerUpdated => 'Banner trocado';

  @override
  String get selected => 'Escolhida';

  @override
  String get spoilersAhead => 'Cuidado, spoilers';

  @override
  String get spoilersBody =>
      'Você ainda não marcou este episódio como visto, e a conversa fala de tudo o que acontece nele.\n\nMarque como visto primeiro, ou espie por sua conta e risco.';

  @override
  String get notYet => 'Ainda não';

  @override
  String get peekAnyway => 'Espiar mesmo assim';

  @override
  String get markAsWatched => 'Marcar como visto';

  @override
  String get watched => 'Visto';

  @override
  String get notWatched => 'Não visto';

  @override
  String get markToRate =>
      'Marque o episódio como visto para avaliar, reagir e escolher seu favorito.';

  @override
  String get watchedOn => 'Visto em';

  @override
  String get devicePhone => 'Celular';

  @override
  String get deviceTablet => 'Tablet';

  @override
  String get deviceLaptop => 'Notebook';

  @override
  String get rateBad => 'Ruim';

  @override
  String get rateOk => 'OK';

  @override
  String get rateGood => 'Bom';

  @override
  String get rateGreat => 'Ótimo';

  @override
  String get rateWow => 'Uau';

  @override
  String get rateEpisode => 'Avalie este episódio';

  @override
  String get episodeRating => 'Nota do episódio';

  @override
  String get rating => 'Nota';

  @override
  String get notRated => 'sem nota';

  @override
  String starsOf(Object n) {
    return '$n de 5 estrelas';
  }

  @override
  String get howFeel => 'Como você se sentiu?';

  @override
  String get feelShocked => 'Choque';

  @override
  String get feelFrustrated => 'Frustração';

  @override
  String get feelSad => 'Tristeza';

  @override
  String get feelReflective => 'Reflexão';

  @override
  String get feelTouched => 'Emoção';

  @override
  String get feelAmused => 'Diversão';

  @override
  String get feelScared => 'Medo';

  @override
  String get feelBored => 'Tédio';

  @override
  String get feelUnderstood => 'Empatia';

  @override
  String get feelThrilled => 'Euforia';

  @override
  String get feelConfused => 'Confusão';

  @override
  String get feelTense => 'Tensão';

  @override
  String get favoriteQ => 'Quem foi seu favorito?';

  @override
  String get episodeInfo => 'Sobre o episódio';

  @override
  String get noSynopsis => 'Ainda sem descrição.';

  @override
  String get pullForDiscussion => 'Puxe para cima para ver a conversa';

  @override
  String get discussionLocked => 'Conversa bloqueada';

  @override
  String get discussionLockedHint =>
      'Termine o episódio primeiro: aqui tem spoilers.';

  @override
  String get unlockDiscussion => 'Desbloquear conversa';

  @override
  String get discussion => 'Conversa';

  @override
  String get write => 'Escrever';

  @override
  String get commentsFailed =>
      'Não foi possível carregar os comentários. Tente mais tarde.';

  @override
  String get noEpisodeComments => 'Este episódio ainda não tem comentários.';

  @override
  String get commentMinWords => 'Escreva pelo menos 5 palavras.';

  @override
  String get commentDemo =>
      'Para comentar, você precisa da sua própria conta. A conta demo é só para dar uma olhada.';

  @override
  String get commentConnectTitle => 'Conecte o Trakt para participar';

  @override
  String get commentConnectBody =>
      'Comentários, respostas e curtidas são publicados com sua conta do Trakt. Conecte uma vez nos Ajustes.';

  @override
  String get notNow => 'Agora não';

  @override
  String get openSettings => 'Abrir Ajustes';

  @override
  String get postFailed => 'Não foi possível publicar. Tente de novo.';

  @override
  String get addComment => 'Adicionar um comentário';

  @override
  String replyTo(Object user) {
    return 'Responder a $user';
  }

  @override
  String get commentRules =>
      'Publicado no Trakt, em inglês. Pelo menos 5 palavras.';

  @override
  String get commentHint => 'O que você achou?';

  @override
  String commentReview(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n palavras',
      one: '$n palavra',
    );
    return '$_temp0: o Trakt vai publicar como crítica.';
  }

  @override
  String get containsSpoilers => 'Contém spoilers';

  @override
  String get containsSpoilersHint => 'Os outros veem oculto até tocar.';

  @override
  String get posting => 'Publicando…';

  @override
  String get post => 'Publicar';

  @override
  String get fromTrakt => 'do Trakt';

  @override
  String get writeComment => 'Escrever um comentário';

  @override
  String get sortBy => 'Ordenar por';

  @override
  String get popular => 'Populares';

  @override
  String get newest => 'Recentes';

  @override
  String get noComments => 'Ainda sem comentários.';

  @override
  String get spoilerTap => 'Spoiler · toque para ver';

  @override
  String get review => 'Crítica';

  @override
  String ratedOf(Object n) {
    return 'nota $n/10';
  }

  @override
  String get like => 'Curtir';

  @override
  String get unlike => 'Descurtir';

  @override
  String get reply => 'Responder';

  @override
  String get repliesFailed => 'Não foi possível carregar as respostas.';

  @override
  String repliesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n respostas',
      one: '$n resposta',
    );
    return '$_temp0';
  }

  @override
  String get traktUser => 'Usuário do Trakt';

  @override
  String get feed => 'Novidades';

  @override
  String get discover => 'Descobrir';

  @override
  String get activity => 'Atividade';

  @override
  String get search => 'Buscar';

  @override
  String get searchShowsMovies => 'Buscar séries e filmes';

  @override
  String get showsAndMovies => 'Séries e filmes';

  @override
  String get users => 'Usuários';

  @override
  String get groups => 'Grupos';

  @override
  String get keepTyping => 'Continue digitando…';

  @override
  String get sorry => 'Sentimos muito!';

  @override
  String noMatchesFor(Object query) {
    return 'Nada encontrado para “$query”';
  }

  @override
  String get noMatches => 'Nenhum resultado';

  @override
  String get trendingFallback => 'Um título em alta no NextCue nesta semana.';

  @override
  String get tasteProfile => 'Seu gosto';

  @override
  String get tastePersonalise => 'Personalize suas sugestões';

  @override
  String get tasteIn30s => 'Conte do que você gosta em 30 segundos';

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
  String get topShowsForYou => 'As melhores séries para você';

  @override
  String get moviesForYou => 'Filmes para você';

  @override
  String get mostAnticipated => 'Séries mais aguardadas';

  @override
  String get trendingMovies => 'Filmes em alta';

  @override
  String get decideForMe => 'Não se decide? A gente escolhe';

  @override
  String decideCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Sorteie uma das suas $n séries',
      one: 'Sorteie sua $n série',
    );
    return '$_temp0';
  }

  @override
  String get decideNeedsTwo => 'Adicione pelo menos 2 séries à sua lista';

  @override
  String watchedByCount(Object n) {
    return 'Visto por $n pessoas';
  }

  @override
  String get browse => 'Navegar';

  @override
  String get tvShows => 'Séries';

  @override
  String get browseFailed => 'Não foi possível carregar os títulos.';

  @override
  String get browseEmpty => 'Nada para ver aqui agora.';

  @override
  String get decide => 'Sortear';

  @override
  String get decideEmpty =>
      'Adicione pelo menos 2 séries\nà sua lista para sortear.';

  @override
  String get flipAgain => 'Jogar de novo';

  @override
  String get spinAgain => 'Girar de novo';

  @override
  String get rollAgain => 'Sortear de novo';

  @override
  String get pickIs => 'E o escolhido é…';

  @override
  String get spinning => 'Girando…';

  @override
  String get flickWheel => 'Empurre a roleta ou toque em Girar';

  @override
  String get spin => 'Girar';

  @override
  String showsInDrum(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n séries no tambor',
      one: '$n série no tambor',
    );
    return '$_temp0';
  }

  @override
  String get rolling => 'Sorteando…';

  @override
  String get roll => 'Sortear';

  @override
  String get flipping => 'Jogando…';

  @override
  String get flip => 'Jogar a moeda';

  @override
  String get tonightWatching => 'Hoje à noite você vê';

  @override
  String get collection => 'Coleção';

  @override
  String get noTapes => 'Ainda sem fitas';

  @override
  String get noTapesHint =>
      'Acompanhe séries e filmes para encher suas estantes.';

  @override
  String tapesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fitas',
      one: '$n fita',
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
      other: '$n selecionados',
      one: '$n selecionado',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Limpar seleção';

  @override
  String get listView => 'Ver em lista';

  @override
  String get tileView => 'Ver em grade';

  @override
  String get noShowsYet => 'Ainda sem séries';

  @override
  String get noMoviesYet => 'Ainda sem filmes';

  @override
  String get addShowsHint =>
      'Adicione séries em Explorar e elas aparecem aqui.';

  @override
  String get addMoviesHint =>
      'Adicione filmes em Explorar e eles aparecem aqui.';

  @override
  String removeTitles(Object titles) {
    return 'Remover $titles';
  }

  @override
  String get selectForRemoval => 'Selecionar para remover';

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
  String get next => 'Avançar';

  @override
  String get showMyPicks => 'Ver minhas sugestões';

  @override
  String get quizGenresTitle => 'O que você gosta de ver?';

  @override
  String get quizGenresHint =>
      'Escolha quantos quiser. É assim que o NextCue faz as recomendações.';

  @override
  String get quizPlenty => 'Já está ótimo. Deu para entender seu gosto.';

  @override
  String get quizTap => 'Toque em um título e sugerimos outros parecidos.';

  @override
  String quizProgress(Object percent) {
    return 'Perfil de gosto: $percent%. Continue ou termine quando quiser.';
  }

  @override
  String get quizTitlesTitle => 'Escolha alguns que você ama';

  @override
  String get quizTitlesHint => 'Toque nas séries e filmes de que você gostou.';

  @override
  String get quizThreeBest => 'Três ou mais é o ideal.';

  @override
  String quizPicked(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n escolhidos.',
      one: '$n escolhido.',
    );
    return '$_temp0';
  }

  @override
  String likeTitle(Object title) {
    return 'Parecido com $title';
  }

  @override
  String get tasteIntro =>
      'O NextCue aprende com o que você ama, avalia e assiste. Ajuste aqui; as sugestões em Explorar mudam na hora.';

  @override
  String get tasteWeThink => 'O que achamos que você gosta';

  @override
  String get tasteGenres => 'Seus gêneros';

  @override
  String get tasteLoved => 'Títulos que você ama';

  @override
  String get tasteLovedEmpty =>
      'Adicione títulos que você ama e achamos outros parecidos.';

  @override
  String get tasteNotForYou => 'Não é para você';

  @override
  String get tasteNotForYouEmpty =>
      'Os títulos daqui, e os parecidos, aparecem menos.';

  @override
  String get tasteAlso => 'Também aprendemos com';

  @override
  String tasteSourceRated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n títulos com nota 8 ou mais',
      one: '$n título com nota 8 ou mais',
    );
    return '$_temp0';
  }

  @override
  String get tasteSourceWatched => 'As séries que você mais vê';

  @override
  String get tasteSourceTrakt =>
      'As sugestões pessoais do Trakt, quando conectado';

  @override
  String get tasteStart =>
      'Escolha abaixo alguns gêneros ou títulos para começar.';

  @override
  String tasteLess(Object genres) {
    return 'Gosta menos de: $genres';
  }

  @override
  String removeTitle(Object title) {
    return 'Remover $title';
  }

  @override
  String get tasteAddLoved => 'Uma série ou filme que você ama';

  @override
  String get tasteAddNot => 'Uma série ou filme que não é para você';

  @override
  String get guest => 'Visitante';

  @override
  String get tvTime => 'Tempo de séries';

  @override
  String get episodesWatched => 'Episódios vistos';

  @override
  String get movieTime => 'Tempo de filmes';

  @override
  String get moviesWatched => 'Filmes vistos';

  @override
  String get favouritesShelf => 'Estante de favoritos';

  @override
  String get stats => 'Estatísticas';

  @override
  String get trackShowsHint => 'Acompanhe séries para vê-las aqui';

  @override
  String get trackMoviesHint => 'Acompanhe filmes para vê-los aqui';

  @override
  String get edit => 'Editar';

  @override
  String get inviteText => 'Acompanhe séries comigo no NextCue!';

  @override
  String get inviteCopied => 'Convite copiado';

  @override
  String get helpCenter => 'Ajuda';

  @override
  String get helpText =>
      '• Toque na marca ao lado de um episódio para marcá-lo como visto.\n• Segure uma série ou filme para ver ações rápidas.\n• Puxe a lista para baixo para ver o histórico e desfazer enganos.\n• Use o botão + em Explorar para adicionar um título a Quero ver.';

  @override
  String get helpCredit => 'Dados fornecidos pelo TheTVDB.';

  @override
  String get gotIt => 'Entendi';

  @override
  String get following => 'Seguindo';

  @override
  String get followers => 'Seguidores';

  @override
  String get months => 'Meses';

  @override
  String get daysAmount => 'Dias';

  @override
  String get hours => 'Horas';

  @override
  String get searchFollowing => 'Buscar entre quem você segue';

  @override
  String get peopleYouFollow => 'Pessoas que você segue';

  @override
  String get followsYou => 'Segue você';

  @override
  String get follow => 'Seguir';

  @override
  String get notifications => 'Notificações';

  @override
  String get editProfile => 'Editar perfil';

  @override
  String get female => 'Mulher';

  @override
  String get male => 'Homem';

  @override
  String get nonBinary => 'Não binário';

  @override
  String get otherGender => 'Outro';

  @override
  String get preferNotToSay => 'Prefiro não dizer';

  @override
  String get birthYear => 'Ano de nascimento';

  @override
  String get gender => 'Gênero';

  @override
  String get personalInfo => 'Informações pessoais';

  @override
  String get onlyYouSee => 'Só você vê isto.';

  @override
  String get saving => 'Salvando…';

  @override
  String get removing => 'Removendo…';

  @override
  String get coverUpdated => 'Capa trocada';

  @override
  String get demoReadOnly => 'O perfil demo não pode ser editado.';

  @override
  String get demoReadOnlyHint =>
      'Crie uma conta grátis para ter sua própria foto e capa.';

  @override
  String get coverPhoto => 'Foto de capa';

  @override
  String get coverSet => 'Imagem de um dos seus títulos';

  @override
  String get coverHint => 'Escolha uma imagem das suas séries e filmes';

  @override
  String get searchCountries => 'Buscar países';

  @override
  String get chooseTitle => 'Escolha um título';

  @override
  String get coverNeedsTitles =>
      'Primeiro adicione séries ou filmes: as capas vêm das imagens deles.';

  @override
  String get noTvdbArtwork => 'O TVDB ainda não tem imagens deste título.';

  @override
  String artworkN(Object n) {
    return 'Imagem $n';
  }

  @override
  String get profilePhoto => 'Foto do perfil';

  @override
  String get yourPhoto => 'Sua foto';

  @override
  String get changePicture => 'Trocar foto do perfil';

  @override
  String get photoHintWeb => 'Escolha um arquivo, arraste-o ou cole (Ctrl+V)';

  @override
  String get photoHintPhone => 'Escolha entre suas fotos';

  @override
  String get pictureUpdated => 'Foto do perfil trocada';

  @override
  String get photosFailed => 'Não foi possível abrir suas fotos.';

  @override
  String get checkingPicture => 'Verificando sua imagem…';

  @override
  String get pictureRules =>
      'Vale qualquer imagem que você quiser: você, seu bichinho, um personagem, um pôster. Não é permitido: nudez, conteúdo sexual ou chocante, automutilação, ódio e símbolos extremistas.';

  @override
  String get pictureChecked =>
      'Cada imagem é verificada automaticamente pela Cloudflare antes de aparecer. A Cloudflare não a guarda.';

  @override
  String get pictureRefused => 'Imagem não aceita';

  @override
  String get pictureRefusedNotice =>
      'A verificação automática não é perfeita. Se você acha que ela errou, uma pessoa pode dar uma olhada.';

  @override
  String get askForReview => 'Pedir revisão manual';

  @override
  String get sendingForReview => 'Enviando para revisão…';

  @override
  String get sentForReview => 'Enviada para revisão';

  @override
  String get sentForReviewBody =>
      'Enviada para revisão. Se for aprovada, vira sua foto do perfil; você verá o resultado em Foto do perfil.';

  @override
  String get reviewPending =>
      'Sua última imagem está aguardando revisão manual.';

  @override
  String get reviewRejected =>
      'Sua imagem foi revisada por uma pessoa e não foi aprovada.';

  @override
  String get dropPicture => 'Solte uma imagem aqui\nou cole com Ctrl+V';

  @override
  String get noFilePicker =>
      'Este navegador não consegue abrir a escolha de arquivos. Arraste uma imagem para cá ou cole com Ctrl+V.';

  @override
  String get chooseAnother => 'Escolher outra';

  @override
  String get chooseFile => 'Escolher arquivo';

  @override
  String get refusedSexual => 'Esta imagem parece reveladora demais ou sexual.';

  @override
  String get refusedGore => 'Esta imagem parece chocante ou sangrenta.';

  @override
  String get refusedHate => 'Esta imagem parece mostrar um símbolo extremista.';

  @override
  String get refusedOther =>
      'Esta imagem não pode ser usada como foto do perfil.';

  @override
  String get pictureUnreadable =>
      'Este arquivo não é uma imagem que conseguimos ler.';

  @override
  String get pictureTooLarge => 'Esta imagem é grande demais.';

  @override
  String get pictureTooMany => 'Muitas imagens novas. Tente amanhã.';

  @override
  String get pictureCheckDown =>
      'Não dá para verificar imagens agora. Tente mais tarde.';

  @override
  String get pictureGone =>
      'Esta imagem não está mais disponível. Envie de novo.';

  @override
  String get profileNeedsOnline =>
      'Para editar o perfil, você precisa de uma conta on-line.';

  @override
  String get nextCueUnreachable =>
      'Não foi possível acessar o NextCue. Verifique sua conexão.';

  @override
  String get account => 'Conta';

  @override
  String get app => 'App';

  @override
  String get identification => 'Identificação';

  @override
  String get userId => 'ID do usuário';

  @override
  String get changePassword => 'Trocar senha';

  @override
  String get currentPassword => 'Senha atual';

  @override
  String get newPassword => 'Nova senha';

  @override
  String get passwordChanged => 'Senha trocada';

  @override
  String get connectedApps => 'Apps conectados';

  @override
  String get traktDemo =>
      'O Trakt não está disponível na conta demo. Crie sua própria conta para conectá-lo.';

  @override
  String get importFromApps => 'Importar de outros apps';

  @override
  String get importFromAppsHint =>
      'Traga seu histórico do TV Time, Letterboxd, IMDb e outros, pelo Trakt';

  @override
  String get traktOff => 'O Trakt não está configurado nesta versão.';

  @override
  String get streamingServices => 'Serviços de streaming';

  @override
  String get myServices => 'Meus serviços';

  @override
  String get pickServices => 'Escolha os serviços que você tem';

  @override
  String get readPrivacy => 'Ler privacidade e termos legais';

  @override
  String get privateProfile => 'Perfil privado';

  @override
  String get privateProfileHint =>
      'Com o perfil privado, você precisa aprovar os pedidos. Só seguidores veem sua atividade.';

  @override
  String get logOut => 'Sair';

  @override
  String get deleteAccount => 'Excluir conta';

  @override
  String get deleteAccountQ => 'Excluir a conta?';

  @override
  String get deleteAccountBody =>
      'Sua conta, histórico, listas e notas serão excluídos para sempre em todos os aparelhos. Não dá para desfazer.';

  @override
  String get passwordToConfirm => 'Senha para confirmar';

  @override
  String get deleteFailed => 'Não foi possível excluir a conta. Tente de novo.';

  @override
  String get deleteForever => 'Excluir para sempre';

  @override
  String get language => 'Idioma';

  @override
  String get languageDevice => 'O mesmo deste aparelho';

  @override
  String get languageHint =>
      'Os títulos ficam em inglês. As descrições usam seu idioma quando o TheTVDB as tem.';

  @override
  String get commentLanguages => 'Escolher idiomas dos comentários';

  @override
  String get commentLanguagesHint =>
      'Por padrão, os comentários aparecem em inglês e no idioma do aparelho';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystem => 'Seguir o ajuste do aparelho';

  @override
  String get themeLight => 'Modo claro';

  @override
  String get themeDark => 'Modo escuro';

  @override
  String get accentColour => 'Cor de destaque';

  @override
  String get purple => 'Roxo';

  @override
  String get red => 'Vermelho';

  @override
  String get blue => 'Azul';

  @override
  String get green => 'Verde';

  @override
  String get yellow => 'Amarelo';

  @override
  String get orange => 'Laranja';

  @override
  String get pink => 'Rosa';

  @override
  String get teal => 'Turquesa';

  @override
  String get recommendations => 'Recomendações';

  @override
  String get manageDisliked =>
      'Gerenciar séries e filmes de que você não gosta';

  @override
  String get clearCache => 'Limpar cache';

  @override
  String get cacheCleared => 'Cache limpo';

  @override
  String get tvDataCredit => 'Dados de séries do TheTVDB';

  @override
  String get episodesToDisplay => 'Episódios exibidos';

  @override
  String get showingAllNetworks => 'Mostrando todas as emissoras';

  @override
  String hidingNetworks(Object networks) {
    return 'Ocultas: $networks';
  }

  @override
  String get hideWatched => 'Ocultar episódios vistos';

  @override
  String get hideWatchedHint =>
      'Episódios já marcados como vistos saem de Em breve';

  @override
  String get notAvailableYet =>
      'Ainda não disponível, chega em uma atualização';

  @override
  String get showAll => 'Mostrar tudo';

  @override
  String get noNetworks =>
      'Ainda sem emissoras. Acompanhe algumas séries e as emissoras delas aparecem aqui.';

  @override
  String get networksHint =>
      'Desative uma emissora para ocultar seus episódios em Em breve.';

  @override
  String get networkNothing => 'Nada em breve';

  @override
  String upcomingEpisodes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n episódios em breve',
      one: '$n episódio em breve',
    );
    return '$_temp0';
  }

  @override
  String get servicesFailed =>
      'Não foi possível carregar os serviços. Toque para tentar de novo.';

  @override
  String servicesIntro(Object country) {
    return 'Escolha os serviços que você paga ou usa. Eles aparecem primeiro em Onde assistir. Serviços em: $country.';
  }

  @override
  String get notConnected => 'Não conectado';

  @override
  String get traktPerkSync =>
      'Sincronização nos dois sentidos de histórico, notas e lista';

  @override
  String get traktPerkDevices =>
      'Conecte uma vez, funciona em todos os aparelhos';

  @override
  String get traktPerkComments => 'Leia e escreva comentários em cada título';

  @override
  String get traktPerkTaste => 'Recomendações melhores com base no seu gosto';

  @override
  String get connectTrakt => 'Conectar ao Trakt';

  @override
  String get traktConnected => 'Trakt conectado.';

  @override
  String traktConnectedAs(Object name) {
    return 'Conectado como $name';
  }

  @override
  String get traktYourAccount => 'sua conta do Trakt';

  @override
  String get syncingNow => 'Sincronizando…';

  @override
  String get notSyncedYet => 'Ainda não sincronizado';

  @override
  String syncedAgo(Object ago) {
    return 'Sincronizado $ago';
  }

  @override
  String get syncNow => 'Sincronizar agora';

  @override
  String changesWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n mudanças para enviar',
      one: '$n mudança para enviar',
    );
    return '$_temp0';
  }

  @override
  String get autoSync => 'Sincronização automática';

  @override
  String get autoSyncOn =>
      'As mudanças sincronizam em segundos, e o Trakt é consultado ao abrir o app e a cada 15 minutos';

  @override
  String get autoSyncOff =>
      'Nada sincroniza até você tocar em Sincronizar agora';

  @override
  String get whatToSync => 'O que sincronizar';

  @override
  String get syncHistory => 'Episódios e filmes que você viu';

  @override
  String get ratings => 'Notas';

  @override
  String get syncRatings => 'Suas estrelas (1 a 10 no Trakt)';

  @override
  String get watchlist => 'Lista para ver';

  @override
  String get syncWatchlist => 'Séries e filmes para ver depois';

  @override
  String get stoppedShows => 'Séries paradas';

  @override
  String get syncStopped => 'Aparecem como “dropped” no Trakt';

  @override
  String get syncFavourites => 'Seus favoritos no Trakt';

  @override
  String get disconnectTrakt => 'Desconectar o Trakt';

  @override
  String get disconnectTraktQ => 'Desconectar o Trakt?';

  @override
  String get disconnectTraktBody =>
      'O NextCue deixa de usar sua conta do Trakt em todos os aparelhos. Seu histórico no Trakt continua lá.';

  @override
  String get disconnect => 'Desconectar';

  @override
  String get traktDisconnected => 'Trakt desconectado.';

  @override
  String get traktLimitTitle => 'Limite de apps do Trakt atingido';

  @override
  String get traktLimitBody =>
      'Sua conta do Trakt já tem o máximo de apps conectados de uma conta grátis, então o Trakt não deixou conectar o NextCue.';

  @override
  String get traktLimitYouCan => 'Para conectar o NextCue, você pode:';

  @override
  String get traktLimitDisconnect =>
      'Desconecte no trakt.tv um app que você não usa mais e toque de novo em Conectar ao Trakt.';

  @override
  String get traktLimitVip =>
      'Ou assine o Trakt VIP, que permite conectar mais apps.';

  @override
  String get manageApps => 'Gerenciar apps conectados';

  @override
  String get learnVip => 'Saiba mais sobre o Trakt VIP';

  @override
  String get traktSupport =>
      'Quer o NextCue sem esse limite? Seu apoio nos ajuda a pagar a API do Trakt, que acaba com ele para todo mundo. Obrigado pelo apoio e pela compreensão!';

  @override
  String get traktCodeExpired => 'O código expirou. Tente de novo.';

  @override
  String get traktDenied => 'O acesso foi negado no Trakt.';

  @override
  String get traktConnectTitle => 'Conectar o Trakt';

  @override
  String traktOpenAndEnter(Object url) {
    return 'Abra $url e digite este código:';
  }

  @override
  String get traktWindowCloses => 'Esta janela fecha quando você aprovar.';

  @override
  String get traktCopyAndOpen => 'Copiar código e abrir o Trakt';

  @override
  String get traktFailed => 'Falha ao entrar no Trakt.';

  @override
  String get traktCancelled => 'Login no Trakt cancelado.';

  @override
  String get traktMismatch => 'O login no Trakt não confere. Tente de novo.';

  @override
  String get traktNotSetUp => 'O Trakt não está configurado.';

  @override
  String get traktConnectFirst => 'Primeiro conecte o Trakt.';

  @override
  String get traktBusy => 'O Trakt está ocupado. Tente daqui a pouco.';

  @override
  String get traktExpired => 'O login no Trakt expirou. Conecte de novo.';

  @override
  String traktHttp(Object code) {
    return 'O Trakt respondeu com um erro ($code).';
  }

  @override
  String get traktUnreachable =>
      'O Trakt está fora do ar agora. Tente daqui a pouco.';

  @override
  String get traktAccountLimit =>
      'Sua conta do Trakt atingiu o limite para isso. O Trakt VIP aumenta.';

  @override
  String get traktAppsLimit =>
      'Sua conta do Trakt atingiu o limite de apps conectados.';

  @override
  String get traktUnknownTitle => 'O Trakt ainda não conhece este título.';

  @override
  String get syncTooMany =>
      'Muitos pedidos agora. A sincronização tenta de novo em breve.';

  @override
  String get syncProblem =>
      'A sincronização teve um problema. Ela tenta de novo sozinha.';

  @override
  String get importTitle => 'Traga seu histórico com você';

  @override
  String get importIntro =>
      'Três passos, uns cinco minutos. O Trakt faz a importação, e o NextCue busca tudo lá.';

  @override
  String get importStep1 => 'Exporte os dados do seu app antigo';

  @override
  String get importStep1Body =>
      'A maioria dos apps deixa baixar o histórico em um arquivo. Escolha o seu abaixo para ver onde fica.';

  @override
  String get importStep2 => 'Importe o arquivo no Trakt';

  @override
  String get importStep2Body =>
      'Entre em trakt.tv, abra Settings, depois Data, e escolha seu app antigo em Import. O Trakt combina séries e filmes para você.';

  @override
  String get importOpenTrakt => 'Abrir a importação do Trakt';

  @override
  String get importStep3Sync => 'Sincronize o NextCue';

  @override
  String get importStep3Connect => 'Conecte o Trakt no NextCue';

  @override
  String get importStep3SyncBody =>
      'Volte e toque em Sincronizar agora. O NextCue junta histórico, notas e lista do Trakt com o que você já acompanha aqui. Nada é apagado.';

  @override
  String get importStep3ConnectBody =>
      'Conecte o Trakt nos Ajustes. Na primeira vez, histórico, notas e lista do Trakt se juntam ao que você já acompanha aqui. Nada é apagado.';

  @override
  String get importNote =>
      'Importações grandes podem demorar no Trakt. Se faltar algo, sincronize de novo mais tarde.';

  @override
  String get importSyncing => 'Sincronizando com o Trakt…';

  @override
  String get importGoConnect => 'Ir para Conectar o Trakt';

  @override
  String get importExportData => 'Exportar meus dados';

  @override
  String get importSaved => 'history.csv salvo';

  @override
  String get importApps => 'Apps';

  @override
  String get importData => 'Dados';

  @override
  String get importWord => 'Importar';

  @override
  String get connected => 'Conectado';

  @override
  String get importTvTime =>
      'Peça ao TV Time uma cópia dos seus dados (nos ajustes ou na página de suporte, “download my data”). Eles enviam um arquivo por e-mail.';

  @override
  String get importLetterboxd =>
      'Settings, depois Import & Export, depois Export your data.';

  @override
  String get importImdb =>
      'Suas Ratings ou Watchlist, depois o menu, depois Export.';

  @override
  String get importNetflix =>
      'Account, Profile, Viewing activity, depois Download all (no fim da página).';

  @override
  String get statEpisodeTime => 'Tempo vendo episódios';

  @override
  String get statEpisodes => 'Total de episódios vistos';

  @override
  String statAcross(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Em $n séries',
      one: 'Em $n série',
    );
    return '$_temp0';
  }

  @override
  String get statMostWatched => 'Séries mais vistas';

  @override
  String get statShowsByStatus => 'Séries por status';

  @override
  String get statAddedShows => 'Séries adicionadas';

  @override
  String get statInLibrary => 'Na sua biblioteca';

  @override
  String get statMovieTime => 'Tempo vendo filmes';

  @override
  String statOfLibrary(Object n) {
    return 'De $n na sua biblioteca';
  }

  @override
  String get statMoviesByStatus => 'Filmes por status';

  @override
  String get statNothing => 'Nada acompanhado ainda.';

  @override
  String get advertisement => 'Publicidade';

  @override
  String get sponsored => 'Patrocinado';
}
