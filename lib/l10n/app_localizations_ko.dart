// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get cancel => '취소';

  @override
  String get close => '닫기';

  @override
  String get save => '저장';

  @override
  String get remove => '삭제';

  @override
  String get undo => '실행 취소';

  @override
  String get skip => '건너뛰기';

  @override
  String get back => '뒤로';

  @override
  String get add => '추가';

  @override
  String get share => '공유';

  @override
  String get reload => '다시 불러오기';

  @override
  String get loading => '불러오는 중…';

  @override
  String get notSet => '설정 안 됨';

  @override
  String get loadingFailed => '불러오지 못했어요.';

  @override
  String get errorTryAgain => '문제가 생겼어요. 다시 시도해 주세요.';

  @override
  String errorWithCode(Object code) {
    return '처리하지 못했어요($code). 다시 시도해 주세요.';
  }

  @override
  String get unknown => '알 수 없음';

  @override
  String get show => '시리즈';

  @override
  String get shows => '시리즈';

  @override
  String get movie => '영화';

  @override
  String get movies => '영화';

  @override
  String get series => '시리즈';

  @override
  String get explore => '탐색';

  @override
  String get profile => '프로필';

  @override
  String get settings => '설정';

  @override
  String get email => '이메일';

  @override
  String get password => '비밀번호';

  @override
  String get username => '사용자 이름';

  @override
  String get country => '국가';

  @override
  String get comments => '댓글';

  @override
  String get privacy => '개인정보';

  @override
  String get today => '오늘';

  @override
  String get yesterday => '어제';

  @override
  String get earlier => '이전';

  @override
  String get justNow => '방금';

  @override
  String minutesAgo(Object n) {
    return '$n분 전';
  }

  @override
  String hoursAgo(Object n) {
    return '$n시간 전';
  }

  @override
  String daysAgo(Object n) {
    return '$n일 전';
  }

  @override
  String monthsAgo(Object n) {
    return '$n개월 전';
  }

  @override
  String get nowShort => '지금';

  @override
  String minutesShort(Object n) {
    return '$n분';
  }

  @override
  String hoursShort(Object n) {
    return '$n시간';
  }

  @override
  String daysShort(Object n) {
    return '$n일';
  }

  @override
  String showsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '시리즈 $n편',
    );
    return '$_temp0';
  }

  @override
  String moviesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '영화 $n편',
    );
    return '$_temp0';
  }

  @override
  String episodeN(Object n) {
    return '$n화';
  }

  @override
  String seasonN(Object n) {
    return '시즌 $n';
  }

  @override
  String seasonsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '시즌 $n개',
    );
    return '$_temp0';
  }

  @override
  String get watching => '보는 중';

  @override
  String get planToWatch => '볼 예정';

  @override
  String get completed => '다 봄';

  @override
  String get stopped => '중단함';

  @override
  String get notStarted => '시작 전';

  @override
  String get watchLater => '나중에 보기';

  @override
  String get notAdded => '추가 안 됨';

  @override
  String get newEpisode => '새 에피소드';

  @override
  String get statusEnded => '완결';

  @override
  String get statusContinuing => '방영 중';

  @override
  String get statusUpcoming => '공개 예정';

  @override
  String get statusReleased => '공개됨';

  @override
  String get statusAnnounced => '제작 발표';

  @override
  String get statusInProduction => '제작 중';

  @override
  String get statusCancelled => '취소됨';

  @override
  String get genreAction => '액션';

  @override
  String get genreAdventure => '모험';

  @override
  String get genreAnimation => '애니메이션';

  @override
  String get genreAnime => '애니';

  @override
  String get genreChildren => '어린이';

  @override
  String get genreComedy => '코미디';

  @override
  String get genreCrime => '범죄';

  @override
  String get genreDocumentary => '다큐멘터리';

  @override
  String get genreDrama => '드라마';

  @override
  String get genreFamily => '가족';

  @override
  String get genreFantasy => '판타지';

  @override
  String get genreFood => '음식';

  @override
  String get genreGameShow => '게임쇼';

  @override
  String get genreHistory => '역사';

  @override
  String get genreHorror => '공포';

  @override
  String get genreMartialArts => '무술';

  @override
  String get genreMiniSeries => '미니시리즈';

  @override
  String get genreMusic => '음악';

  @override
  String get genreMusical => '뮤지컬';

  @override
  String get genreMystery => '미스터리';

  @override
  String get genreNews => '뉴스';

  @override
  String get genrePsychological => '심리';

  @override
  String get genreReality => '리얼리티';

  @override
  String get genreRomance => '로맨스';

  @override
  String get genreSciFi => 'SF';

  @override
  String get genreSliceOfLife => '일상';

  @override
  String get genreSoap => '연속극';

  @override
  String get genreSport => '스포츠';

  @override
  String get genreSupernatural => '초자연';

  @override
  String get genreSuspense => '서스펜스';

  @override
  String get genreTalkShow => '토크쇼';

  @override
  String get genreThriller => '스릴러';

  @override
  String get genreTravel => '여행';

  @override
  String get genreWar => '전쟁';

  @override
  String get genreWestern => '서부극';

  @override
  String get introTitle1a => '더 똑똑한 기록.';

  @override
  String get introTitle1b => '다음 화를 바로.';

  @override
  String get introBody1 =>
      'NextCue는 시리즈와 영화를 위한 공간이에요. 다음에 볼 에피소드가 무엇인지 언제나 정확히 알 수 있어요.';

  @override
  String get introTitle2a => '밀면 시청 완료.';

  @override
  String get introTitle2b => '끝.';

  @override
  String get introBody2 => '한 번 밀면 봤다고 표시되고, 반대로 밀면 취소돼요. 이렇게 빠른 기록은 처음일 거예요.';

  @override
  String get introTitle3a => '못 고르겠나요?';

  @override
  String get introTitle3b => '돌려서 정해요.';

  @override
  String get introBody3 =>
      '룰렛이나 동전 던지기가 내 목록에서 오늘 밤 볼 작품을 골라 줘요. 찾는 대신 보는 데 시간을 쓰세요.';

  @override
  String get introTitle4a => '나만의 선반.';

  @override
  String get introTitle4b => '나만의 통계.';

  @override
  String get introBody4 => '다 본 작품은 소장용 선반에 꽂히고, 본 에피소드 하나하나가 나만의 통계와 차트가 돼요.';

  @override
  String get introContinue => '계속';

  @override
  String get introJoin => '시작하기';

  @override
  String introLegal(Object terms, Object privacy) {
    return '계속하면 $terms 및 $privacy에 동의하게 돼요.';
  }

  @override
  String get introTerms => '이용약관';

  @override
  String get introPrivacy => '개인정보 처리방침';

  @override
  String get tagline => '모든 시리즈를 기록하고, 하나도 놓치지 마세요.';

  @override
  String get displayName => '표시 이름';

  @override
  String get logIn => '로그인';

  @override
  String get register => '가입하기';

  @override
  String get createAccount => '계정 만들기';

  @override
  String get continueWithApple => 'Apple로 계속하기';

  @override
  String get continueWithGoogle => 'Google로 계속하기';

  @override
  String get forgotPassword => '비밀번호를 잊으셨나요?';

  @override
  String get enterEmailFirst => '위에 이메일을 입력하고 다시 누르세요.';

  @override
  String resetLinkSent(Object email) {
    return '$email 계정이 있으면 재설정 링크를 보내 드렸어요.';
  }

  @override
  String get haveAccount => '이미 계정이 있나요?';

  @override
  String get noAccount => '계정이 없나요?';

  @override
  String get tryDemo => '데모 체험하기';

  @override
  String get tryDemoHint => '시리즈가 미리 담긴 계정이에요';

  @override
  String get hidePassword => '비밀번호 숨기기';

  @override
  String get showPassword => '비밀번호 보기';

  @override
  String get ruleLength => '8자 이상';

  @override
  String get ruleUpper => '대문자 하나';

  @override
  String get ruleLower => '소문자 하나';

  @override
  String get ruleNumber => '숫자 하나';

  @override
  String get ruleNoName => '이름이나 이메일의 일부 제외';

  @override
  String passwordNeeds(Object rules) {
    return '비밀번호 조건: $rules.';
  }

  @override
  String get authNeedsOnline => '온라인 계정이 필요해요.';

  @override
  String get authCancelled => '로그인을 취소했어요.';

  @override
  String get authInvalidEmail => '올바른 이메일 주소를 입력하세요.';

  @override
  String get authShortPassword => '비밀번호는 6자 이상이어야 해요.';

  @override
  String get authEmailTaken => '이 이메일로 만든 계정이 이미 있어요.';

  @override
  String get authNoAccount => '이 이메일로 만든 계정이 없어요. 먼저 가입하세요.';

  @override
  String get authWrongPassword => '비밀번호가 틀렸어요.';

  @override
  String get authNotSignedIn => '로그인하지 않았어요.';

  @override
  String get authGoogleFailed => 'Google 로그인에 실패했어요. 다시 시도해 주세요.';

  @override
  String get authNotAllowedHere => '이 주소에서는 로그인할 수 없어요.';

  @override
  String get authWeakPassword => '비밀번호가 너무 약해요.';

  @override
  String get authLinkUsed => '링크가 만료되었거나 이미 사용되었어요. 새 이메일을 요청하세요.';

  @override
  String get authLoginAgain => '보안을 위해 로그아웃했다가 다시 로그인한 뒤 시도해 주세요.';

  @override
  String get authEmailSentRecently => '방금 이메일을 보냈어요. 받은편지함을 확인하거나 1분만 기다려 주세요.';

  @override
  String get authWrongLogin => '이메일 또는 비밀번호가 틀렸어요.';

  @override
  String get authDisabled => '사용 중지된 계정이에요.';

  @override
  String get authTooManyTries => '시도 횟수가 너무 많아요. 잠시 후 다시 시도해 주세요.';

  @override
  String get authNoConnection => '연결되지 않았어요. 네트워크를 확인하고 다시 시도해 주세요.';

  @override
  String get authMethodOff => '이 로그인 방식은 아직 앱에서 쓸 수 없어요.';

  @override
  String get authUsePassword => '이 이메일에는 이미 계정이 있어요. 비밀번호로 로그인하세요.';

  @override
  String get authAllowPopups => '이 사이트의 팝업을 허용한 뒤 다시 시도해 주세요.';

  @override
  String get authEmailConfirmed => '이메일을 확인했어요. 로그인하고 계속하세요.';

  @override
  String get authNameLength => '이름은 1~40자여야 해요.';

  @override
  String get authSessionExpired => '세션이 만료되었어요. 다시 로그인하세요.';

  @override
  String get emailNotSent => '이메일을 보내지 못했어요. 다시 시도해 주세요.';

  @override
  String get codeNotSent => '코드를 보내지 못했어요.';

  @override
  String get codeNotChecked => '코드를 확인하지 못했어요. 다시 시도해 주세요.';

  @override
  String codeWait(Object seconds) {
    return '$seconds초 뒤에 새 코드를 요청할 수 있어요.';
  }

  @override
  String get codeTooManyToday => '오늘은 코드를 너무 많이 요청했어요. 내일 다시 시도해 주세요.';

  @override
  String get codeAskFirst => '먼저 새 코드를 요청하세요.';

  @override
  String get codeExpiredAsk => '코드가 만료되었어요. 새 코드를 요청하세요.';

  @override
  String get codeTooManyTries => '너무 많이 틀렸어요. 새 코드를 요청하세요.';

  @override
  String codeWrong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '코드가 맞지 않아요. $n번 남았어요.',
    );
    return '$_temp0';
  }

  @override
  String get verifyTitle => '이메일 확인';

  @override
  String get verifySixDigits => '코드 6자리를 모두 입력하세요.';

  @override
  String get verifyYourAddress => '내 주소';

  @override
  String verifyCodeResent(Object email) {
    return '$email(으)로 새 코드를 보냈어요.';
  }

  @override
  String verifyLinkResent(Object email, Object button) {
    return '$email(으)로 확인 링크를 보냈어요. 링크를 연 다음 “$button”을 누르세요.';
  }

  @override
  String verifyLinkIntro(Object email) {
    return '$email(으)로 확인 링크를 보냈어요. 이 기기에서 연 다음 돌아오세요. 보이지 않으면 스팸함을 확인하세요.';
  }

  @override
  String verifyCodeIntro(Object email) {
    return '$email(으)로 6자리 코드를 보냈어요. 아래에 입력하세요. 보이지 않으면 스팸함을 확인하세요.';
  }

  @override
  String get verifyOpenedLink => '링크를 열었어요';

  @override
  String get verifyNotYet => '아직 확인되지 않았어요. 먼저 이메일의 링크를 여세요.';

  @override
  String get confirm => '확인';

  @override
  String verifySendAgainIn(Object seconds) {
    return '$seconds초 뒤 다시 보내기';
  }

  @override
  String get verifySendAgain => '이메일 다시 보내기';

  @override
  String get verifyOtherAccount => '다른 계정 사용';

  @override
  String get watchList => '내 목록';

  @override
  String get upcoming => '공개 예정';

  @override
  String get watchlistEmpty => '목록이 비어 있어요!';

  @override
  String get watchlistEmptyHint => '보고 싶은 시리즈를 추가하세요.';

  @override
  String get browseAllShows => '모든 시리즈 보기';

  @override
  String get browseAllMovies => '모든 영화 보기';

  @override
  String get continueWatching => '이어 보기';

  @override
  String get staleShows => '한동안 안 본 작품';

  @override
  String get allFiltered => '모두 가려졌어요';

  @override
  String get allFilteredHint => '설정 > 공개 예정에서 방송사 필터를 바꾸세요.';

  @override
  String get filterNetworks => '방송사 필터';

  @override
  String get nothingUpcoming => '아직 예정된 작품이 없어요!';

  @override
  String get nothingUpcomingHint => '기록 중인 시리즈의 에피소드가 여기에 나와요.';

  @override
  String get thisWeek => '이번 주';

  @override
  String get later => '나중에';

  @override
  String get scrollUpForHistory => '위로 스크롤하면 최근에 본 작품이 나와요';

  @override
  String get nothingAiring => '이날은 방영작이 없어요.';

  @override
  String caughtUpCount(Object n) {
    return '모두 봤어요($n)';
  }

  @override
  String get allCaughtUp => '모두 봤어요';

  @override
  String unwatchedSnack(Object title, Object episode) {
    return '$title $episode: 안 봄으로 바꿨어요';
  }

  @override
  String watchedSnack(Object title, Object episode) {
    return '$title $episode: 봤다고 표시했어요';
  }

  @override
  String get latest => '최신';

  @override
  String get days => '일 후';

  @override
  String get unwatch => '안 봄으로';

  @override
  String get upcomingMoviesEmpty => '예정된 영화가 없어요!';

  @override
  String get upcomingMoviesHint => '보고 싶은 영화를 추가하세요.';

  @override
  String get watchNext => '다음에 볼 작품';

  @override
  String get watchHistory => '시청 기록';

  @override
  String get historyEmpty => '아직 본 작품이 없어요.\n체크한 에피소드가 여기에 나오니 실수해도 되돌릴 수 있어요.';

  @override
  String historyLast(Object n) {
    return '최근 에피소드 $n개';
  }

  @override
  String get historyAll => '지금까지 본 건 이게 전부예요';

  @override
  String historySeeAll(Object n) {
    return '전체 기록 보기($n)';
  }

  @override
  String watchedAgo(Object ago) {
    return '$ago 시청';
  }

  @override
  String get markNotWatched => '안 봄으로 표시';

  @override
  String get markedNotWatched => '안 봄으로 표시했어요';

  @override
  String markEpisodeWatched(Object episode) {
    return '$episode 봤다고 표시';
  }

  @override
  String get unwatchLast => '마지막 에피소드 취소';

  @override
  String markAllWatched(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '에피소드 $n개 모두 봤다고 표시',
    );
    return '$_temp0';
  }

  @override
  String get clearHistoryOfTitle => '이 작품의 시청 기록 지우기';

  @override
  String get addFavourite => '즐겨찾기에 추가';

  @override
  String get removeFavourite => '즐겨찾기에서 빼기';

  @override
  String shelfFull(Object n) {
    return '즐겨찾기 선반이 가득 찼어요($n개). 먼저 하나를 빼세요.';
  }

  @override
  String get openDetails => '상세 정보 열기';

  @override
  String get removeFromLists => '내 목록에서 삭제';

  @override
  String episodesOf(Object watched, Object total) {
    return '$total화 중 $watched화';
  }

  @override
  String episodesWatchedOf(Object watched, Object total) {
    return '$total화 중 $watched화 시청';
  }

  @override
  String get status => '상태';

  @override
  String removedFromLists(Object title) {
    return '$title: 내 목록에서 삭제했어요';
  }

  @override
  String addedToPlan(Object title) {
    return '$title: 볼 예정에 추가했어요';
  }

  @override
  String get removeShowQ => '이 시리즈를 삭제할까요?';

  @override
  String get removeMovieQ => '이 영화를 삭제할까요?';

  @override
  String removeManyQ(Object titles) {
    return '$titles을 삭제할까요?';
  }

  @override
  String removeSure(Object titles) {
    return '정말 라이브러리에서 $titles을 삭제할까요?';
  }

  @override
  String removeKeepQ(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '에피소드 $n개를 봤어요.',
    );
    return '$_temp0 시청 기록과 통계에 남겨 둘까요, 함께 삭제할까요?';
  }

  @override
  String get keepHistory => '기록 남기기';

  @override
  String get deleteEpisodes => '에피소드도 삭제';

  @override
  String removedTitles(Object titles) {
    return '$titles을 삭제했어요';
  }

  @override
  String removedTitlesHistory(Object titles) {
    return '$titles과 시청한 에피소드를 삭제했어요';
  }

  @override
  String get upNext => '다음 화';

  @override
  String episodeMarkedWatched(Object episode) {
    return '$episode 봤다고 표시했어요';
  }

  @override
  String get markWatched => '봤다고 표시';

  @override
  String get markedWatched => '봤다고 표시했어요';

  @override
  String get watchedRewind => '다 봤어요. 되감기 잊지 마세요.';

  @override
  String get tape => '테이프';

  @override
  String get tapeHint => '두 번 눌러 살펴보기';

  @override
  String get tapeTurnHint => '테이프. 옆으로 끌면 돌아가요.';

  @override
  String get tapeTurned => '돌렸어요';

  @override
  String get tapeFront => '앞면';

  @override
  String get tapeSpine => '옆면';

  @override
  String get tapeOpenSide => '열린 면, 테이프 라벨';

  @override
  String get tapeBack => '뒷면';

  @override
  String tapeDegrees(Object n) {
    return '$n도';
  }

  @override
  String tapeNext(Object episode) {
    return '다음 $episode';
  }

  @override
  String get favourites => '즐겨찾기';

  @override
  String get favouritesEmpty => '시리즈나 영화의 하트를 누르면 테이프가 선반에 꽂혀요.';

  @override
  String get about => '정보';

  @override
  String get episodes => '에피소드';

  @override
  String get more => '더 보기';

  @override
  String get startWatching => '보기 시작';

  @override
  String get customize => '꾸미기';

  @override
  String get takeOffShelf => '선반에서 빼기';

  @override
  String get addToShelf => '즐겨찾기 선반에 꽂기';

  @override
  String get stopWatching => '그만 보기';

  @override
  String get removeShow => '시리즈 삭제';

  @override
  String get removeMovie => '영화 삭제';

  @override
  String shareTitle(Object title) {
    return '$title, NextCue에서 기록 중';
  }

  @override
  String get copied => '복사했어요';

  @override
  String get changePoster => '포스터 바꾸기';

  @override
  String get changeBanner => '배너 바꾸기';

  @override
  String get cast => '출연진';

  @override
  String get peopleAlsoWatched => '함께 본 작품';

  @override
  String get whereToWatch => '볼 수 있는 곳';

  @override
  String get lookingUp => '찾는 중…';

  @override
  String get offersFailed => '지금은 확인할 수 없어요. 나중에 다시 시도해 주세요.';

  @override
  String notOnJustWatch(Object country) {
    return 'JustWatch에 $country 정보가 없어요';
  }

  @override
  String get dataFromJustWatch => '데이터 제공: JustWatch';

  @override
  String get offerStream => '스트리밍';

  @override
  String get offerFree => '무료';

  @override
  String get offerRent => '대여';

  @override
  String get offerBuy => '구매';

  @override
  String get offerYours => '내 서비스';

  @override
  String get offerYourService => '내 서비스';

  @override
  String get askInterestShow => '이 시리즈의 어떤 점에 가장 끌리나요?';

  @override
  String get askInterestMovie => '이 영화의 어떤 점에 가장 끌리나요?';

  @override
  String get pickAny => '원하는 만큼 고르세요';

  @override
  String get interestCast => '출연진';

  @override
  String get interestPremise => '설정';

  @override
  String get interestCreators => '제작진';

  @override
  String get interestNetwork => '방송사/플랫폼';

  @override
  String get interestStudio => '스튜디오';

  @override
  String get interestFranchise => '시리즈나 세계관';

  @override
  String get interestReviews => '리뷰';

  @override
  String get interestFriend => '친구 추천';

  @override
  String get askRecommend => '추천하고 싶나요?';

  @override
  String get yes => '네';

  @override
  String get maybe => '글쎄요';

  @override
  String get no => '아니요';

  @override
  String get showInfo => '시리즈 정보';

  @override
  String get movieInfo => '영화 정보';

  @override
  String addedByShow(Object n) {
    return '$n명이 이 시리즈를 추가했어요';
  }

  @override
  String addedByMovie(Object n) {
    return '$n명이 이 영화를 추가했어요';
  }

  @override
  String traktRating(Object rating, Object votes) {
    return 'Trakt 평점 10점 만점에 $rating점, $votes명 참여';
  }

  @override
  String get continueTracking => '이어서 기록';

  @override
  String get allEpisodes => '전체 에피소드';

  @override
  String markedUnwatchedX(Object what) {
    return '$what: 안 봄으로 바꿨어요';
  }

  @override
  String markedWatchedX(Object what) {
    return '$what: 봤다고 표시했어요';
  }

  @override
  String get whereWatched => '어디서 봤나요?';

  @override
  String get whereTheater => '영화관';

  @override
  String get whereOther => '기타';

  @override
  String get whereUnofficial => '비공식';

  @override
  String get rateShow => '이 시리즈 평가';

  @override
  String get rateMovie => '이 영화 평가';

  @override
  String get showRating => '시리즈 평점';

  @override
  String get movieRating => '영화 평점';

  @override
  String get noArtwork => '다른 이미지가 없어요.';

  @override
  String get posterUpdated => '포스터를 바꿨어요';

  @override
  String get bannerUpdated => '배너를 바꿨어요';

  @override
  String get selected => '선택됨';

  @override
  String get spoilersAhead => '스포일러 주의';

  @override
  String get spoilersBody =>
      '아직 이 에피소드를 봤다고 표시하지 않았어요. 토론에는 모든 내용이 나와요.\n\n먼저 봤다고 표시하거나, 스포일러를 감수하고 살짝 보세요.';

  @override
  String get notYet => '아직이에요';

  @override
  String get peekAnyway => '그래도 볼래요';

  @override
  String get markAsWatched => '봤다고 표시';

  @override
  String get watched => '시청함';

  @override
  String get notWatched => '안 봄';

  @override
  String get markToRate => '봤다고 표시하면 평가하고, 감정을 남기고, 가장 좋았던 인물을 고를 수 있어요.';

  @override
  String get watchedOn => '시청 기기';

  @override
  String get devicePhone => '휴대폰';

  @override
  String get deviceTablet => '태블릿';

  @override
  String get deviceLaptop => '노트북';

  @override
  String get rateBad => '별로';

  @override
  String get rateOk => '보통';

  @override
  String get rateGood => '좋음';

  @override
  String get rateGreat => '훌륭함';

  @override
  String get rateWow => '최고';

  @override
  String get rateEpisode => '이 에피소드 평가';

  @override
  String get episodeRating => '에피소드 평점';

  @override
  String get rating => '평점';

  @override
  String get notRated => '평가 안 함';

  @override
  String starsOf(Object n) {
    return '별 5개 중 $n개';
  }

  @override
  String get howFeel => '어떤 기분이었나요?';

  @override
  String get feelShocked => '충격';

  @override
  String get feelFrustrated => '답답함';

  @override
  String get feelSad => '슬픔';

  @override
  String get feelReflective => '생각에 잠김';

  @override
  String get feelTouched => '감동';

  @override
  String get feelAmused => '즐거움';

  @override
  String get feelScared => '무서움';

  @override
  String get feelBored => '지루함';

  @override
  String get feelUnderstood => '공감';

  @override
  String get feelThrilled => '짜릿함';

  @override
  String get feelConfused => '혼란';

  @override
  String get feelTense => '긴장';

  @override
  String get favoriteQ => '누가 가장 좋았나요?';

  @override
  String get episodeInfo => '에피소드 정보';

  @override
  String get noSynopsis => '아직 설명이 없어요.';

  @override
  String get pullForDiscussion => '위로 당기면 토론으로 가요';

  @override
  String get discussionLocked => '토론이 잠겨 있어요';

  @override
  String get discussionLockedHint => '먼저 끝까지 보세요. 스포일러가 있어요.';

  @override
  String get unlockDiscussion => '토론 열기';

  @override
  String get discussion => '토론';

  @override
  String get write => '쓰기';

  @override
  String get commentsFailed => '댓글을 불러오지 못했어요. 나중에 다시 시도해 주세요.';

  @override
  String get noEpisodeComments => '이 에피소드에는 아직 댓글이 없어요.';

  @override
  String get commentMinWords => '5단어 이상 써 주세요.';

  @override
  String get commentDemo => '댓글을 쓰려면 내 계정이 필요해요. 데모 계정은 둘러보기용이에요.';

  @override
  String get commentConnectTitle => 'Trakt를 연결하고 참여하세요';

  @override
  String get commentConnectBody =>
      '댓글, 답글, 좋아요는 Trakt 계정으로 올라가요. 설정에서 한 번만 연결하세요.';

  @override
  String get notNow => '나중에';

  @override
  String get openSettings => '설정 열기';

  @override
  String get postFailed => '올리지 못했어요. 다시 시도해 주세요.';

  @override
  String get addComment => '댓글 쓰기';

  @override
  String replyTo(Object user) {
    return '$user님에게 답글';
  }

  @override
  String get commentRules => 'Trakt에 영어로 올라가요. 5단어 이상.';

  @override
  String get commentHint => '어떻게 보셨나요?';

  @override
  String commentReview(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n단어');
    return '$_temp0: Trakt에 리뷰로 올라가요.';
  }

  @override
  String get containsSpoilers => '스포일러 포함';

  @override
  String get containsSpoilersHint => '다른 사람에게는 누르기 전까지 가려져요.';

  @override
  String get posting => '올리는 중…';

  @override
  String get post => '올리기';

  @override
  String get fromTrakt => 'Trakt 제공';

  @override
  String get writeComment => '댓글 쓰기';

  @override
  String get sortBy => '정렬';

  @override
  String get popular => '인기순';

  @override
  String get newest => '최신순';

  @override
  String get noComments => '아직 댓글이 없어요.';

  @override
  String get spoilerTap => '스포일러 · 눌러서 보기';

  @override
  String get review => '리뷰';

  @override
  String ratedOf(Object n) {
    return '평점 $n/10';
  }

  @override
  String get like => '좋아요';

  @override
  String get unlike => '좋아요 취소';

  @override
  String get reply => '답글';

  @override
  String get repliesFailed => '답글을 불러오지 못했어요.';

  @override
  String repliesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '답글 $n개',
    );
    return '$_temp0';
  }

  @override
  String get traktUser => 'Trakt 사용자';

  @override
  String get feed => '피드';

  @override
  String get discover => '발견';

  @override
  String get activity => '활동';

  @override
  String get search => '검색';

  @override
  String get searchShowsMovies => '시리즈와 영화 검색';

  @override
  String get showsAndMovies => '시리즈와 영화';

  @override
  String get users => '사용자';

  @override
  String get groups => '그룹';

  @override
  String get keepTyping => '계속 입력하세요…';

  @override
  String get sorry => '죄송해요!';

  @override
  String noMatchesFor(Object query) {
    return '“$query”에 맞는 작품을 찾지 못했어요';
  }

  @override
  String get noMatches => '결과 없음';

  @override
  String get trendingFallback => '이번 주 NextCue 인기 작품이에요.';

  @override
  String get tasteProfile => '내 취향';

  @override
  String get tastePersonalise => '추천을 내 취향대로';

  @override
  String get tasteIn30s => '30초 만에 취향을 알려 주세요';

  @override
  String favouritesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '즐겨찾기 $n편',
    );
    return '$_temp0';
  }

  @override
  String get topShowsForYou => '나를 위한 인기 시리즈';

  @override
  String get moviesForYou => '나를 위한 영화';

  @override
  String get mostAnticipated => '가장 기대되는 시리즈';

  @override
  String get trendingMovies => '인기 영화';

  @override
  String get decideForMe => '못 고르겠나요? 골라 드려요';

  @override
  String decideCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '내 시리즈 $n편 중 하나 뽑기',
    );
    return '$_temp0';
  }

  @override
  String get decideNeedsTwo => '목록에 시리즈를 2편 이상 추가하세요';

  @override
  String watchedByCount(Object n) {
    return '$n명이 봤어요';
  }

  @override
  String get browse => '둘러보기';

  @override
  String get tvShows => '시리즈';

  @override
  String get browseFailed => '작품을 불러오지 못했어요.';

  @override
  String get browseEmpty => '지금은 볼 작품이 없어요.';

  @override
  String get decide => '골라줘';

  @override
  String get decideEmpty => '목록에 시리즈를\n2편 이상 추가하세요.';

  @override
  String get flipAgain => '다시 던지기';

  @override
  String get spinAgain => '다시 돌리기';

  @override
  String get rollAgain => '다시 뽑기';

  @override
  String get pickIs => '오늘의 선택은…';

  @override
  String get spinning => '돌아가는 중…';

  @override
  String get flickWheel => '룰렛을 튕기거나 돌리기를 누르세요';

  @override
  String get spin => '돌리기';

  @override
  String showsInDrum(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '추첨함에 시리즈 $n편',
    );
    return '$_temp0';
  }

  @override
  String get rolling => '뽑는 중…';

  @override
  String get roll => '뽑기';

  @override
  String get flipping => '던지는 중…';

  @override
  String get flip => '동전 던지기';

  @override
  String get tonightWatching => '오늘 밤 볼 작품';

  @override
  String get collection => '컬렉션';

  @override
  String get noTapes => '아직 테이프가 없어요';

  @override
  String get noTapesHint => '시리즈와 영화를 기록해서 선반을 채워 보세요.';

  @override
  String tapesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '테이프 $n개',
    );
    return '$_temp0';
  }

  @override
  String shelfRange(Object from, Object to, Object total) {
    return '$from~$to / $total';
  }

  @override
  String selectedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n개 선택됨',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => '선택 해제';

  @override
  String get listView => '목록으로 보기';

  @override
  String get tileView => '타일로 보기';

  @override
  String get noShowsYet => '아직 시리즈가 없어요';

  @override
  String get noMoviesYet => '아직 영화가 없어요';

  @override
  String get addShowsHint => '탐색에서 시리즈를 추가하면 여기에 나와요.';

  @override
  String get addMoviesHint => '탐색에서 영화를 추가하면 여기에 나와요.';

  @override
  String removeTitles(Object titles) {
    return '$titles 삭제';
  }

  @override
  String get selectForRemoval => '삭제할 작품으로 선택';

  @override
  String watchedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n화 시청',
    );
    return '$_temp0';
  }

  @override
  String get next => '다음';

  @override
  String get showMyPicks => '추천 보기';

  @override
  String get quizGenresTitle => '어떤 작품을 좋아하나요?';

  @override
  String get quizGenresHint => '원하는 만큼 고르세요. NextCue 추천에 반영돼요.';

  @override
  String get quizPlenty => '이제 충분해요. 취향을 파악했어요.';

  @override
  String get quizTap => '작품을 누르면 비슷한 작품을 몇 편 추천해요.';

  @override
  String quizProgress(Object percent) {
    return '취향 파악 $percent%. 계속하거나 언제든 끝내세요.';
  }

  @override
  String get quizTitlesTitle => '좋아하는 작품 고르기';

  @override
  String get quizTitlesHint => '재미있게 본 시리즈와 영화를 누르세요.';

  @override
  String get quizThreeBest => '3편 이상이면 가장 좋아요.';

  @override
  String quizPicked(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n편 골랐어요.',
    );
    return '$_temp0';
  }

  @override
  String likeTitle(Object title) {
    return '$title와(과) 비슷한 작품';
  }

  @override
  String get tasteIntro =>
      'NextCue는 좋아하고, 평가하고, 보는 작품에서 배워요. 여기서 조정하면 탐색의 추천이 바로 바뀌어요.';

  @override
  String get tasteWeThink => '이런 걸 좋아하시는 것 같아요';

  @override
  String get tasteGenres => '내 장르';

  @override
  String get tasteLoved => '정말 좋아하는 작품';

  @override
  String get tasteLovedEmpty => '좋아하는 작품을 추가하면 비슷한 작품을 찾아 드려요.';

  @override
  String get tasteNotForYou => '내 취향 아님';

  @override
  String get tasteNotForYouEmpty => '여기 있는 작품과 비슷한 작품은 덜 보여요.';

  @override
  String get tasteAlso => '이것도 참고해요';

  @override
  String tasteSourceRated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '8점 이상 준 작품 $n편',
    );
    return '$_temp0';
  }

  @override
  String get tasteSourceWatched => '가장 많이 보는 시리즈';

  @override
  String get tasteSourceTrakt => 'Trakt의 맞춤 추천(연결된 경우)';

  @override
  String get tasteStart => '아래에서 장르나 작품을 몇 개 골라 시작하세요.';

  @override
  String tasteLess(Object genres) {
    return '덜 좋아함: $genres';
  }

  @override
  String removeTitle(Object title) {
    return '$title 삭제';
  }

  @override
  String get tasteAddLoved => '정말 좋아하는 시리즈나 영화';

  @override
  String get tasteAddNot => '취향이 아닌 시리즈나 영화';

  @override
  String get guest => '손님';

  @override
  String get tvTime => '시리즈 시청 시간';

  @override
  String get episodesWatched => '본 에피소드';

  @override
  String get movieTime => '영화 시청 시간';

  @override
  String get moviesWatched => '본 영화';

  @override
  String get favouritesShelf => '즐겨찾기 선반';

  @override
  String get stats => '통계';

  @override
  String get trackShowsHint => '시리즈를 기록하면 여기에 나와요';

  @override
  String get trackMoviesHint => '영화를 기록하면 여기에 나와요';

  @override
  String get edit => '편집';

  @override
  String get inviteText => 'NextCue에서 같이 시리즈를 기록해요!';

  @override
  String get inviteCopied => '초대 문구를 복사했어요';

  @override
  String get helpCenter => '도움말';

  @override
  String get helpText =>
      '• 에피소드 옆 체크를 누르면 봤다고 표시돼요.\n• 시리즈나 영화를 길게 누르면 빠른 메뉴가 나와요.\n• 목록을 아래로 당기면 시청 기록을 보고 되돌릴 수 있어요.\n• 탐색의 + 버튼을 누르면 볼 예정에 추가돼요.';

  @override
  String get helpCredit => '작품 정보 제공: TheTVDB.';

  @override
  String get gotIt => '알겠어요';

  @override
  String get following => '팔로잉';

  @override
  String get followers => '팔로워';

  @override
  String get months => '개월';

  @override
  String get daysAmount => '일';

  @override
  String get hours => '시간';

  @override
  String get searchFollowing => '팔로잉 검색';

  @override
  String get peopleYouFollow => '내가 팔로우하는 사람';

  @override
  String get followsYou => '나를 팔로우해요';

  @override
  String get follow => '팔로우';

  @override
  String get notifications => '알림';

  @override
  String get editProfile => '프로필 편집';

  @override
  String get female => '여성';

  @override
  String get male => '남성';

  @override
  String get nonBinary => '논바이너리';

  @override
  String get otherGender => '기타';

  @override
  String get preferNotToSay => '밝히지 않음';

  @override
  String get birthYear => '태어난 해';

  @override
  String get gender => '성별';

  @override
  String get personalInfo => '개인 정보';

  @override
  String get onlyYouSee => '나에게만 보여요.';

  @override
  String get saving => '저장하는 중…';

  @override
  String get removing => '삭제하는 중…';

  @override
  String get coverUpdated => '커버를 바꿨어요';

  @override
  String get demoReadOnly => '데모 프로필은 편집할 수 없어요.';

  @override
  String get demoReadOnlyHint => '무료 계정을 만들면 내 사진과 커버를 설정할 수 있어요.';

  @override
  String get coverPhoto => '커버 사진';

  @override
  String get coverSet => '내 작품 중 하나의 이미지';

  @override
  String get coverHint => '내 시리즈와 영화의 이미지에서 고르기';

  @override
  String get searchCountries => '국가 검색';

  @override
  String get chooseTitle => '작품 고르기';

  @override
  String get coverNeedsTitles => '먼저 시리즈나 영화를 추가하세요. 커버는 그 이미지에서 골라요.';

  @override
  String get noTvdbArtwork => 'TVDB에 아직 이 작품의 이미지가 없어요.';

  @override
  String artworkN(Object n) {
    return '이미지 $n';
  }

  @override
  String get profilePhoto => '프로필 사진';

  @override
  String get yourPhoto => '내 사진';

  @override
  String get changePicture => '프로필 사진 바꾸기';

  @override
  String get photoHintWeb => '파일을 고르거나 끌어다 놓거나 붙여넣으세요(Ctrl+V)';

  @override
  String get photoHintPhone => '내 사진에서 고르기';

  @override
  String get pictureUpdated => '프로필 사진을 바꿨어요';

  @override
  String get photosFailed => '사진을 열지 못했어요.';

  @override
  String get checkingPicture => '사진을 확인하는 중…';

  @override
  String get pictureRules =>
      '나, 반려동물, 캐릭터, 포스터 등 원하는 사진을 쓸 수 있어요. 금지: 노출, 성적이거나 잔인한 내용, 자해, 혐오 및 극단주의 상징.';

  @override
  String get pictureChecked =>
      '모든 사진은 표시되기 전에 Cloudflare가 자동으로 확인해요. Cloudflare는 사진을 보관하지 않아요.';

  @override
  String get pictureRefused => '사진이 승인되지 않았어요';

  @override
  String get pictureRefusedNotice =>
      '자동 확인은 완벽하지 않아요. 잘못 판단했다고 생각하면 사람이 다시 볼 수 있어요.';

  @override
  String get askForReview => '직접 확인 요청';

  @override
  String get sendingForReview => '확인을 요청하는 중…';

  @override
  String get sentForReview => '확인을 요청했어요';

  @override
  String get sentForReviewBody =>
      '확인을 요청했어요. 승인되면 프로필 사진이 되고, 결과는 프로필 사진 항목에 나와요.';

  @override
  String get reviewPending => '마지막 사진이 직접 확인을 기다리고 있어요.';

  @override
  String get reviewRejected => '사람이 사진을 확인했고 승인하지 않았어요.';

  @override
  String get dropPicture => '사진을 여기에 놓거나\nCtrl+V로 붙여넣으세요';

  @override
  String get noFilePicker =>
      '이 브라우저는 파일 선택 창을 열 수 없어요. 사진을 여기로 끌어 오거나 Ctrl+V로 붙여넣으세요.';

  @override
  String get chooseAnother => '다른 사진 고르기';

  @override
  String get chooseFile => '파일 고르기';

  @override
  String get refusedSexual => '노출이 심하거나 성적인 사진 같아요.';

  @override
  String get refusedGore => '잔인하거나 피가 나오는 사진 같아요.';

  @override
  String get refusedHate => '극단주의 상징이 있는 사진 같아요.';

  @override
  String get refusedOther => '이 사진은 프로필 사진으로 쓸 수 없어요.';

  @override
  String get pictureUnreadable => '읽을 수 있는 사진 파일이 아니에요.';

  @override
  String get pictureTooLarge => '사진이 너무 커요.';

  @override
  String get pictureTooMany => '새 사진이 너무 많아요. 내일 다시 시도해 주세요.';

  @override
  String get pictureCheckDown => '지금은 사진을 확인할 수 없어요. 나중에 다시 시도해 주세요.';

  @override
  String get pictureGone => '이제 없는 사진이에요. 다시 올려 주세요.';

  @override
  String get profileNeedsOnline => '프로필을 편집하려면 온라인 계정이 필요해요.';

  @override
  String get nextCueUnreachable => 'NextCue에 연결하지 못했어요. 연결을 확인하세요.';

  @override
  String get account => '계정';

  @override
  String get app => '앱';

  @override
  String get identification => '계정 정보';

  @override
  String get userId => '사용자 ID';

  @override
  String get changePassword => '비밀번호 변경';

  @override
  String get currentPassword => '현재 비밀번호';

  @override
  String get newPassword => '새 비밀번호';

  @override
  String get passwordChanged => '비밀번호를 바꿨어요';

  @override
  String get connectedApps => '연결된 앱';

  @override
  String get traktDemo => '데모 계정에서는 Trakt를 쓸 수 없어요. 연결하려면 내 계정을 만드세요.';

  @override
  String get importFromApps => '다른 앱에서 가져오기';

  @override
  String get importFromAppsHint =>
      'TV Time, Letterboxd, IMDb 등의 기록을 Trakt로 가져오세요';

  @override
  String get traktOff => '이 버전에는 Trakt가 설정되어 있지 않아요.';

  @override
  String get streamingServices => '스트리밍 서비스';

  @override
  String get myServices => '내 서비스';

  @override
  String get pickServices => '이용하는 서비스 고르기';

  @override
  String get readPrivacy => '개인정보 및 약관 읽기';

  @override
  String get privateProfile => '비공개 프로필';

  @override
  String get privateProfileHint => '비공개로 하면 팔로우 요청을 승인해야 해요. 활동은 팔로워에게만 보여요.';

  @override
  String get logOut => '로그아웃';

  @override
  String get deleteAccount => '계정 삭제';

  @override
  String get deleteAccountQ => '계정을 삭제할까요?';

  @override
  String get deleteAccountBody =>
      '계정, 시청 기록, 목록, 평점이 모든 기기에서 영구 삭제돼요. 되돌릴 수 없어요.';

  @override
  String get passwordToConfirm => '확인을 위한 비밀번호';

  @override
  String get deleteFailed => '계정을 삭제하지 못했어요. 다시 시도해 주세요.';

  @override
  String get deleteForever => '영구 삭제';

  @override
  String get language => '언어';

  @override
  String get languageDevice => '기기와 같게';

  @override
  String get languageHint => '제목은 영어로 표시돼요. 설명은 TheTVDB에 있으면 내 언어로 나와요.';

  @override
  String get commentLanguages => '댓글 언어 고르기';

  @override
  String get commentLanguagesHint => '기본으로 영어와 기기 언어의 댓글이 보여요';

  @override
  String get theme => '테마';

  @override
  String get themeSystem => '기기 설정에 맞추기';

  @override
  String get themeLight => '라이트 모드';

  @override
  String get themeDark => '다크 모드';

  @override
  String get accentColour => '강조 색';

  @override
  String get purple => '보라';

  @override
  String get red => '빨강';

  @override
  String get blue => '파랑';

  @override
  String get green => '초록';

  @override
  String get yellow => '노랑';

  @override
  String get orange => '주황';

  @override
  String get pink => '분홍';

  @override
  String get teal => '청록';

  @override
  String get recommendations => '추천';

  @override
  String get manageDisliked => '싫어하는 시리즈와 영화 관리';

  @override
  String get clearCache => '캐시 지우기';

  @override
  String get cacheCleared => '캐시를 지웠어요';

  @override
  String get tvDataCredit => '시리즈 정보: TheTVDB';

  @override
  String get episodesToDisplay => '표시할 에피소드';

  @override
  String get showingAllNetworks => '모든 방송사 표시 중';

  @override
  String hidingNetworks(Object networks) {
    return '숨김: $networks';
  }

  @override
  String get hideWatched => '본 에피소드 숨기기';

  @override
  String get hideWatchedHint => '봤다고 표시한 에피소드는 공개 예정에서 사라져요';

  @override
  String get notAvailableYet => '아직 쓸 수 없어요. 업데이트로 추가할게요';

  @override
  String get showAll => '모두 보기';

  @override
  String get noNetworks => '아직 방송사가 없어요. 시리즈를 기록하면 방송사가 여기에 나와요.';

  @override
  String get networksHint => '방송사를 끄면 그 에피소드가 공개 예정에서 숨겨져요.';

  @override
  String get networkNothing => '예정 없음';

  @override
  String upcomingEpisodes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '예정된 에피소드 $n개',
    );
    return '$_temp0';
  }

  @override
  String get servicesFailed => '서비스를 불러오지 못했어요. 눌러서 다시 시도하세요.';

  @override
  String servicesIntro(Object country) {
    return '결제하거나 이용하는 서비스를 고르세요. 볼 수 있는 곳에서 먼저 보여요. 국가: $country.';
  }

  @override
  String get notConnected => '연결 안 됨';

  @override
  String get traktPerkSync => '기록, 평점, 목록을 양방향으로 동기화';

  @override
  String get traktPerkDevices => '한 번 연결하면 모든 기기에서 작동';

  @override
  String get traktPerkComments => '모든 작품에서 댓글 읽고 쓰기';

  @override
  String get traktPerkTaste => '취향에 맞는 더 나은 추천';

  @override
  String get connectTrakt => 'Trakt 연결하기';

  @override
  String get traktConnected => 'Trakt를 연결했어요.';

  @override
  String traktConnectedAs(Object name) {
    return '$name(으)로 연결됨';
  }

  @override
  String get traktYourAccount => '내 Trakt 계정';

  @override
  String get syncingNow => '동기화하는 중…';

  @override
  String get notSyncedYet => '아직 동기화하지 않음';

  @override
  String syncedAgo(Object ago) {
    return '$ago 동기화됨';
  }

  @override
  String get syncNow => '지금 동기화';

  @override
  String changesWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '변경 사항 $n개 전송 대기 중',
    );
    return '$_temp0';
  }

  @override
  String get autoSync => '자동 동기화';

  @override
  String get autoSyncOn => '변경 사항은 몇 초 안에 동기화되고, Trakt는 앱을 열 때와 15분마다 확인해요';

  @override
  String get autoSyncOff => '지금 동기화를 누르기 전에는 동기화되지 않아요';

  @override
  String get whatToSync => '동기화할 항목';

  @override
  String get syncHistory => '본 에피소드와 영화';

  @override
  String get ratings => '평점';

  @override
  String get syncRatings => '내 별점(Trakt에서는 1~10)';

  @override
  String get watchlist => '볼 작품 목록';

  @override
  String get syncWatchlist => '나중에 볼 시리즈와 영화';

  @override
  String get stoppedShows => '중단한 시리즈';

  @override
  String get syncStopped => 'Trakt에는 “dropped”로 표시돼요';

  @override
  String get syncFavourites => 'Trakt의 즐겨찾기';

  @override
  String get disconnectTrakt => 'Trakt 연결 해제';

  @override
  String get disconnectTraktQ => 'Trakt 연결을 해제할까요?';

  @override
  String get disconnectTraktBody =>
      'NextCue가 모든 기기에서 Trakt 계정을 더 이상 쓰지 않아요. Trakt의 기록은 그대로 남아요.';

  @override
  String get disconnect => '연결 해제';

  @override
  String get traktDisconnected => 'Trakt 연결을 해제했어요.';

  @override
  String get traktLimitTitle => 'Trakt 앱 수 한도에 도달했어요';

  @override
  String get traktLimitBody =>
      '무료 계정에서 연결할 수 있는 앱 수가 이미 가득 차서 Trakt가 NextCue 연결을 허용하지 않았어요.';

  @override
  String get traktLimitYouCan => 'NextCue를 연결하려면 다음 중 하나를 하세요:';

  @override
  String get traktLimitDisconnect =>
      'trakt.tv에서 안 쓰는 앱의 연결을 해제한 뒤 Trakt 연결하기를 다시 누르세요.';

  @override
  String get traktLimitVip => '또는 더 많은 앱을 연결할 수 있는 Trakt VIP를 이용하세요.';

  @override
  String get manageApps => '연결된 앱 관리';

  @override
  String get learnVip => 'Trakt VIP 알아보기';

  @override
  String get traktSupport =>
      '이 한도 없이 NextCue를 쓰고 싶나요? 후원해 주시면 Trakt 유료 API 비용에 보태어 모두의 한도를 없앨 수 있어요. 후원과 이해에 감사드려요!';

  @override
  String get traktCodeExpired => '코드가 만료되었어요. 다시 시도해 주세요.';

  @override
  String get traktDenied => 'Trakt에서 접근이 거부되었어요.';

  @override
  String get traktConnectTitle => 'Trakt 연결';

  @override
  String traktOpenAndEnter(Object url) {
    return '$url을 열고 이 코드를 입력하세요:';
  }

  @override
  String get traktWindowCloses => '승인하면 이 창이 닫혀요.';

  @override
  String get traktCopyAndOpen => '코드 복사하고 Trakt 열기';

  @override
  String get traktFailed => 'Trakt 로그인에 실패했어요.';

  @override
  String get traktCancelled => 'Trakt 로그인을 취소했어요.';

  @override
  String get traktMismatch => 'Trakt 로그인 정보가 맞지 않아요. 다시 시도해 주세요.';

  @override
  String get traktNotSetUp => 'Trakt가 설정되어 있지 않아요.';

  @override
  String get traktConnectFirst => '먼저 Trakt를 연결하세요.';

  @override
  String get traktBusy => 'Trakt가 바빠요. 잠시 후 다시 시도해 주세요.';

  @override
  String get traktExpired => 'Trakt 로그인이 만료되었어요. 다시 연결하세요.';

  @override
  String traktHttp(Object code) {
    return 'Trakt에서 오류가 발생했어요($code).';
  }

  @override
  String get traktUnreachable => '지금은 Trakt에 연결할 수 없어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get traktAccountLimit => 'Trakt 계정의 한도에 도달했어요. Trakt VIP로 늘릴 수 있어요.';

  @override
  String get traktAppsLimit => 'Trakt 계정의 연결 앱 수가 한도에 도달했어요.';

  @override
  String get traktUnknownTitle => 'Trakt에 아직 이 작품이 없어요.';

  @override
  String get syncTooMany => '지금 요청이 너무 많아요. 곧 다시 동기화할게요.';

  @override
  String get syncProblem => '동기화에 문제가 생겼어요. 자동으로 다시 시도해요.';

  @override
  String get importTitle => '시청 기록을 가져오세요';

  @override
  String get importIntro =>
      '3단계, 5분 정도면 돼요. 가져오기는 Trakt가 하고, NextCue는 Trakt에서 받아 와요.';

  @override
  String get importStep1 => '이전 앱에서 데이터 내보내기';

  @override
  String get importStep1Body =>
      '대부분의 앱에서 기록을 파일로 받을 수 있어요. 아래에서 앱을 고르면 위치를 알려 드려요.';

  @override
  String get importStep2 => 'Trakt에서 파일 가져오기';

  @override
  String get importStep2Body =>
      'trakt.tv에 로그인해 Settings, Data를 차례로 열고 Import에서 이전 앱을 고르세요. 시리즈와 영화는 Trakt가 알아서 맞춰 줘요.';

  @override
  String get importOpenTrakt => 'Trakt 가져오기 열기';

  @override
  String get importStep3Sync => 'NextCue 동기화';

  @override
  String get importStep3Connect => 'NextCue에서 Trakt 연결';

  @override
  String get importStep3SyncBody =>
      '돌아와서 지금 동기화를 누르세요. Trakt의 기록, 평점, 목록이 여기 기록과 합쳐져요. 삭제되는 것은 없어요.';

  @override
  String get importStep3ConnectBody =>
      '설정에서 Trakt를 연결하세요. 처음 연결할 때 Trakt의 기록, 평점, 목록이 여기 기록과 합쳐져요. 삭제되는 것은 없어요.';

  @override
  String get importNote =>
      '양이 많으면 Trakt 처리에 시간이 걸릴 수 있어요. 빠진 것이 있으면 나중에 다시 동기화하세요.';

  @override
  String get importSyncing => 'Trakt와 동기화하는 중…';

  @override
  String get importGoConnect => 'Trakt 연결로 이동';

  @override
  String get importExportData => '내 데이터 내보내기';

  @override
  String get importSaved => 'history.csv 저장됨';

  @override
  String get importApps => '앱';

  @override
  String get importData => '데이터';

  @override
  String get importWord => '가져오기';

  @override
  String get connected => '연결됨';

  @override
  String get importTvTime =>
      'TV Time에 내 데이터 사본을 요청하세요(설정 또는 고객지원 페이지의 “download my data”). 이메일로 파일을 보내 줘요.';

  @override
  String get importLetterboxd =>
      'Settings, Import & Export, Export your data 순서로 누르세요.';

  @override
  String get importImdb => 'Ratings 또는 Watchlist, 메뉴, Export 순서로 누르세요.';

  @override
  String get importNetflix =>
      'Account, Profile, Viewing activity, Download all(페이지 맨 아래) 순서로 누르세요.';

  @override
  String get statEpisodeTime => '에피소드 시청 시간';

  @override
  String get statEpisodes => '본 에피소드 합계';

  @override
  String statAcross(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '시리즈 $n편에서',
    );
    return '$_temp0';
  }

  @override
  String get statMostWatched => '가장 많이 본 시리즈';

  @override
  String get statShowsByStatus => '상태별 시리즈';

  @override
  String get statAddedShows => '추가한 시리즈';

  @override
  String get statInLibrary => '내 라이브러리';

  @override
  String get statMovieTime => '영화 시청 시간';

  @override
  String statOfLibrary(Object n) {
    return '라이브러리 $n편 중';
  }

  @override
  String get statMoviesByStatus => '상태별 영화';

  @override
  String get statNothing => '아직 기록한 작품이 없어요.';

  @override
  String get advertisement => '광고';

  @override
  String get sponsored => '스폰서';
}
