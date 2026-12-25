// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get cancel => 'Скасувати';

  @override
  String get close => 'Закрити';

  @override
  String get save => 'Зберегти';

  @override
  String get remove => 'Вилучити';

  @override
  String get undo => 'Повернути';

  @override
  String get skip => 'Пропустити';

  @override
  String get back => 'Назад';

  @override
  String get add => 'Додати';

  @override
  String get share => 'Поділитися';

  @override
  String get reload => 'Завантажити знову';

  @override
  String get loading => 'Завантаження…';

  @override
  String get notSet => 'Не вказано';

  @override
  String get loadingFailed => 'Не вдалося завантажити.';

  @override
  String get errorTryAgain => 'Щось пішло не так. Спробуй ще раз.';

  @override
  String errorWithCode(Object code) {
    return 'Не вийшло ($code). Спробуй ще раз.';
  }

  @override
  String get unknown => 'Невідомо';

  @override
  String get show => 'Серіал';

  @override
  String get shows => 'Серіали';

  @override
  String get movie => 'Фільм';

  @override
  String get movies => 'Фільми';

  @override
  String get series => 'Серіал';

  @override
  String get explore => 'Огляд';

  @override
  String get profile => 'Профіль';

  @override
  String get settings => 'Налаштування';

  @override
  String get email => 'Ел. пошта';

  @override
  String get password => 'Пароль';

  @override
  String get username => 'Ім’я користувача';

  @override
  String get country => 'Країна';

  @override
  String get comments => 'Коментарі';

  @override
  String get privacy => 'Приватність';

  @override
  String get today => 'Сьогодні';

  @override
  String get yesterday => 'Учора';

  @override
  String get earlier => 'Раніше';

  @override
  String get justNow => 'щойно';

  @override
  String minutesAgo(Object n) {
    return '$n хв тому';
  }

  @override
  String hoursAgo(Object n) {
    return '$n год тому';
  }

  @override
  String daysAgo(Object n) {
    return '$n дн тому';
  }

  @override
  String monthsAgo(Object n) {
    return '$n міс тому';
  }

  @override
  String get nowShort => 'зараз';

  @override
  String minutesShort(Object n) {
    return '$n хв';
  }

  @override
  String hoursShort(Object n) {
    return '$n год';
  }

  @override
  String daysShort(Object n) {
    return '$n дн';
  }

  @override
  String showsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n серіалів',
      many: '$n серіалів',
      few: '$n серіали',
      one: '$n серіал',
    );
    return '$_temp0';
  }

  @override
  String moviesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n фільмів',
      many: '$n фільмів',
      few: '$n фільми',
      one: '$n фільм',
    );
    return '$_temp0';
  }

  @override
  String episodeN(Object n) {
    return 'Серія $n';
  }

  @override
  String seasonN(Object n) {
    return 'Сезон $n';
  }

  @override
  String seasonsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n сезонів',
      many: '$n сезонів',
      few: '$n сезони',
      one: '$n сезон',
    );
    return '$_temp0';
  }

  @override
  String get watching => 'Дивлюся';

  @override
  String get planToWatch => 'Хочу подивитися';

  @override
  String get completed => 'Переглянуто';

  @override
  String get stopped => 'Покинуто';

  @override
  String get notStarted => 'Не розпочато';

  @override
  String get watchLater => 'Подивитися пізніше';

  @override
  String get notAdded => 'Не додано';

  @override
  String get newEpisode => 'Нова серія';

  @override
  String get statusEnded => 'Завершено';

  @override
  String get statusContinuing => 'Триває';

  @override
  String get statusUpcoming => 'Незабаром';

  @override
  String get statusReleased => 'Вийшов';

  @override
  String get statusAnnounced => 'Анонсовано';

  @override
  String get statusInProduction => 'У виробництві';

  @override
  String get statusCancelled => 'Скасовано';

  @override
  String get genreAction => 'Бойовик';

  @override
  String get genreAdventure => 'Пригоди';

  @override
  String get genreAnimation => 'Анімація';

  @override
  String get genreAnime => 'Аніме';

  @override
  String get genreChildren => 'Дитячий';

  @override
  String get genreComedy => 'Комедія';

  @override
  String get genreCrime => 'Кримінал';

  @override
  String get genreDocumentary => 'Документальний';

  @override
  String get genreDrama => 'Драма';

  @override
  String get genreFamily => 'Сімейний';

  @override
  String get genreFantasy => 'Фентезі';

  @override
  String get genreFood => 'Кулінарія';

  @override
  String get genreGameShow => 'Телегра';

  @override
  String get genreHistory => 'Історичний';

  @override
  String get genreHorror => 'Жахи';

  @override
  String get genreMartialArts => 'Бойові мистецтва';

  @override
  String get genreMiniSeries => 'Мінісеріал';

  @override
  String get genreMusic => 'Музика';

  @override
  String get genreMusical => 'Мюзикл';

  @override
  String get genreMystery => 'Детектив';

  @override
  String get genreNews => 'Новини';

  @override
  String get genrePsychological => 'Психологічний';

  @override
  String get genreReality => 'Реаліті-шоу';

  @override
  String get genreRomance => 'Романтика';

  @override
  String get genreSciFi => 'Фантастика';

  @override
  String get genreSliceOfLife => 'Повсякденність';

  @override
  String get genreSoap => 'Мильна опера';

  @override
  String get genreSport => 'Спорт';

  @override
  String get genreSupernatural => 'Надприродне';

  @override
  String get genreSuspense => 'Саспенс';

  @override
  String get genreTalkShow => 'Ток-шоу';

  @override
  String get genreThriller => 'Трилер';

  @override
  String get genreTravel => 'Подорожі';

  @override
  String get genreWar => 'Воєнний';

  @override
  String get genreWestern => 'Вестерн';

  @override
  String get introTitle1a => 'Стеж розумніше.';

  @override
  String get introTitle1b => 'Знай, що далі.';

  @override
  String get introBody1 =>
      'NextCue — це дім для твоїх серіалів і фільмів. Ти завжди точно знаєш, яка серія наступна.';

  @override
  String get introTitle2a => 'Змахни. Переглянуто.';

  @override
  String get introTitle2b => 'Готово.';

  @override
  String get introBody2 =>
      'Один змах позначає серію переглянутою, змах назад скасовує це. Бути в курсі ще ніколи не було так швидко.';

  @override
  String get introTitle3a => 'Не можеш вибрати?';

  @override
  String get introTitle3b => 'Крути колесо.';

  @override
  String get introBody3 =>
      'Нехай колесо або монетка вибере з твого списку, що дивитися ввечері. Дивись, а не шукай.';

  @override
  String get introTitle4a => 'Твоя полиця.';

  @override
  String get introTitle4b => 'Твоя статистика.';

  @override
  String get introBody4 =>
      'Переглянуті назви стають на колекційну полицю, а кожна серія доповнює твою особисту статистику й графіки.';

  @override
  String get introContinue => 'Далі';

  @override
  String get introJoin => 'Приєднатися';

  @override
  String introLegal(Object terms, Object privacy) {
    return 'Продовжуючи, ти приймаєш документи: $terms і $privacy.';
  }

  @override
  String get introTerms => 'Умови користування';

  @override
  String get introPrivacy => 'Політика приватності';

  @override
  String get tagline => 'Стеж за кожним серіалом. Нічого не пропусти.';

  @override
  String get displayName => 'Ім’я для показу';

  @override
  String get logIn => 'Увійти';

  @override
  String get register => 'Зареєструватися';

  @override
  String get createAccount => 'Створити акаунт';

  @override
  String get continueWithApple => 'Продовжити з Apple';

  @override
  String get continueWithGoogle => 'Продовжити з Google';

  @override
  String get forgotPassword => 'Не пам’ятаєш пароль?';

  @override
  String get enterEmailFirst => 'Введи вище свою ел. пошту й торкнися ще раз.';

  @override
  String resetLinkSent(Object email) {
    return 'Якщо для $email є акаунт, посилання для зміни пароля вже в дорозі.';
  }

  @override
  String get haveAccount => 'Уже є акаунт?';

  @override
  String get noAccount => 'Ще немає акаунта?';

  @override
  String get tryDemo => 'Спробувати демо';

  @override
  String get tryDemoHint => 'Готовий акаунт із серіалами для знайомства';

  @override
  String get hidePassword => 'Сховати пароль';

  @override
  String get showPassword => 'Показати пароль';

  @override
  String get ruleLength => 'Щонайменше 8 символів';

  @override
  String get ruleUpper => 'Велика літера';

  @override
  String get ruleLower => 'Мала літера';

  @override
  String get ruleNumber => 'Цифра';

  @override
  String get ruleNoName => 'Жодної частини твого імені чи ел. пошти';

  @override
  String passwordNeeds(Object rules) {
    return 'Пароль має містити: $rules.';
  }

  @override
  String get authNeedsOnline => 'Для цього потрібен онлайн-акаунт.';

  @override
  String get authCancelled => 'Вхід скасовано.';

  @override
  String get authInvalidEmail => 'Введи правильну адресу ел. пошти.';

  @override
  String get authShortPassword => 'Пароль має містити щонайменше 6 символів.';

  @override
  String get authEmailTaken => 'Акаунт із цією ел. поштою вже існує.';

  @override
  String get authNoAccount =>
      'Для цієї ел. пошти немає акаунта, спершу зареєструйся.';

  @override
  String get authWrongPassword => 'Неправильний пароль.';

  @override
  String get authNotSignedIn => 'Вхід не виконано.';

  @override
  String get authGoogleFailed =>
      'Не вдалося увійти через Google. Спробуй ще раз.';

  @override
  String get authNotAllowedHere => 'З цієї адреси увійти не можна.';

  @override
  String get authWeakPassword => 'Цей пароль надто слабкий.';

  @override
  String get authLinkUsed =>
      'Термін дії посилання минув або його вже використано. Попроси новий лист.';

  @override
  String get authLoginAgain =>
      'Заради безпеки вийди, увійди знову й спробуй ще раз.';

  @override
  String get authEmailSentRecently =>
      'Лист щойно надіслано. Перевір скриньку або зачекай хвилину.';

  @override
  String get authWrongLogin => 'Неправильна ел. пошта або пароль.';

  @override
  String get authDisabled => 'Цей акаунт вимкнено.';

  @override
  String get authTooManyTries =>
      'Забагато спроб. Зачекай трохи й спробуй ще раз.';

  @override
  String get authNoConnection =>
      'Немає з’єднання. Перевір мережу й спробуй ще раз.';

  @override
  String get authMethodOff => 'Цей спосіб входу ще не ввімкнено в застосунку.';

  @override
  String get authUsePassword =>
      'Ця ел. пошта вже має акаунт. Увійди з паролем.';

  @override
  String get authAllowPopups =>
      'Дозволь спливні вікна для цього сайту й спробуй ще раз.';

  @override
  String get authEmailConfirmed =>
      'Ел. пошту підтверджено. Увійди, щоб продовжити.';

  @override
  String get authNameLength => 'Ім’я має містити від 1 до 40 символів.';

  @override
  String get authSessionExpired => 'Сеанс завершився. Увійди знову.';

  @override
  String get emailNotSent => 'Не вдалося надіслати лист. Спробуй ще раз.';

  @override
  String get codeNotSent => 'Не вдалося надіслати код.';

  @override
  String get codeNotChecked => 'Не вдалося перевірити код. Спробуй ще раз.';

  @override
  String codeWait(Object seconds) {
    return 'Зачекай $seconds с, перш ніж просити новий код.';
  }

  @override
  String get codeTooManyToday => 'Сьогодні вже забагато кодів. Спробуй завтра.';

  @override
  String get codeAskFirst => 'Спершу попроси новий код.';

  @override
  String get codeExpiredAsk => 'Термін дії коду минув. Попроси новий.';

  @override
  String get codeTooManyTries =>
      'Забагато неправильних спроб. Попроси новий код.';

  @override
  String codeWrong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Код неправильний. Залишилося $n спроб.',
      many: 'Код неправильний. Залишилося $n спроб.',
      few: 'Код неправильний. Залишилося $n спроби.',
      one: 'Код неправильний. Залишилася $n спроба.',
    );
    return '$_temp0';
  }

  @override
  String get verifyTitle => 'Підтвердь ел. пошту';

  @override
  String get verifySixDigits => 'Введи всі 6 цифр коду.';

  @override
  String get verifyYourAddress => 'твою адресу';

  @override
  String verifyCodeResent(Object email) {
    return 'Новий код надіслано на $email.';
  }

  @override
  String verifyLinkResent(Object email, Object button) {
    return 'Посилання для підтвердження надіслано на $email. Відкрий його, а потім торкнися «$button».';
  }

  @override
  String verifyLinkIntro(Object email) {
    return 'Ми надіслали посилання для підтвердження на $email. Відкрий його на цьому пристрої й повернися сюди. Якщо не бачиш, перевір спам.';
  }

  @override
  String verifyCodeIntro(Object email) {
    return 'Ми надіслали 6-значний код на $email. Введи його нижче. Якщо не бачиш, перевір спам.';
  }

  @override
  String get verifyOpenedLink => 'Посилання відкрито';

  @override
  String get verifyNotYet =>
      'Ще не підтверджено. Спершу відкрий посилання з листа.';

  @override
  String get confirm => 'Підтвердити';

  @override
  String verifySendAgainIn(Object seconds) {
    return 'Надіслати знову через $seconds с';
  }

  @override
  String get verifySendAgain => 'Надіслати лист ще раз';

  @override
  String get verifyOtherAccount => 'Інший акаунт';

  @override
  String get watchList => 'Список';

  @override
  String get upcoming => 'Незабаром';

  @override
  String get watchlistEmpty => 'Твій список порожній!';

  @override
  String get watchlistEmptyHint => 'Додай серіали, які хочеш подивитися.';

  @override
  String get browseAllShows => 'Усі серіали';

  @override
  String get browseAllMovies => 'Усі фільми';

  @override
  String get continueWatching => 'Дивитися далі';

  @override
  String get staleShows => 'Давно не дивилися';

  @override
  String get allFiltered => 'Фільтр усе приховав';

  @override
  String get allFilteredHint =>
      'Зміни фільтр каналів у Налаштування > Незабаром.';

  @override
  String get filterNetworks => 'Фільтр каналів';

  @override
  String get nothingUpcoming => 'Поки нічого нового!';

  @override
  String get nothingUpcomingHint =>
      'Тут з’являться серії серіалів, за якими ти стежиш.';

  @override
  String get thisWeek => 'Цього тижня';

  @override
  String get later => 'Пізніше';

  @override
  String get scrollUpForHistory =>
      'Прокрути вгору, щоб побачити недавні перегляди';

  @override
  String get nothingAiring => 'Цього дня нічого не виходить.';

  @override
  String caughtUpCount(Object n) {
    return 'Усе переглянуто ($n)';
  }

  @override
  String get allCaughtUp => 'Усе переглянуто';

  @override
  String unwatchedSnack(Object title, Object episode) {
    return '$title $episode: позначено непереглянутим';
  }

  @override
  String watchedSnack(Object title, Object episode) {
    return '$title $episode: позначено переглянутим';
  }

  @override
  String get latest => 'Найновіше';

  @override
  String get days => 'Днів';

  @override
  String get unwatch => 'Не переглянуто';

  @override
  String get upcomingMoviesEmpty => 'Немає фільмів, що скоро вийдуть!';

  @override
  String get upcomingMoviesHint => 'Додай фільми, які хочеш подивитися.';

  @override
  String get watchNext => 'Далі';

  @override
  String get watchHistory => 'Історія переглядів';

  @override
  String get historyEmpty =>
      'Ще нічого не переглянуто.\nТут з’являться позначені серії, щоб можна було виправити помилки.';

  @override
  String historyLast(Object n) {
    return 'Останні серії: $n';
  }

  @override
  String get historyAll => 'Це все, що ти переглянув(-ла)';

  @override
  String historySeeAll(Object n) {
    return 'Уся історія ($n)';
  }

  @override
  String watchedAgo(Object ago) {
    return 'Переглянуто $ago';
  }

  @override
  String get markNotWatched => 'Позначити непереглянутим';

  @override
  String get markedNotWatched => 'Позначено непереглянутим';

  @override
  String markEpisodeWatched(Object episode) {
    return 'Позначити $episode переглянутою';
  }

  @override
  String get unwatchLast => 'Скасувати останню серію';

  @override
  String markAllWatched(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Позначити всі $n серій переглянутими',
      many: 'Позначити всі $n серій переглянутими',
      few: 'Позначити всі $n серії переглянутими',
      one: 'Позначити $n серію переглянутою',
    );
    return '$_temp0';
  }

  @override
  String get clearHistoryOfTitle => 'Очистити історію цієї назви';

  @override
  String get addFavourite => 'Додати до улюблених';

  @override
  String get removeFavourite => 'Вилучити з улюблених';

  @override
  String shelfFull(Object n) {
    return 'Полиця улюблених заповнена ($n). Спершу зніми щось.';
  }

  @override
  String get openDetails => 'Відкрити деталі';

  @override
  String get removeFromLists => 'Вилучити з моїх списків';

  @override
  String episodesOf(Object watched, Object total) {
    return '$watched з $total серій';
  }

  @override
  String episodesWatchedOf(Object watched, Object total) {
    return 'Переглянуто серій: $watched з $total';
  }

  @override
  String get status => 'Стан';

  @override
  String removedFromLists(Object title) {
    return '$title: вилучено з твоїх списків';
  }

  @override
  String addedToPlan(Object title) {
    return '$title: додано до «Хочу подивитися»';
  }

  @override
  String get removeShowQ => 'Вилучити цей серіал?';

  @override
  String get removeMovieQ => 'Вилучити цей фільм?';

  @override
  String removeManyQ(Object titles) {
    return 'Вилучити $titles?';
  }

  @override
  String removeSure(Object titles) {
    return 'Справді вилучити $titles з твоєї бібліотеки?';
  }

  @override
  String removeKeepQ(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Переглянуто $n серій.',
      many: 'Переглянуто $n серій.',
      few: 'Переглянуто $n серії.',
      one: 'Переглянуто $n серію.',
    );
    return '$_temp0 Залишити їх в історії та статистиці чи теж видалити?';
  }

  @override
  String get keepHistory => 'Залишити історію';

  @override
  String get deleteEpisodes => 'Видалити серії';

  @override
  String removedTitles(Object titles) {
    return 'Вилучено: $titles';
  }

  @override
  String removedTitlesHistory(Object titles) {
    return 'Вилучено разом із переглянутими серіями: $titles';
  }

  @override
  String get upNext => 'Далі';

  @override
  String episodeMarkedWatched(Object episode) {
    return '$episode: позначено переглянутою';
  }

  @override
  String get markWatched => 'Позначити переглянутим';

  @override
  String get markedWatched => 'Позначено переглянутим';

  @override
  String get watchedRewind => 'Переглянуто. Не забудь перемотати.';

  @override
  String get tape => 'Касета';

  @override
  String get tapeHint => 'Торкнися двічі, щоб розглянути';

  @override
  String get tapeTurnHint => 'Касета. Потягни вбік, щоб повернути.';

  @override
  String get tapeTurned => 'Повернуто';

  @override
  String get tapeFront => 'Передня обкладинка';

  @override
  String get tapeSpine => 'Корінець';

  @override
  String get tapeOpenSide => 'Відкритий бік, наліпка касети';

  @override
  String get tapeBack => 'Задня обкладинка';

  @override
  String tapeDegrees(Object n) {
    return '$n градусів';
  }

  @override
  String tapeNext(Object episode) {
    return 'далі $episode';
  }

  @override
  String get favourites => 'Улюблені';

  @override
  String get favouritesEmpty =>
      'Торкнися серця біля серіалу чи фільму, щоб поставити його касету на полицю.';

  @override
  String get about => 'Інфо';

  @override
  String get episodes => 'Серії';

  @override
  String get more => 'Ще';

  @override
  String get startWatching => 'Почати дивитися';

  @override
  String get customize => 'Налаштувати вигляд';

  @override
  String get takeOffShelf => 'Зняти з полиці';

  @override
  String get addToShelf => 'На полицю улюблених';

  @override
  String get stopWatching => 'Більше не дивитися';

  @override
  String get removeShow => 'Вилучити серіал';

  @override
  String get removeMovie => 'Вилучити фільм';

  @override
  String shareTitle(Object title) {
    return '$title — стежу в NextCue';
  }

  @override
  String get copied => 'Скопійовано';

  @override
  String get changePoster => 'Змінити постер';

  @override
  String get changeBanner => 'Змінити банер';

  @override
  String get cast => 'Актори';

  @override
  String get peopleAlsoWatched => 'Також дивилися';

  @override
  String get whereToWatch => 'Де подивитися';

  @override
  String get lookingUp => 'Шукаємо…';

  @override
  String get offersFailed => 'Зараз не вдається перевірити. Спробуй пізніше.';

  @override
  String notOnJustWatch(Object country) {
    return 'Немає на JustWatch для країни: $country';
  }

  @override
  String get dataFromJustWatch => 'Дані з JustWatch';

  @override
  String get offerStream => 'Стрим';

  @override
  String get offerFree => 'Безкоштовно';

  @override
  String get offerRent => 'Оренда';

  @override
  String get offerBuy => 'Купити';

  @override
  String get offerYours => 'Твій';

  @override
  String get offerYourService => 'твій сервіс';

  @override
  String get askInterestShow => 'Що тебе найбільше цікавить у цьому серіалі?';

  @override
  String get askInterestMovie => 'Що тебе найбільше цікавить у цьому фільмі?';

  @override
  String get pickAny => 'Вибери будь-що';

  @override
  String get interestCast => 'Актори';

  @override
  String get interestPremise => 'Задум';

  @override
  String get interestCreators => 'Автори';

  @override
  String get interestNetwork => 'Канал/платформа';

  @override
  String get interestStudio => 'Студія';

  @override
  String get interestFranchise => 'Франшиза або всесвіт';

  @override
  String get interestReviews => 'Рецензії';

  @override
  String get interestFriend => 'Порада друзів';

  @override
  String get askRecommend => 'Чи порадиш іншим?';

  @override
  String get yes => 'Так';

  @override
  String get maybe => 'Можливо';

  @override
  String get no => 'Ні';

  @override
  String get showInfo => 'Про серіал';

  @override
  String get movieInfo => 'Про фільм';

  @override
  String addedByShow(Object n) {
    return 'Цей серіал додало $n людей';
  }

  @override
  String addedByMovie(Object n) {
    return 'Цей фільм додало $n людей';
  }

  @override
  String traktRating(Object rating, Object votes) {
    return 'Оцінка на Trakt: $rating з 10, голосів: $votes';
  }

  @override
  String get continueTracking => 'Стежити далі';

  @override
  String get allEpisodes => 'Усі серії';

  @override
  String markedUnwatchedX(Object what) {
    return '$what: позначено непереглянутим';
  }

  @override
  String markedWatchedX(Object what) {
    return '$what: позначено переглянутим';
  }

  @override
  String get whereWatched => 'Де це було?';

  @override
  String get whereTheater => 'Кінотеатр';

  @override
  String get whereOther => 'Інше';

  @override
  String get whereUnofficial => 'Неофіційно';

  @override
  String get rateShow => 'Оціни цей серіал';

  @override
  String get rateMovie => 'Оціни цей фільм';

  @override
  String get showRating => 'Оцінка серіалу';

  @override
  String get movieRating => 'Оцінка фільму';

  @override
  String get noArtwork => 'Інших зображень немає.';

  @override
  String get posterUpdated => 'Постер змінено';

  @override
  String get bannerUpdated => 'Банер змінено';

  @override
  String get selected => 'Вибрано';

  @override
  String get spoilersAhead => 'Обережно, спойлери';

  @override
  String get spoilersBody =>
      'Цю серію ще не позначено переглянутою, а в обговоренні йдеться про все, що в ній стається.\n\nСпершу познач її переглянутою або зазирни на власний ризик.';

  @override
  String get notYet => 'Ще ні';

  @override
  String get peekAnyway => 'Усе одно зазирнути';

  @override
  String get markAsWatched => 'Позначити переглянутою';

  @override
  String get watched => 'Переглянуто';

  @override
  String get notWatched => 'Не переглянуто';

  @override
  String get markToRate =>
      'Познач серію переглянутою, щоб оцінити її, відреагувати й вибрати улюбленця.';

  @override
  String get watchedOn => 'Переглянуто на';

  @override
  String get devicePhone => 'Телефон';

  @override
  String get deviceTablet => 'Планшет';

  @override
  String get deviceLaptop => 'Ноутбук';

  @override
  String get rateBad => 'Погано';

  @override
  String get rateOk => 'OK';

  @override
  String get rateGood => 'Добре';

  @override
  String get rateGreat => 'Чудово';

  @override
  String get rateWow => 'Вау';

  @override
  String get rateEpisode => 'Оціни цю серію';

  @override
  String get episodeRating => 'Оцінка серії';

  @override
  String get rating => 'Оцінка';

  @override
  String get notRated => 'без оцінки';

  @override
  String starsOf(Object n) {
    return '$n з 5 зірок';
  }

  @override
  String get howFeel => 'Які враження?';

  @override
  String get feelShocked => 'Шок';

  @override
  String get feelFrustrated => 'Досада';

  @override
  String get feelSad => 'Сум';

  @override
  String get feelReflective => 'Роздуми';

  @override
  String get feelTouched => 'Зворушення';

  @override
  String get feelAmused => 'Веселощі';

  @override
  String get feelScared => 'Страх';

  @override
  String get feelBored => 'Нудьга';

  @override
  String get feelUnderstood => 'Розуміння';

  @override
  String get feelThrilled => 'Захват';

  @override
  String get feelConfused => 'Подив';

  @override
  String get feelTense => 'Напруга';

  @override
  String get favoriteQ => 'Хто твій улюбленець?';

  @override
  String get episodeInfo => 'Про серію';

  @override
  String get noSynopsis => 'Опису ще немає.';

  @override
  String get pullForDiscussion => 'Потягни вгору до обговорення';

  @override
  String get discussionLocked => 'Обговорення закрите';

  @override
  String get discussionLockedHint => 'Спершу додивися серію, тут спойлери.';

  @override
  String get unlockDiscussion => 'Відкрити обговорення';

  @override
  String get discussion => 'Обговорення';

  @override
  String get write => 'Написати';

  @override
  String get commentsFailed =>
      'Не вдалося завантажити коментарі. Спробуй пізніше.';

  @override
  String get noEpisodeComments => 'До цієї серії ще немає коментарів.';

  @override
  String get commentMinWords => 'Напиши щонайменше 5 слів.';

  @override
  String get commentDemo =>
      'Щоб коментувати, потрібен власний акаунт. Демо-акаунт лише для знайомства.';

  @override
  String get commentConnectTitle => 'Підключи Trakt, щоб долучитися';

  @override
  String get commentConnectBody =>
      'Коментарі, відповіді й уподобання публікуються через твій акаунт Trakt. Підключи його один раз у Налаштуваннях.';

  @override
  String get notNow => 'Не зараз';

  @override
  String get openSettings => 'Відкрити Налаштування';

  @override
  String get postFailed => 'Не вдалося опублікувати. Спробуй ще раз.';

  @override
  String get addComment => 'Додати коментар';

  @override
  String replyTo(Object user) {
    return 'Відповідь для $user';
  }

  @override
  String get commentRules =>
      'З’явиться на Trakt, англійською. Щонайменше 5 слів.';

  @override
  String get commentHint => 'Що думаєш?';

  @override
  String commentReview(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n слів',
      many: '$n слів',
      few: '$n слова',
      one: '$n слово',
    );
    return '$_temp0: Trakt опублікує це як рецензію.';
  }

  @override
  String get containsSpoilers => 'Містить спойлери';

  @override
  String get containsSpoilersHint => 'Інші побачать його лише після дотику.';

  @override
  String get posting => 'Публікуємо…';

  @override
  String get post => 'Опублікувати';

  @override
  String get fromTrakt => 'з Trakt';

  @override
  String get writeComment => 'Написати коментар';

  @override
  String get sortBy => 'Сортувати';

  @override
  String get popular => 'Популярні';

  @override
  String get newest => 'Найновіші';

  @override
  String get noComments => 'Коментарів ще немає.';

  @override
  String get spoilerTap => 'Спойлер · торкнися, щоб показати';

  @override
  String get review => 'Рецензія';

  @override
  String ratedOf(Object n) {
    return 'оцінка $n/10';
  }

  @override
  String get like => 'Подобається';

  @override
  String get unlike => 'Більше не подобається';

  @override
  String get reply => 'Відповісти';

  @override
  String get repliesFailed => 'Не вдалося завантажити відповіді.';

  @override
  String repliesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n відповідей',
      many: '$n відповідей',
      few: '$n відповіді',
      one: '$n відповідь',
    );
    return '$_temp0';
  }

  @override
  String get traktUser => 'Користувач Trakt';

  @override
  String get feed => 'Стрічка';

  @override
  String get discover => 'Відкрий';

  @override
  String get activity => 'Активність';

  @override
  String get search => 'Пошук';

  @override
  String get searchShowsMovies => 'Пошук серіалів і фільмів';

  @override
  String get showsAndMovies => 'Серіали й фільми';

  @override
  String get users => 'Користувачі';

  @override
  String get groups => 'Групи';

  @override
  String get keepTyping => 'Пиши далі…';

  @override
  String get sorry => 'На жаль!';

  @override
  String noMatchesFor(Object query) {
    return 'Нічого не знайдено за запитом «$query»';
  }

  @override
  String get noMatches => 'Нічого не знайдено';

  @override
  String get trendingFallback => 'Популярне на NextCue цього тижня.';

  @override
  String get tasteProfile => 'Твій смак';

  @override
  String get tastePersonalise => 'Налаштуй поради під себе';

  @override
  String get tasteIn30s => 'Розкажи за 30 секунд, що тобі подобається';

  @override
  String favouritesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n улюблених',
      many: '$n улюблених',
      few: '$n улюблені',
      one: '$n улюблений',
    );
    return '$_temp0';
  }

  @override
  String get topShowsForYou => 'Найкращі серіали для тебе';

  @override
  String get moviesForYou => 'Фільми для тебе';

  @override
  String get mostAnticipated => 'Найочікуваніші серіали';

  @override
  String get trendingMovies => 'Популярні фільми';

  @override
  String get decideForMe => 'Не можеш вибрати? Виберемо ми';

  @override
  String decideCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Вибрати один із твоїх $n серіалів',
      many: 'Вибрати один із твоїх $n серіалів',
      few: 'Вибрати один із твоїх $n серіалів',
      one: 'Вибрати твій $n серіал',
    );
    return '$_temp0';
  }

  @override
  String get decideNeedsTwo => 'Додай до списку щонайменше 2 серіали';

  @override
  String watchedByCount(Object n) {
    return 'Переглянуло $n людей';
  }

  @override
  String get browse => 'Каталог';

  @override
  String get tvShows => 'Серіали';

  @override
  String get browseFailed => 'Не вдалося завантажити назви.';

  @override
  String get browseEmpty => 'Зараз тут нічого немає.';

  @override
  String get decide => 'Вибір';

  @override
  String get decideEmpty => 'Додай до списку\nщонайменше 2 серіали.';

  @override
  String get flipAgain => 'Кинути ще раз';

  @override
  String get spinAgain => 'Крутити ще раз';

  @override
  String get rollAgain => 'Тягнути ще раз';

  @override
  String get pickIs => 'І це…';

  @override
  String get spinning => 'Крутиться…';

  @override
  String get flickWheel => 'Штовхни колесо або торкнися «Крутити»';

  @override
  String get spin => 'Крутити';

  @override
  String showsInDrum(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n серіалів у барабані',
      many: '$n серіалів у барабані',
      few: '$n серіали в барабані',
      one: '$n серіал у барабані',
    );
    return '$_temp0';
  }

  @override
  String get rolling => 'Тягнемо…';

  @override
  String get roll => 'Тягнути';

  @override
  String get flipping => 'Кидаємо…';

  @override
  String get flip => 'Кинути монетку';

  @override
  String get tonightWatching => 'Сьогодні ввечері дивишся';

  @override
  String get collection => 'Колекція';

  @override
  String get noTapes => 'Касет ще немає';

  @override
  String get noTapesHint =>
      'Стеж за серіалами й фільмами, щоб заповнити полиці.';

  @override
  String tapesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n касет',
      many: '$n касет',
      few: '$n касети',
      one: '$n касета',
    );
    return '$_temp0';
  }

  @override
  String shelfRange(Object from, Object to, Object total) {
    return '$from–$to з $total';
  }

  @override
  String selectedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Вибрано $n',
      many: 'Вибрано $n',
      few: 'Вибрано $n',
      one: 'Вибрано $n',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Скасувати вибір';

  @override
  String get listView => 'Список';

  @override
  String get tileView => 'Плитка';

  @override
  String get noShowsYet => 'Серіалів ще немає';

  @override
  String get noMoviesYet => 'Фільмів ще немає';

  @override
  String get addShowsHint => 'Додай серіали з Огляду, і вони з’являться тут.';

  @override
  String get addMoviesHint => 'Додай фільми з Огляду, і вони з’являться тут.';

  @override
  String removeTitles(Object titles) {
    return 'Вилучити $titles';
  }

  @override
  String get selectForRemoval => 'Вибрати для вилучення';

  @override
  String watchedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n переглянутих',
      many: '$n переглянутих',
      few: '$n переглянуті',
      one: '$n переглянута',
    );
    return '$_temp0';
  }

  @override
  String get next => 'Далі';

  @override
  String get showMyPicks => 'Показати мої поради';

  @override
  String get quizGenresTitle => 'Що тобі подобається дивитися?';

  @override
  String get quizGenresHint =>
      'Вибирай скільки завгодно. Так NextCue знає, що радити.';

  @override
  String get quizPlenty => 'Цього цілком досить. Ми вже знаємо твій смак.';

  @override
  String get quizTap => 'Торкнися назви, і ми запропонуємо схожі.';

  @override
  String quizProgress(Object percent) {
    return 'Профіль смаку: $percent%. Продовжуй або заверши будь-коли.';
  }

  @override
  String get quizTitlesTitle => 'Вибери кілька улюблених';

  @override
  String get quizTitlesHint =>
      'Торкнися серіалів і фільмів, які тобі сподобалися.';

  @override
  String get quizThreeBest => 'Найкраще три або більше.';

  @override
  String quizPicked(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Вибрано $n.',
      many: 'Вибрано $n.',
      few: 'Вибрано $n.',
      one: 'Вибрано $n.',
    );
    return '$_temp0';
  }

  @override
  String likeTitle(Object title) {
    return 'Схоже на $title';
  }

  @override
  String get tasteIntro =>
      'NextCue вчиться з того, що ти любиш, оцінюєш і дивишся. Уточни це тут; поради в Огляді зміняться одразу.';

  @override
  String get tasteWeThink => 'Що тобі, на нашу думку, подобається';

  @override
  String get tasteGenres => 'Твої жанри';

  @override
  String get tasteLoved => 'Улюблені назви';

  @override
  String get tasteLovedEmpty => 'Додай улюблені назви, і ми знайдемо схожі.';

  @override
  String get tasteNotForYou => 'Не для тебе';

  @override
  String get tasteNotForYouEmpty =>
      'Назви звідси та схожі на них показуються рідше.';

  @override
  String get tasteAlso => 'Також враховуємо';

  @override
  String tasteSourceRated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n назв з оцінкою 8 або вище',
      many: '$n назв з оцінкою 8 або вище',
      few: '$n назви з оцінкою 8 або вище',
      one: '$n назва з оцінкою 8 або вище',
    );
    return '$_temp0';
  }

  @override
  String get tasteSourceWatched => 'Серіали, які ти дивишся найчастіше';

  @override
  String get tasteSourceTrakt => 'Особисті поради Trakt, якщо він підключений';

  @override
  String get tasteStart => 'Для початку вибери нижче кілька жанрів або назв.';

  @override
  String tasteLess(Object genres) {
    return 'Менше до душі: $genres';
  }

  @override
  String removeTitle(Object title) {
    return 'Вилучити $title';
  }

  @override
  String get tasteAddLoved => 'Серіал або фільм, який ти любиш';

  @override
  String get tasteAddNot => 'Серіал або фільм не для тебе';

  @override
  String get guest => 'Гість';

  @override
  String get tvTime => 'Час серіалів';

  @override
  String get episodesWatched => 'Переглянуті серії';

  @override
  String get movieTime => 'Час фільмів';

  @override
  String get moviesWatched => 'Переглянуті фільми';

  @override
  String get favouritesShelf => 'Полиця улюблених';

  @override
  String get stats => 'Статистика';

  @override
  String get trackShowsHint => 'Стеж за серіалами, і вони з’являться тут';

  @override
  String get trackMoviesHint => 'Стеж за фільмами, і вони з’являться тут';

  @override
  String get edit => 'Змінити';

  @override
  String get inviteText => 'Стеж за серіалами разом зі мною в NextCue!';

  @override
  String get inviteCopied => 'Запрошення скопійовано';

  @override
  String get helpCenter => 'Довідка';

  @override
  String get helpText =>
      '• Торкнися позначки біля серії, щоб позначити її переглянутою.\n• Утримуй серіал або фільм, щоб побачити швидкі дії.\n• Потягни список униз, щоб побачити історію й виправити помилки.\n• Кнопка + в Огляді додає назву до «Хочу подивитися».';

  @override
  String get helpCredit => 'Дані надає TheTVDB.';

  @override
  String get gotIt => 'Зрозуміло';

  @override
  String get following => 'Стежиш';

  @override
  String get followers => 'Читачі';

  @override
  String get months => 'Місяці';

  @override
  String get daysAmount => 'Днів';

  @override
  String get hours => 'Години';

  @override
  String get searchFollowing => 'Пошук серед тих, за ким стежиш';

  @override
  String get peopleYouFollow => 'Люди, за якими ти стежиш';

  @override
  String get followsYou => 'Стежить за тобою';

  @override
  String get follow => 'Стежити';

  @override
  String get notifications => 'Сповіщення';

  @override
  String get editProfile => 'Редагувати профіль';

  @override
  String get female => 'Жінка';

  @override
  String get male => 'Чоловік';

  @override
  String get nonBinary => 'Небінарна особа';

  @override
  String get otherGender => 'Інше';

  @override
  String get preferNotToSay => 'Не вказувати';

  @override
  String get birthYear => 'Рік народження';

  @override
  String get gender => 'Стать';

  @override
  String get personalInfo => 'Особисті дані';

  @override
  String get onlyYouSee => 'Їх бачиш лише ти.';

  @override
  String get saving => 'Зберігаємо…';

  @override
  String get removing => 'Вилучаємо…';

  @override
  String get coverUpdated => 'Обкладинку змінено';

  @override
  String get demoReadOnly => 'Демо-профіль не можна змінити.';

  @override
  String get demoReadOnlyHint =>
      'Створи безкоштовний акаунт, щоб мати власне фото й обкладинку.';

  @override
  String get coverPhoto => 'Обкладинка профілю';

  @override
  String get coverSet => 'Зображення однієї з твоїх назв';

  @override
  String get coverHint => 'Вибери зображення зі своїх серіалів і фільмів';

  @override
  String get searchCountries => 'Пошук країн';

  @override
  String get chooseTitle => 'Вибери назву';

  @override
  String get coverNeedsTitles =>
      'Спершу додай серіали або фільми: обкладинки беруться з їхніх зображень.';

  @override
  String get noTvdbArtwork => 'TVDB ще не має зображень для цієї назви.';

  @override
  String artworkN(Object n) {
    return 'Зображення $n';
  }

  @override
  String get profilePhoto => 'Фото профілю';

  @override
  String get yourPhoto => 'Твоє фото';

  @override
  String get changePicture => 'Змінити фото профілю';

  @override
  String get photoHintWeb => 'Вибери файл, перетягни його або встав (Ctrl+V)';

  @override
  String get photoHintPhone => 'Вибери зі своїх фото';

  @override
  String get pictureUpdated => 'Фото профілю змінено';

  @override
  String get photosFailed => 'Не вдалося відкрити твої фото.';

  @override
  String get checkingPicture => 'Перевіряємо твоє зображення…';

  @override
  String get pictureRules =>
      'Підійде будь-яке зображення: ти, твій улюбленець, персонаж, постер. Заборонено: оголеність, сексуальний або шокуючий вміст, самоушкодження, ненависть і екстремістські символи.';

  @override
  String get pictureChecked =>
      'Кожне зображення автоматично перевіряє Cloudflare, перш ніж воно з’явиться. Cloudflare його не зберігає.';

  @override
  String get pictureRefused => 'Зображення не прийнято';

  @override
  String get pictureRefusedNotice =>
      'Автоматична перевірка не ідеальна. Якщо гадаєш, що вона помилилася, може подивитися людина.';

  @override
  String get askForReview => 'Попросити ручну перевірку';

  @override
  String get sendingForReview => 'Надсилаємо на перевірку…';

  @override
  String get sentForReview => 'Надіслано на перевірку';

  @override
  String get sentForReviewBody =>
      'Надіслано на перевірку. Якщо зображення схвалять, воно стане фото профілю; результат побачиш у рядку «Фото профілю».';

  @override
  String get reviewPending =>
      'Твоє останнє зображення чекає на ручну перевірку.';

  @override
  String get reviewRejected =>
      'Твоє зображення перевірила людина й не схвалила.';

  @override
  String get dropPicture =>
      'Перетягни сюди зображення\nабо встав його через Ctrl+V';

  @override
  String get noFilePicker =>
      'Цей браузер не може відкрити вибір файлів. Перетягни сюди зображення або встав його через Ctrl+V.';

  @override
  String get chooseAnother => 'Вибрати інше';

  @override
  String get chooseFile => 'Вибрати файл';

  @override
  String get refusedSexual =>
      'Це зображення здається надто відвертим або сексуальним.';

  @override
  String get refusedGore => 'Це зображення здається шокуючим або кривавим.';

  @override
  String get refusedHate =>
      'Схоже, на цьому зображенні екстремістський символ.';

  @override
  String get refusedOther =>
      'Це зображення не можна використати як фото профілю.';

  @override
  String get pictureUnreadable =>
      'Цей файл не є зображенням, яке ми можемо прочитати.';

  @override
  String get pictureTooLarge => 'Це зображення завелике.';

  @override
  String get pictureTooMany => 'Забагато нових зображень. Спробуй завтра.';

  @override
  String get pictureCheckDown =>
      'Зараз не вдається перевірити зображення. Спробуй пізніше.';

  @override
  String get pictureGone =>
      'Це зображення вже недоступне. Завантаж його знову.';

  @override
  String get profileNeedsOnline =>
      'Щоб змінювати профіль, потрібен онлайн-акаунт.';

  @override
  String get nextCueUnreachable => 'NextCue недоступний. Перевір з’єднання.';

  @override
  String get account => 'Акаунт';

  @override
  String get app => 'Застосунок';

  @override
  String get identification => 'Ідентифікація';

  @override
  String get userId => 'ID користувача';

  @override
  String get changePassword => 'Змінити пароль';

  @override
  String get currentPassword => 'Поточний пароль';

  @override
  String get newPassword => 'Новий пароль';

  @override
  String get passwordChanged => 'Пароль змінено';

  @override
  String get connectedApps => 'Підключені застосунки';

  @override
  String get traktDemo =>
      'Trakt недоступний у демо-акаунті. Щоб підключити його, створи власний акаунт.';

  @override
  String get importFromApps => 'Імпорт з інших застосунків';

  @override
  String get importFromAppsHint =>
      'Перенеси історію з TV Time, Letterboxd, IMDb та інших через Trakt';

  @override
  String get traktOff => 'Trakt не налаштовано в цій версії.';

  @override
  String get streamingServices => 'Стримінгові сервіси';

  @override
  String get myServices => 'Мої сервіси';

  @override
  String get pickServices => 'Вибери сервіси, які маєш';

  @override
  String get readPrivacy => 'Про приватність і правові умови';

  @override
  String get privateProfile => 'Приватний профіль';

  @override
  String get privateProfileHint =>
      'Якщо профіль приватний, запити на стеження треба схвалювати. Твою активність бачать лише читачі.';

  @override
  String get logOut => 'Вийти';

  @override
  String get deleteAccount => 'Видалити акаунт';

  @override
  String get deleteAccountQ => 'Видалити акаунт?';

  @override
  String get deleteAccountBody =>
      'Твій акаунт, історію, списки й оцінки буде назавжди видалено на всіх пристроях. Це не можна скасувати.';

  @override
  String get passwordToConfirm => 'Пароль для підтвердження';

  @override
  String get deleteFailed => 'Не вдалося видалити акаунт. Спробуй ще раз.';

  @override
  String get deleteForever => 'Видалити назавжди';

  @override
  String get language => 'Мова';

  @override
  String get languageDevice => 'Як на цьому пристрої';

  @override
  String get languageHint =>
      'Назви лишаються англійською. Описи — твоєю мовою, якщо вони є на TheTVDB.';

  @override
  String get commentLanguages => 'Мови коментарів';

  @override
  String get commentLanguagesHint =>
      'Типово коментарі показуються англійською та мовою пристрою';

  @override
  String get theme => 'Тема';

  @override
  String get themeSystem => 'Як у налаштуваннях пристрою';

  @override
  String get themeLight => 'Світлий режим';

  @override
  String get themeDark => 'Темний режим';

  @override
  String get accentColour => 'Колір акценту';

  @override
  String get purple => 'Фіолетовий';

  @override
  String get red => 'Червоний';

  @override
  String get blue => 'Синій';

  @override
  String get green => 'Зелений';

  @override
  String get yellow => 'Жовтий';

  @override
  String get orange => 'Помаранчевий';

  @override
  String get pink => 'Рожевий';

  @override
  String get teal => 'Бірюзовий';

  @override
  String get recommendations => 'Поради';

  @override
  String get manageDisliked =>
      'Керувати серіалами й фільмами, що не подобаються';

  @override
  String get clearCache => 'Очистити кеш';

  @override
  String get cacheCleared => 'Кеш очищено';

  @override
  String get tvDataCredit => 'Дані про серіали: TheTVDB';

  @override
  String get episodesToDisplay => 'Які серії показувати';

  @override
  String get showingAllNetworks => 'Показано всі канали';

  @override
  String hidingNetworks(Object networks) {
    return 'Приховано: $networks';
  }

  @override
  String get hideWatched => 'Ховати переглянуті серії';

  @override
  String get hideWatchedHint =>
      'Серії, позначені переглянутими, зникають із «Незабаром»';

  @override
  String get notAvailableYet => 'Ще недоступно, з’явиться в оновленні';

  @override
  String get showAll => 'Показати все';

  @override
  String get noNetworks =>
      'Каналів ще немає. Стеж за кількома серіалами, і їхні канали з’являться тут.';

  @override
  String get networksHint =>
      'Вимкни канал, щоб сховати його серії в «Незабаром».';

  @override
  String get networkNothing => 'Нічого не очікується';

  @override
  String upcomingEpisodes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n майбутніх серій',
      many: '$n майбутніх серій',
      few: '$n майбутні серії',
      one: '$n майбутня серія',
    );
    return '$_temp0';
  }

  @override
  String get servicesFailed =>
      'Не вдалося завантажити сервіси. Торкнися, щоб повторити.';

  @override
  String servicesIntro(Object country) {
    return 'Вибери сервіси, за які платиш або якими користуєшся. У розділі «Де подивитися» вони будуть першими. Країна: $country.';
  }

  @override
  String get notConnected => 'Не підключено';

  @override
  String get traktPerkSync => 'Двобічна синхронізація історії, оцінок і списку';

  @override
  String get traktPerkDevices => 'Підключи раз, працює на всіх пристроях';

  @override
  String get traktPerkComments => 'Читай і пиши коментарі до кожної назви';

  @override
  String get traktPerkTaste => 'Кращі поради за твоїм смаком';

  @override
  String get connectTrakt => 'Підключити Trakt';

  @override
  String get traktConnected => 'Trakt підключено.';

  @override
  String traktConnectedAs(Object name) {
    return 'Підключено як $name';
  }

  @override
  String get traktYourAccount => 'твій акаунт Trakt';

  @override
  String get syncingNow => 'Синхронізуємо…';

  @override
  String get notSyncedYet => 'Ще не синхронізовано';

  @override
  String syncedAgo(Object ago) {
    return 'Синхронізовано $ago';
  }

  @override
  String get syncNow => 'Синхронізувати';

  @override
  String changesWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n змін чекає на надсилання',
      many: '$n змін чекає на надсилання',
      few: '$n зміни чекають на надсилання',
      one: '$n зміна чекає на надсилання',
    );
    return '$_temp0';
  }

  @override
  String get autoSync => 'Автосинхронізація';

  @override
  String get autoSyncOn =>
      'Зміни синхронізуються за секунди, а Trakt перевіряється під час відкриття застосунку й кожні 15 хвилин';

  @override
  String get autoSyncOff =>
      'Нічого не синхронізується, доки не торкнешся «Синхронізувати»';

  @override
  String get whatToSync => 'Що синхронізувати';

  @override
  String get syncHistory => 'Серії та фільми, які ти переглянув(-ла)';

  @override
  String get ratings => 'Оцінки';

  @override
  String get syncRatings => 'Твої зірки (1–10 на Trakt)';

  @override
  String get watchlist => 'Список на потім';

  @override
  String get syncWatchlist => 'Серіали й фільми на потім';

  @override
  String get stoppedShows => 'Покинуті серіали';

  @override
  String get syncStopped => 'На Trakt як «dropped»';

  @override
  String get syncFavourites => 'Твої улюблені на Trakt';

  @override
  String get disconnectTrakt => 'Відключити Trakt';

  @override
  String get disconnectTraktQ => 'Відключити Trakt?';

  @override
  String get disconnectTraktBody =>
      'NextCue більше не використовуватиме твій акаунт Trakt на жодному пристрої. Історія на Trakt залишиться.';

  @override
  String get disconnect => 'Відключити';

  @override
  String get traktDisconnected => 'Trakt відключено.';

  @override
  String get traktLimitTitle => 'Досягнуто ліміту застосунків Trakt';

  @override
  String get traktLimitBody =>
      'Твій акаунт Trakt уже має стільки підключених застосунків, скільки дозволяє безкоштовний акаунт, тому Trakt не дозволив підключити NextCue.';

  @override
  String get traktLimitYouCan => 'Щоб підключити NextCue, можна:';

  @override
  String get traktLimitDisconnect =>
      'Відключи на trakt.tv застосунок, яким більше не користуєшся, і знову торкнися «Підключити Trakt».';

  @override
  String get traktLimitVip =>
      'Або придбай Trakt VIP, він дозволяє більше застосунків.';

  @override
  String get manageApps => 'Керувати підключеними застосунками';

  @override
  String get learnVip => 'Докладніше про Trakt VIP';

  @override
  String get traktSupport =>
      'Хочеш NextCue без цього ліміту? Твоя підтримка допомагає нам оплачувати API Trakt, що скасовує його для всіх. Дякуємо за підтримку й розуміння!';

  @override
  String get traktCodeExpired => 'Термін дії коду минув. Спробуй ще раз.';

  @override
  String get traktDenied => 'На Trakt відмовлено в доступі.';

  @override
  String get traktConnectTitle => 'Підключити Trakt';

  @override
  String traktOpenAndEnter(Object url) {
    return 'Відкрий $url і введи цей код:';
  }

  @override
  String get traktWindowCloses => 'Це вікно закриється після схвалення.';

  @override
  String get traktCopyAndOpen => 'Скопіювати код і відкрити Trakt';

  @override
  String get traktFailed => 'Не вдалося увійти в Trakt.';

  @override
  String get traktCancelled => 'Вхід у Trakt скасовано.';

  @override
  String get traktMismatch => 'Вхід у Trakt не збігся. Спробуй ще раз.';

  @override
  String get traktNotSetUp => 'Trakt не налаштовано.';

  @override
  String get traktConnectFirst => 'Спершу підключи Trakt.';

  @override
  String get traktBusy => 'Trakt перевантажений. Спробуй за мить.';

  @override
  String get traktExpired => 'Термін входу в Trakt минув. Підключи знову.';

  @override
  String traktHttp(Object code) {
    return 'Trakt повернув помилку ($code).';
  }

  @override
  String get traktUnreachable => 'Trakt зараз недоступний. Спробуй за мить.';

  @override
  String get traktAccountLimit =>
      'Твій акаунт Trakt досяг тут свого ліміту. Trakt VIP збільшує його.';

  @override
  String get traktAppsLimit =>
      'Твій акаунт Trakt досяг ліміту підключених застосунків.';

  @override
  String get traktUnknownTitle => 'Trakt ще не знає цієї назви.';

  @override
  String get syncTooMany =>
      'Зараз забагато запитів. Синхронізація скоро повториться.';

  @override
  String get syncProblem =>
      'Сталася помилка синхронізації. Вона повториться автоматично.';

  @override
  String get importTitle => 'Візьми історію переглядів із собою';

  @override
  String get importIntro =>
      'Три кроки, близько п’яти хвилин. Імпорт робить Trakt, а NextCue забирає все звідти.';

  @override
  String get importStep1 => 'Експортуй дані зі старого застосунку';

  @override
  String get importStep1Body =>
      'Більшість застосунків дають завантажити історію файлом. Вибери нижче свій, щоб побачити, де це.';

  @override
  String get importStep2 => 'Імпортуй файл на Trakt';

  @override
  String get importStep2Body =>
      'Увійди на trakt.tv, відкрий Settings, потім Data, і вибери старий застосунок у розділі Import. Trakt сам знайде відповідні серіали й фільми.';

  @override
  String get importOpenTrakt => 'Відкрити імпорт Trakt';

  @override
  String get importStep3Sync => 'Синхронізуй NextCue';

  @override
  String get importStep3Connect => 'Підключи Trakt у NextCue';

  @override
  String get importStep3SyncBody =>
      'Повернися й торкнися «Синхронізувати». NextCue об’єднає історію, оцінки й список із Trakt з тим, за чим ти вже стежиш тут. Нічого не видалиться.';

  @override
  String get importStep3ConnectBody =>
      'Підключи Trakt у Налаштуваннях. Першого разу історія, оцінки й список із Trakt об’єднаються з тим, за чим ти вже стежиш тут. Нічого не видалиться.';

  @override
  String get importNote =>
      'Великий імпорт на Trakt може тривати довше. Якщо чогось бракує, синхронізуй пізніше ще раз.';

  @override
  String get importSyncing => 'Синхронізуємо з Trakt…';

  @override
  String get importGoConnect => 'До підключення Trakt';

  @override
  String get importExportData => 'Експортувати мої дані';

  @override
  String get importSaved => 'history.csv збережено';

  @override
  String get importApps => 'Застосунки';

  @override
  String get importData => 'Дані';

  @override
  String get importWord => 'Імпорт';

  @override
  String get connected => 'Підключено';

  @override
  String get importTvTime =>
      'Попроси в TV Time копію своїх даних (у налаштуваннях або на сторінці підтримки, «download my data»). Файл надішлють ел. поштою.';

  @override
  String get importLetterboxd =>
      'Settings, потім Import & Export, потім Export your data.';

  @override
  String get importImdb =>
      'Твої Ratings або Watchlist, потім меню, потім Export.';

  @override
  String get importNetflix =>
      'Account, Profile, Viewing activity, потім Download all (унизу сторінки).';

  @override
  String get statEpisodeTime => 'Час за серіями';

  @override
  String get statEpisodes => 'Усього переглянутих серій';

  @override
  String statAcross(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'У $n серіалах',
      many: 'У $n серіалах',
      few: 'У $n серіалах',
      one: 'У $n серіалі',
    );
    return '$_temp0';
  }

  @override
  String get statMostWatched => 'Серіали, які дивишся найбільше';

  @override
  String get statShowsByStatus => 'Серіали за станом';

  @override
  String get statAddedShows => 'Додані серіали';

  @override
  String get statInLibrary => 'У твоїй бібліотеці';

  @override
  String get statMovieTime => 'Час за фільмами';

  @override
  String statOfLibrary(Object n) {
    return 'З $n у твоїй бібліотеці';
  }

  @override
  String get statMoviesByStatus => 'Фільми за станом';

  @override
  String get statNothing => 'Ще нічого не відстежується.';

  @override
  String get advertisement => 'Реклама';

  @override
  String get sponsored => 'Спонсорований вміст';
}
