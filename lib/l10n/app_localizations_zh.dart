// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get cancel => '取消';

  @override
  String get close => '关闭';

  @override
  String get save => '保存';

  @override
  String get remove => '移除';

  @override
  String get undo => '撤销';

  @override
  String get skip => '跳过';

  @override
  String get back => '返回';

  @override
  String get add => '添加';

  @override
  String get share => '分享';

  @override
  String get reload => '重新加载';

  @override
  String get loading => '加载中…';

  @override
  String get notSet => '未设置';

  @override
  String get loadingFailed => '加载失败。';

  @override
  String get errorTryAgain => '出了点问题，请重试。';

  @override
  String errorWithCode(Object code) {
    return '没有成功（$code），请重试。';
  }

  @override
  String get unknown => '未知';

  @override
  String get show => '剧集';

  @override
  String get shows => '剧集';

  @override
  String get movie => '电影';

  @override
  String get movies => '电影';

  @override
  String get series => '剧集';

  @override
  String get explore => '探索';

  @override
  String get profile => '我的';

  @override
  String get settings => '设置';

  @override
  String get email => '邮箱';

  @override
  String get password => '密码';

  @override
  String get username => '用户名';

  @override
  String get country => '国家/地区';

  @override
  String get comments => '评论';

  @override
  String get privacy => '隐私';

  @override
  String get today => '今天';

  @override
  String get yesterday => '昨天';

  @override
  String get earlier => '更早';

  @override
  String get justNow => '刚刚';

  @override
  String minutesAgo(Object n) {
    return '$n 分钟前';
  }

  @override
  String hoursAgo(Object n) {
    return '$n 小时前';
  }

  @override
  String daysAgo(Object n) {
    return '$n 天前';
  }

  @override
  String monthsAgo(Object n) {
    return '$n 个月前';
  }

  @override
  String get nowShort => '现在';

  @override
  String minutesShort(Object n) {
    return '$n 分钟';
  }

  @override
  String hoursShort(Object n) {
    return '$n 小时';
  }

  @override
  String daysShort(Object n) {
    return '$n 天';
  }

  @override
  String showsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 部剧集',
    );
    return '$_temp0';
  }

  @override
  String moviesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 部电影',
    );
    return '$_temp0';
  }

  @override
  String episodeN(Object n) {
    return '第 $n 集';
  }

  @override
  String seasonN(Object n) {
    return '第 $n 季';
  }

  @override
  String seasonsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '共 $n 季',
    );
    return '$_temp0';
  }

  @override
  String get watching => '在看';

  @override
  String get planToWatch => '想看';

  @override
  String get completed => '看完';

  @override
  String get stopped => '弃剧';

  @override
  String get notStarted => '未开始';

  @override
  String get watchLater => '稍后观看';

  @override
  String get notAdded => '未添加';

  @override
  String get newEpisode => '新一集';

  @override
  String get statusEnded => '已完结';

  @override
  String get statusContinuing => '连载中';

  @override
  String get statusUpcoming => '即将上映';

  @override
  String get statusReleased => '已上映';

  @override
  String get statusAnnounced => '已公布';

  @override
  String get statusInProduction => '制作中';

  @override
  String get statusCancelled => '已取消';

  @override
  String get genreAction => '动作';

  @override
  String get genreAdventure => '冒险';

  @override
  String get genreAnimation => '动画';

  @override
  String get genreAnime => '动漫';

  @override
  String get genreChildren => '儿童';

  @override
  String get genreComedy => '喜剧';

  @override
  String get genreCrime => '犯罪';

  @override
  String get genreDocumentary => '纪录片';

  @override
  String get genreDrama => '剧情';

  @override
  String get genreFamily => '家庭';

  @override
  String get genreFantasy => '奇幻';

  @override
  String get genreFood => '美食';

  @override
  String get genreGameShow => '游戏节目';

  @override
  String get genreHistory => '历史';

  @override
  String get genreHorror => '恐怖';

  @override
  String get genreMartialArts => '武术';

  @override
  String get genreMiniSeries => '迷你剧';

  @override
  String get genreMusic => '音乐';

  @override
  String get genreMusical => '音乐剧';

  @override
  String get genreMystery => '悬疑';

  @override
  String get genreNews => '新闻';

  @override
  String get genrePsychological => '心理';

  @override
  String get genreReality => '真人秀';

  @override
  String get genreRomance => '爱情';

  @override
  String get genreSciFi => '科幻';

  @override
  String get genreSliceOfLife => '日常';

  @override
  String get genreSoap => '肥皂剧';

  @override
  String get genreSport => '体育';

  @override
  String get genreSupernatural => '超自然';

  @override
  String get genreSuspense => '悬念';

  @override
  String get genreTalkShow => '脱口秀';

  @override
  String get genreThriller => '惊悚';

  @override
  String get genreTravel => '旅行';

  @override
  String get genreWar => '战争';

  @override
  String get genreWestern => '西部';

  @override
  String get introTitle1a => '聪明追剧。';

  @override
  String get introTitle1b => '下一集心中有数。';

  @override
  String get introBody1 => 'NextCue 是你的剧集和电影之家，让你随时清楚知道接下来该看哪一集。';

  @override
  String get introTitle2a => '一滑，看过。';

  @override
  String get introTitle2b => '搞定。';

  @override
  String get introBody2 => '滑一下就标记为看过，反向滑动即可撤销。跟上进度从未如此之快。';

  @override
  String get introTitle3a => '选不出来？';

  @override
  String get introTitle3b => '转一转。';

  @override
  String get introBody3 => '让转盘或抛硬币从你的片单里挑出今晚看什么，把时间花在观看上，而不是挑选上。';

  @override
  String get introTitle4a => '你的片架。';

  @override
  String get introTitle4b => '你的数据。';

  @override
  String get introBody4 => '看完的作品会摆上收藏架，你看的每一集都会变成你专属的统计和图表。';

  @override
  String get introContinue => '继续';

  @override
  String get introJoin => '加入';

  @override
  String introLegal(Object terms, Object privacy) {
    return '继续即表示你同意$terms和$privacy。';
  }

  @override
  String get introTerms => '使用条款';

  @override
  String get introPrivacy => '隐私政策';

  @override
  String get tagline => '追踪每一部剧，一集不漏。';

  @override
  String get displayName => '显示名称';

  @override
  String get logIn => '登录';

  @override
  String get register => '注册';

  @override
  String get createAccount => '创建账号';

  @override
  String get continueWithApple => '使用 Apple 继续';

  @override
  String get continueWithGoogle => '使用 Google 继续';

  @override
  String get forgotPassword => '忘记密码？';

  @override
  String get enterEmailFirst => '请先在上方填写邮箱，再点一次。';

  @override
  String resetLinkSent(Object email) {
    return '如果 $email 有对应账号，重置链接已经发出。';
  }

  @override
  String get haveAccount => '已有账号？';

  @override
  String get noAccount => '还没有账号？';

  @override
  String get tryDemo => '试用演示版';

  @override
  String get tryDemoHint => '预先装好剧集的账号，随便逛逛';

  @override
  String get hidePassword => '隐藏密码';

  @override
  String get showPassword => '显示密码';

  @override
  String get ruleLength => '至少 8 个字符';

  @override
  String get ruleUpper => '一个大写字母';

  @override
  String get ruleLower => '一个小写字母';

  @override
  String get ruleNumber => '一个数字';

  @override
  String get ruleNoName => '不含你的名字或邮箱';

  @override
  String passwordNeeds(Object rules) {
    return '密码需要：$rules。';
  }

  @override
  String get authNeedsOnline => '此功能需要在线账号。';

  @override
  String get authCancelled => '已取消登录。';

  @override
  String get authInvalidEmail => '请输入有效的邮箱地址。';

  @override
  String get authShortPassword => '密码至少需要 6 个字符。';

  @override
  String get authEmailTaken => '该邮箱已有账号。';

  @override
  String get authNoAccount => '没有找到该邮箱的账号，请先注册。';

  @override
  String get authWrongPassword => '密码不正确。';

  @override
  String get authNotSignedIn => '尚未登录。';

  @override
  String get authGoogleFailed => 'Google 登录失败，请重试。';

  @override
  String get authNotAllowedHere => '无法从此地址登录。';

  @override
  String get authWeakPassword => '这个密码太弱了。';

  @override
  String get authLinkUsed => '该链接已过期或已被使用，请重新获取邮件。';

  @override
  String get authLoginAgain => '为了安全，请先退出登录，再重新登录后重试。';

  @override
  String get authEmailSentRecently => '刚刚已发送过邮件，请查看收件箱或等一分钟。';

  @override
  String get authWrongLogin => '邮箱或密码不正确。';

  @override
  String get authDisabled => '该账号已被停用。';

  @override
  String get authTooManyTries => '尝试次数过多，请稍后再试。';

  @override
  String get authNoConnection => '没有网络连接，请检查网络后重试。';

  @override
  String get authMethodOff => '应用尚未启用这种登录方式。';

  @override
  String get authUsePassword => '该邮箱已有账号，请用密码登录。';

  @override
  String get authAllowPopups => '请允许本站弹出窗口，然后重试。';

  @override
  String get authEmailConfirmed => '邮箱已确认，请登录以继续。';

  @override
  String get authNameLength => '名称需为 1 到 40 个字符。';

  @override
  String get authSessionExpired => '登录已过期，请重新登录。';

  @override
  String get emailNotSent => '邮件发送失败，请重试。';

  @override
  String get codeNotSent => '验证码发送失败。';

  @override
  String get codeNotChecked => '无法核对验证码，请重试。';

  @override
  String codeWait(Object seconds) {
    return '请等待 $seconds 秒后再获取新的验证码。';
  }

  @override
  String get codeTooManyToday => '今天获取的验证码过多，请明天再试。';

  @override
  String get codeAskFirst => '请先获取新的验证码。';

  @override
  String get codeExpiredAsk => '该验证码已过期，请重新获取。';

  @override
  String get codeTooManyTries => '错误次数过多，请获取新的验证码。';

  @override
  String codeWrong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '验证码不正确，还可以试 $n 次。',
    );
    return '$_temp0';
  }

  @override
  String get verifyTitle => '确认你的邮箱';

  @override
  String get verifySixDigits => '请输入完整的 6 位验证码。';

  @override
  String get verifyYourAddress => '你的邮箱';

  @override
  String verifyCodeResent(Object email) {
    return '新的验证码已发送到 $email。';
  }

  @override
  String verifyLinkResent(Object email, Object button) {
    return '确认链接已发送到 $email。打开链接后，请点“$button”。';
  }

  @override
  String verifyLinkIntro(Object email) {
    return '我们已将确认链接发送到 $email。请在此设备上打开，然后返回这里。没收到的话，请查看垃圾邮件。';
  }

  @override
  String verifyCodeIntro(Object email) {
    return '我们已将 6 位验证码发送到 $email，请在下方输入。没收到的话，请查看垃圾邮件。';
  }

  @override
  String get verifyOpenedLink => '我已打开链接';

  @override
  String get verifyNotYet => '尚未确认，请先打开邮件中的链接。';

  @override
  String get confirm => '确认';

  @override
  String verifySendAgainIn(Object seconds) {
    return '$seconds 秒后可重新发送';
  }

  @override
  String get verifySendAgain => '重新发送邮件';

  @override
  String get verifyOtherAccount => '使用其他账号';

  @override
  String get watchList => '片单';

  @override
  String get upcoming => '即将播出';

  @override
  String get watchlistEmpty => '你的片单是空的！';

  @override
  String get watchlistEmptyHint => '添加你想看的剧集。';

  @override
  String get browseAllShows => '浏览全部剧集';

  @override
  String get browseAllMovies => '浏览全部电影';

  @override
  String get continueWatching => '继续观看';

  @override
  String get staleShows => '有段时间没看了';

  @override
  String get allFiltered => '全部被筛选掉了';

  @override
  String get allFilteredHint => '可在“设置 > 即将播出”中更改电视网筛选。';

  @override
  String get filterNetworks => '筛选电视网';

  @override
  String get nothingUpcoming => '暂时没有即将播出的内容！';

  @override
  String get nothingUpcomingHint => '你追踪的剧集会在这里显示新集。';

  @override
  String get thisWeek => '本周';

  @override
  String get later => '以后';

  @override
  String get scrollUpForHistory => '向上滚动查看最近看过的';

  @override
  String get nothingAiring => '这一天没有播出内容。';

  @override
  String caughtUpCount(Object n) {
    return '已全部看完（$n）';
  }

  @override
  String get allCaughtUp => '已全部看完';

  @override
  String unwatchedSnack(Object title, Object episode) {
    return '$title $episode 已标记为未看';
  }

  @override
  String watchedSnack(Object title, Object episode) {
    return '$title $episode 已标记为看过';
  }

  @override
  String get latest => '最新';

  @override
  String get days => '天后';

  @override
  String get unwatch => '设为未看';

  @override
  String get upcomingMoviesEmpty => '没有即将上映的电影！';

  @override
  String get upcomingMoviesHint => '添加你想看的电影。';

  @override
  String get watchNext => '接下来看';

  @override
  String get watchHistory => '观看记录';

  @override
  String get historyEmpty => '还没有看过任何内容。\n你勾选的剧集会显示在这里，点错了也能撤销。';

  @override
  String historyLast(Object n) {
    return '最近看的 $n 集';
  }

  @override
  String get historyAll => '这就是你看过的全部';

  @override
  String historySeeAll(Object n) {
    return '查看全部记录（$n）';
  }

  @override
  String watchedAgo(Object ago) {
    return '$ago看过';
  }

  @override
  String get markNotWatched => '标记为未看';

  @override
  String get markedNotWatched => '已标记为未看';

  @override
  String markEpisodeWatched(Object episode) {
    return '将 $episode 标记为看过';
  }

  @override
  String get unwatchLast => '撤销最后一集';

  @override
  String markAllWatched(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '将全部 $n 集标记为看过',
    );
    return '$_temp0';
  }

  @override
  String get clearHistoryOfTitle => '清除此作品的观看记录';

  @override
  String get addFavourite => '添加到收藏';

  @override
  String get removeFavourite => '取消收藏';

  @override
  String shelfFull(Object n) {
    return '收藏架已满（$n），请先取下一部。';
  }

  @override
  String get openDetails => '打开详情';

  @override
  String get removeFromLists => '从我的片单移除';

  @override
  String episodesOf(Object watched, Object total) {
    return '$watched/$total 集';
  }

  @override
  String episodesWatchedOf(Object watched, Object total) {
    return '已看 $watched/$total 集';
  }

  @override
  String get status => '状态';

  @override
  String removedFromLists(Object title) {
    return '已将 $title 从片单移除';
  }

  @override
  String addedToPlan(Object title) {
    return '已将 $title 添加到“想看”';
  }

  @override
  String get removeShowQ => '移除这部剧集？';

  @override
  String get removeMovieQ => '移除这部电影？';

  @override
  String removeManyQ(Object titles) {
    return '移除 $titles？';
  }

  @override
  String removeSure(Object titles) {
    return '确定要从片库中移除 $titles 吗？';
  }

  @override
  String removeKeepQ(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '你已看过 $n 集。',
    );
    return '$_temp0要保留在观看记录和统计中，还是一并删除？';
  }

  @override
  String get keepHistory => '保留记录';

  @override
  String get deleteEpisodes => '删除剧集记录';

  @override
  String removedTitles(Object titles) {
    return '已移除 $titles';
  }

  @override
  String removedTitlesHistory(Object titles) {
    return '已移除 $titles 及其看过的剧集';
  }

  @override
  String get upNext => '下一集';

  @override
  String episodeMarkedWatched(Object episode) {
    return '$episode 已标记为看过';
  }

  @override
  String get markWatched => '标记为看过';

  @override
  String get markedWatched => '已标记为看过';

  @override
  String get watchedRewind => '看完了，别忘了倒带。';

  @override
  String get tape => '录像带';

  @override
  String get tapeHint => '双击查看';

  @override
  String get tapeTurnHint => '录像带。左右拖动可旋转。';

  @override
  String get tapeTurned => '已旋转';

  @override
  String get tapeFront => '正面';

  @override
  String get tapeSpine => '侧脊';

  @override
  String get tapeOpenSide => '开口侧，录像带标签';

  @override
  String get tapeBack => '背面';

  @override
  String tapeDegrees(Object n) {
    return '$n 度';
  }

  @override
  String tapeNext(Object episode) {
    return '下一集 $episode';
  }

  @override
  String get favourites => '收藏';

  @override
  String get favouritesEmpty => '点剧集或电影上的爱心，把它的录像带放上片架。';

  @override
  String get about => '简介';

  @override
  String get episodes => '剧集';

  @override
  String get more => '更多';

  @override
  String get startWatching => '开始看';

  @override
  String get customize => '自定义';

  @override
  String get takeOffShelf => '从片架取下';

  @override
  String get addToShelf => '放上收藏架';

  @override
  String get stopWatching => '不再观看';

  @override
  String get removeShow => '移除剧集';

  @override
  String get removeMovie => '移除电影';

  @override
  String shareTitle(Object title) {
    return '$title，我正在 NextCue 上追踪';
  }

  @override
  String get copied => '已复制到剪贴板';

  @override
  String get changePoster => '更换海报';

  @override
  String get changeBanner => '更换横幅';

  @override
  String get cast => '演员';

  @override
  String get peopleAlsoWatched => '看过的人也看了';

  @override
  String get whereToWatch => '在哪看';

  @override
  String get lookingUp => '查询中…';

  @override
  String get offersFailed => '暂时无法查询，请稍后再试。';

  @override
  String notOnJustWatch(Object country) {
    return 'JustWatch 上没有 $country 的信息';
  }

  @override
  String get dataFromJustWatch => '数据来自 JustWatch';

  @override
  String get offerStream => '订阅';

  @override
  String get offerFree => '免费';

  @override
  String get offerRent => '租借';

  @override
  String get offerBuy => '购买';

  @override
  String get offerYours => '已订阅';

  @override
  String get offerYourService => '你的服务';

  @override
  String get askInterestShow => '这部剧集最吸引你的是什么？';

  @override
  String get askInterestMovie => '这部电影最吸引你的是什么？';

  @override
  String get pickAny => '可多选';

  @override
  String get interestCast => '演员';

  @override
  String get interestPremise => '故事设定';

  @override
  String get interestCreators => '主创';

  @override
  String get interestNetwork => '电视网/平台';

  @override
  String get interestStudio => '制作公司';

  @override
  String get interestFranchise => '系列或宇宙';

  @override
  String get interestReviews => '评价';

  @override
  String get interestFriend => '朋友推荐';

  @override
  String get askRecommend => '你会推荐它吗？';

  @override
  String get yes => '会';

  @override
  String get maybe => '也许';

  @override
  String get no => '不会';

  @override
  String get showInfo => '剧集信息';

  @override
  String get movieInfo => '电影信息';

  @override
  String addedByShow(Object n) {
    return '$n 人添加了这部剧集';
  }

  @override
  String addedByMovie(Object n) {
    return '$n 人添加了这部电影';
  }

  @override
  String traktRating(Object rating, Object votes) {
    return 'Trakt 评分 $rating/10，共 $votes 票';
  }

  @override
  String get continueTracking => '继续追踪';

  @override
  String get allEpisodes => '全部剧集';

  @override
  String markedUnwatchedX(Object what) {
    return '$what 已标记为未看';
  }

  @override
  String markedWatchedX(Object what) {
    return '$what 已标记为看过';
  }

  @override
  String get whereWatched => '你在哪里看的？';

  @override
  String get whereTheater => '电影院';

  @override
  String get whereOther => '其他';

  @override
  String get whereUnofficial => '非官方';

  @override
  String get rateShow => '为这部剧集评分';

  @override
  String get rateMovie => '为这部电影评分';

  @override
  String get showRating => '剧集评分';

  @override
  String get movieRating => '电影评分';

  @override
  String get noArtwork => '没有其他图片可用。';

  @override
  String get posterUpdated => '海报已更换';

  @override
  String get bannerUpdated => '横幅已更换';

  @override
  String get selected => '已选';

  @override
  String get spoilersAhead => '剧透警告';

  @override
  String get spoilersBody =>
      '你还没有把这一集标记为看过，而讨论区会聊到这一集的所有内容。\n\n请先标记为看过，或者自担风险偷看一眼。';

  @override
  String get notYet => '还没看';

  @override
  String get peekAnyway => '还是要看';

  @override
  String get markAsWatched => '标记为看过';

  @override
  String get watched => '看过';

  @override
  String get notWatched => '未看';

  @override
  String get markToRate => '标记为看过后，即可评分、表达感受并选出你最喜欢的角色。';

  @override
  String get watchedOn => '观看设备';

  @override
  String get devicePhone => '手机';

  @override
  String get deviceTablet => '平板';

  @override
  String get deviceLaptop => '电脑';

  @override
  String get rateBad => '差';

  @override
  String get rateOk => '一般';

  @override
  String get rateGood => '不错';

  @override
  String get rateGreat => '很棒';

  @override
  String get rateWow => '绝了';

  @override
  String get rateEpisode => '为这一集评分';

  @override
  String get episodeRating => '单集评分';

  @override
  String get rating => '评分';

  @override
  String get notRated => '未评分';

  @override
  String starsOf(Object n) {
    return '$n/5 星';
  }

  @override
  String get howFeel => '你的感受如何？';

  @override
  String get feelShocked => '震惊';

  @override
  String get feelFrustrated => '沮丧';

  @override
  String get feelSad => '难过';

  @override
  String get feelReflective => '沉思';

  @override
  String get feelTouched => '感动';

  @override
  String get feelAmused => '好笑';

  @override
  String get feelScared => '害怕';

  @override
  String get feelBored => '无聊';

  @override
  String get feelUnderstood => '共鸣';

  @override
  String get feelThrilled => '激动';

  @override
  String get feelConfused => '困惑';

  @override
  String get feelTense => '紧张';

  @override
  String get favoriteQ => '你最喜欢谁？';

  @override
  String get episodeInfo => '本集信息';

  @override
  String get noSynopsis => '暂无简介。';

  @override
  String get pullForDiscussion => '向上拉进入讨论';

  @override
  String get discussionLocked => '讨论已锁定';

  @override
  String get discussionLockedHint => '请先看完这一集，这里有剧透。';

  @override
  String get unlockDiscussion => '解锁讨论';

  @override
  String get discussion => '讨论';

  @override
  String get write => '写评论';

  @override
  String get commentsFailed => '评论加载失败，请稍后再试。';

  @override
  String get noEpisodeComments => '这一集还没有评论。';

  @override
  String get commentMinWords => '请至少写 5 个词。';

  @override
  String get commentDemo => '评论需要你自己的账号，演示账号仅供体验。';

  @override
  String get commentConnectTitle => '连接 Trakt 参与讨论';

  @override
  String get commentConnectBody => '评论、回复和点赞会通过你的 Trakt 账号发布，在设置中连接一次即可。';

  @override
  String get notNow => '以后再说';

  @override
  String get openSettings => '打开设置';

  @override
  String get postFailed => '发布失败，请重试。';

  @override
  String get addComment => '添加评论';

  @override
  String replyTo(Object user) {
    return '回复 $user';
  }

  @override
  String get commentRules => '将以英文发布到 Trakt，至少 5 个词。';

  @override
  String get commentHint => '你觉得怎么样？';

  @override
  String commentReview(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 个词',
    );
    return '$_temp0：Trakt 会将其作为影评发布。';
  }

  @override
  String get containsSpoilers => '包含剧透';

  @override
  String get containsSpoilersHint => '其他人点开后才能看到。';

  @override
  String get posting => '发布中…';

  @override
  String get post => '发布';

  @override
  String get fromTrakt => '来自 Trakt';

  @override
  String get writeComment => '写评论';

  @override
  String get sortBy => '排序';

  @override
  String get popular => '热门';

  @override
  String get newest => '最新';

  @override
  String get noComments => '还没有评论。';

  @override
  String get spoilerTap => '剧透 · 点按显示';

  @override
  String get review => '影评';

  @override
  String ratedOf(Object n) {
    return '评分 $n/10';
  }

  @override
  String get like => '赞';

  @override
  String get unlike => '取消赞';

  @override
  String get reply => '回复';

  @override
  String get repliesFailed => '回复加载失败。';

  @override
  String repliesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 条回复',
    );
    return '$_temp0';
  }

  @override
  String get traktUser => 'Trakt 用户';

  @override
  String get feed => '动态';

  @override
  String get discover => '发现';

  @override
  String get activity => '活动';

  @override
  String get search => '搜索';

  @override
  String get searchShowsMovies => '搜索剧集和电影';

  @override
  String get showsAndMovies => '剧集和电影';

  @override
  String get users => '用户';

  @override
  String get groups => '群组';

  @override
  String get keepTyping => '继续输入…';

  @override
  String get sorry => '很抱歉！';

  @override
  String noMatchesFor(Object query) {
    return '没有找到与“$query”匹配的内容';
  }

  @override
  String get noMatches => '没有结果';

  @override
  String get trendingFallback => '本周 NextCue 上的热门作品。';

  @override
  String get tasteProfile => '你的口味';

  @override
  String get tastePersonalise => '定制你的推荐';

  @override
  String get tasteIn30s => '30 秒告诉我们你喜欢什么';

  @override
  String favouritesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 部最爱',
    );
    return '$_temp0';
  }

  @override
  String get topShowsForYou => '为你精选的剧集';

  @override
  String get moviesForYou => '为你推荐的电影';

  @override
  String get mostAnticipated => '最受期待的剧集';

  @override
  String get trendingMovies => '热门电影';

  @override
  String get decideForMe => '选不出来？帮你选';

  @override
  String decideCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '从你的 $n 部剧集中抽一部',
    );
    return '$_temp0';
  }

  @override
  String get decideNeedsTwo => '请先在片单中添加至少 2 部剧集';

  @override
  String watchedByCount(Object n) {
    return '$n 人看过';
  }

  @override
  String get browse => '浏览';

  @override
  String get tvShows => '剧集';

  @override
  String get browseFailed => '作品加载失败。';

  @override
  String get browseEmpty => '现在没有可浏览的内容。';

  @override
  String get decide => '帮我选';

  @override
  String get decideEmpty => '请先在片单中\n添加至少 2 部剧集。';

  @override
  String get flipAgain => '再抛一次';

  @override
  String get spinAgain => '再转一次';

  @override
  String get rollAgain => '再抽一次';

  @override
  String get pickIs => '选中的是…';

  @override
  String get spinning => '转动中…';

  @override
  String get flickWheel => '拨动转盘或点“转动”';

  @override
  String get spin => '转动';

  @override
  String showsInDrum(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '抽奖箱里有 $n 部剧集',
    );
    return '$_temp0';
  }

  @override
  String get rolling => '抽取中…';

  @override
  String get roll => '抽取';

  @override
  String get flipping => '抛掷中…';

  @override
  String get flip => '抛硬币';

  @override
  String get tonightWatching => '今晚就看';

  @override
  String get collection => '收藏';

  @override
  String get noTapes => '还没有录像带';

  @override
  String get noTapesHint => '追踪剧集和电影，把片架填满。';

  @override
  String tapesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 盒录像带',
    );
    return '$_temp0';
  }

  @override
  String shelfRange(Object from, Object to, Object total) {
    return '$from–$to/$total';
  }

  @override
  String selectedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已选 $n 部',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => '清除选择';

  @override
  String get listView => '列表视图';

  @override
  String get tileView => '平铺视图';

  @override
  String get noShowsYet => '还没有剧集';

  @override
  String get noMoviesYet => '还没有电影';

  @override
  String get addShowsHint => '在“探索”中添加剧集，就会显示在这里。';

  @override
  String get addMoviesHint => '在“探索”中添加电影，就会显示在这里。';

  @override
  String removeTitles(Object titles) {
    return '移除 $titles';
  }

  @override
  String get selectForRemoval => '选择以移除';

  @override
  String watchedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已看 $n 集',
    );
    return '$_temp0';
  }

  @override
  String get next => '下一步';

  @override
  String get showMyPicks => '查看我的推荐';

  @override
  String get quizGenresTitle => '你喜欢看什么？';

  @override
  String get quizGenresHint => '想选多少都行，NextCue 会据此推荐。';

  @override
  String get quizPlenty => '已经足够了，我们了解你的口味了。';

  @override
  String get quizTap => '点一部作品，我们会推荐几部类似的。';

  @override
  String quizProgress(Object percent) {
    return '口味了解度 $percent%。可以继续，也可以随时结束。';
  }

  @override
  String get quizTitlesTitle => '选几部你喜欢的';

  @override
  String get quizTitlesHint => '点选你喜欢的剧集和电影。';

  @override
  String get quizThreeBest => '三部或以上效果最好。';

  @override
  String quizPicked(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已选 $n 部。',
    );
    return '$_temp0';
  }

  @override
  String likeTitle(Object title) {
    return '类似 $title';
  }

  @override
  String get tasteIntro => 'NextCue 会从你喜欢、评分和观看的内容中学习。在这里微调，“探索”中的推荐会立即更新。';

  @override
  String get tasteWeThink => '我们猜你喜欢';

  @override
  String get tasteGenres => '你的类型';

  @override
  String get tasteLoved => '你喜欢的作品';

  @override
  String get tasteLovedEmpty => '添加你喜欢的作品，我们会找到更多类似的。';

  @override
  String get tasteNotForYou => '不适合你';

  @override
  String get tasteNotForYouEmpty => '这里的作品以及类似作品会减少显示。';

  @override
  String get tasteAlso => '还会参考';

  @override
  String tasteSourceRated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '你评 8 分或以上的 $n 部作品',
    );
    return '$_temp0';
  }

  @override
  String get tasteSourceWatched => '你看得最多的剧集';

  @override
  String get tasteSourceTrakt => 'Trakt 的个人推荐（连接 Trakt 后）';

  @override
  String get tasteStart => '先在下方选几个类型或作品吧。';

  @override
  String tasteLess(Object genres) {
    return '不太喜欢：$genres';
  }

  @override
  String removeTitle(Object title) {
    return '移除 $title';
  }

  @override
  String get tasteAddLoved => '你喜欢的剧集或电影';

  @override
  String get tasteAddNot => '不适合你的剧集或电影';

  @override
  String get guest => '访客';

  @override
  String get tvTime => '剧集时长';

  @override
  String get episodesWatched => '看过的集数';

  @override
  String get movieTime => '电影时长';

  @override
  String get moviesWatched => '看过的电影';

  @override
  String get favouritesShelf => '收藏架';

  @override
  String get stats => '统计';

  @override
  String get trackShowsHint => '追踪剧集后会显示在这里';

  @override
  String get trackMoviesHint => '追踪电影后会显示在这里';

  @override
  String get edit => '编辑';

  @override
  String get inviteText => '来 NextCue 和我一起追剧吧！';

  @override
  String get inviteCopied => '邀请已复制';

  @override
  String get helpCenter => '帮助中心';

  @override
  String get helpText =>
      '• 点剧集旁的勾，即可标记为看过。\n• 长按剧集或电影，可打开快捷操作。\n• 下拉片单，可查看并撤销观看记录。\n• 点“探索”中的 + 按钮，可将作品添加到“想看”。';

  @override
  String get helpCredit => '作品数据由 TheTVDB 提供。';

  @override
  String get gotIt => '知道了';

  @override
  String get following => '关注';

  @override
  String get followers => '粉丝';

  @override
  String get months => '月';

  @override
  String get daysAmount => '天';

  @override
  String get hours => '小时';

  @override
  String get searchFollowing => '搜索已关注的人';

  @override
  String get peopleYouFollow => '你关注的人';

  @override
  String get followsYou => '关注了你';

  @override
  String get follow => '关注';

  @override
  String get notifications => '通知';

  @override
  String get editProfile => '编辑资料';

  @override
  String get female => '女';

  @override
  String get male => '男';

  @override
  String get nonBinary => '非二元';

  @override
  String get otherGender => '其他';

  @override
  String get preferNotToSay => '不愿透露';

  @override
  String get birthYear => '出生年份';

  @override
  String get gender => '性别';

  @override
  String get personalInfo => '个人信息';

  @override
  String get onlyYouSee => '只有你能看到。';

  @override
  String get saving => '保存中…';

  @override
  String get removing => '移除中…';

  @override
  String get coverUpdated => '封面已更换';

  @override
  String get demoReadOnly => '演示资料无法编辑。';

  @override
  String get demoReadOnlyHint => '创建免费账号，即可设置自己的头像和封面。';

  @override
  String get coverPhoto => '封面图片';

  @override
  String get coverSet => '来自你的某部作品';

  @override
  String get coverHint => '从你的剧集和电影中选择图片';

  @override
  String get searchCountries => '搜索国家/地区';

  @override
  String get chooseTitle => '选择作品';

  @override
  String get coverNeedsTitles => '请先添加剧集或电影，封面取自它们的图片。';

  @override
  String get noTvdbArtwork => 'TVDB 暂无此作品的图片。';

  @override
  String artworkN(Object n) {
    return '图片 $n';
  }

  @override
  String get profilePhoto => '头像';

  @override
  String get yourPhoto => '你的照片';

  @override
  String get changePicture => '更换头像';

  @override
  String get photoHintWeb => '选择文件、拖入或粘贴（Ctrl+V）';

  @override
  String get photoHintPhone => '从你的照片中选择';

  @override
  String get pictureUpdated => '头像已更换';

  @override
  String get photosFailed => '无法打开你的照片。';

  @override
  String get checkingPicture => '正在检查你的图片…';

  @override
  String get pictureRules =>
      '你可以使用任何喜欢的图片：自己、宠物、角色或海报。禁止：裸露、色情或血腥内容、自残、仇恨和极端主义标志。';

  @override
  String get pictureChecked => '每张图片在显示前都会由 Cloudflare 自动检查，Cloudflare 不会保留图片。';

  @override
  String get pictureRefused => '图片未通过';

  @override
  String get pictureRefusedNotice => '自动检查并不完美。如果你认为判断有误，可以由人工查看。';

  @override
  String get askForReview => '申请人工审核';

  @override
  String get sendingForReview => '正在提交审核…';

  @override
  String get sentForReview => '已提交审核';

  @override
  String get sentForReviewBody => '已提交审核。通过后会成为你的头像，结果会显示在“头像”一栏。';

  @override
  String get reviewPending => '你上一张图片正在等待人工审核。';

  @override
  String get reviewRejected => '你的图片经人工审核，未获通过。';

  @override
  String get dropPicture => '把图片拖到这里\n或按 Ctrl+V 粘贴';

  @override
  String get noFilePicker => '此浏览器无法打开文件选择器，请把图片拖到这里，或按 Ctrl+V 粘贴。';

  @override
  String get chooseAnother => '换一张';

  @override
  String get chooseFile => '选择文件';

  @override
  String get refusedSexual => '这张图片似乎过于暴露或带有性意味。';

  @override
  String get refusedGore => '这张图片似乎血腥或过于刺激。';

  @override
  String get refusedHate => '这张图片似乎含有极端主义标志。';

  @override
  String get refusedOther => '这张图片不能用作头像。';

  @override
  String get pictureUnreadable => '该文件不是可读取的图片。';

  @override
  String get pictureTooLarge => '这张图片太大了。';

  @override
  String get pictureTooMany => '新图片过多，请明天再试。';

  @override
  String get pictureCheckDown => '现在无法检查图片，请稍后再试。';

  @override
  String get pictureGone => '该图片已失效，请重新上传。';

  @override
  String get profileNeedsOnline => '编辑资料需要在线账号。';

  @override
  String get nextCueUnreachable => '无法连接 NextCue，请检查网络。';

  @override
  String get account => '账号';

  @override
  String get app => '应用';

  @override
  String get identification => '身份信息';

  @override
  String get userId => '用户 ID';

  @override
  String get changePassword => '更改密码';

  @override
  String get currentPassword => '当前密码';

  @override
  String get newPassword => '新密码';

  @override
  String get passwordChanged => '密码已更改';

  @override
  String get connectedApps => '已连接的应用';

  @override
  String get traktDemo => '演示账号无法使用 Trakt。请创建自己的账号来连接。';

  @override
  String get importFromApps => '从其他应用导入';

  @override
  String get importFromAppsHint => '通过 Trakt 导入 TV Time、Letterboxd、IMDb 等应用的记录';

  @override
  String get traktOff => '此版本未配置 Trakt。';

  @override
  String get streamingServices => '流媒体服务';

  @override
  String get myServices => '我的服务';

  @override
  String get pickServices => '选择你在用的服务';

  @override
  String get readPrivacy => '阅读隐私与法律条款';

  @override
  String get privateProfile => '将资料设为私密';

  @override
  String get privateProfileHint => '设为私密后，关注请求需要你批准，只有粉丝能看到你的活动。';

  @override
  String get logOut => '退出登录';

  @override
  String get deleteAccount => '删除账号';

  @override
  String get deleteAccountQ => '删除账号？';

  @override
  String get deleteAccountBody => '你的账号、观看记录、片单和评分将从所有设备上永久删除，且无法恢复。';

  @override
  String get passwordToConfirm => '输入密码以确认';

  @override
  String get deleteFailed => '账号删除失败，请重试。';

  @override
  String get deleteForever => '永久删除';

  @override
  String get language => '语言';

  @override
  String get languageDevice => '跟随此设备';

  @override
  String get languageHint => '片名保持英文。TheTVDB 有相应翻译时，简介会使用你的语言。';

  @override
  String get commentLanguages => '选择评论语言';

  @override
  String get commentLanguagesHint => '默认显示英文和设备语言的评论';

  @override
  String get theme => '主题';

  @override
  String get themeSystem => '跟随设备设置';

  @override
  String get themeLight => '浅色模式';

  @override
  String get themeDark => '深色模式';

  @override
  String get accentColour => '强调色';

  @override
  String get purple => '紫色';

  @override
  String get red => '红色';

  @override
  String get blue => '蓝色';

  @override
  String get green => '绿色';

  @override
  String get yellow => '黄色';

  @override
  String get orange => '橙色';

  @override
  String get pink => '粉色';

  @override
  String get teal => '青色';

  @override
  String get recommendations => '推荐';

  @override
  String get manageDisliked => '管理不喜欢的剧集和电影';

  @override
  String get clearCache => '清除缓存';

  @override
  String get cacheCleared => '缓存已清除';

  @override
  String get tvDataCredit => '剧集数据来自 TheTVDB';

  @override
  String get episodesToDisplay => '显示哪些剧集';

  @override
  String get showingAllNetworks => '显示所有电视网';

  @override
  String hidingNetworks(Object networks) {
    return '已隐藏 $networks';
  }

  @override
  String get hideWatched => '隐藏看过的剧集';

  @override
  String get hideWatchedHint => '标记为看过的剧集会从“即将播出”中消失';

  @override
  String get notAvailableYet => '暂不可用，将在后续更新中推出';

  @override
  String get showAll => '全部显示';

  @override
  String get noNetworks => '还没有电视网。追踪一些剧集后，它们的电视网会显示在这里。';

  @override
  String get networksHint => '关闭某个电视网，即可在“即将播出”中隐藏其剧集。';

  @override
  String get networkNothing => '暂无更新';

  @override
  String upcomingEpisodes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 集即将播出',
    );
    return '$_temp0';
  }

  @override
  String get servicesFailed => '服务加载失败，点按重试。';

  @override
  String servicesIntro(Object country) {
    return '选择你付费或使用的服务，它们会在“在哪看”中优先显示。当前国家/地区：$country。';
  }

  @override
  String get notConnected => '未连接';

  @override
  String get traktPerkSync => '观看记录、评分和片单双向同步';

  @override
  String get traktPerkDevices => '连接一次，所有设备通用';

  @override
  String get traktPerkComments => '阅读和发表每部作品的评论';

  @override
  String get traktPerkTaste => '根据你的口味提供更好的推荐';

  @override
  String get connectTrakt => '连接 Trakt';

  @override
  String get traktConnected => 'Trakt 已连接。';

  @override
  String traktConnectedAs(Object name) {
    return '已连接为 $name';
  }

  @override
  String get traktYourAccount => '你的 Trakt 账号';

  @override
  String get syncingNow => '同步中…';

  @override
  String get notSyncedYet => '尚未同步';

  @override
  String syncedAgo(Object ago) {
    return '$ago已同步';
  }

  @override
  String get syncNow => '立即同步';

  @override
  String changesWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 项更改等待发送',
    );
    return '$_temp0';
  }

  @override
  String get autoSync => '自动同步';

  @override
  String get autoSyncOn => '更改会在几秒内同步，打开应用时以及每 15 分钟会检查一次 Trakt';

  @override
  String get autoSyncOff => '在你点“立即同步”之前不会同步任何内容';

  @override
  String get whatToSync => '同步内容';

  @override
  String get syncHistory => '你看过的剧集和电影';

  @override
  String get ratings => '评分';

  @override
  String get syncRatings => '你的星级评分（Trakt 上为 1–10）';

  @override
  String get watchlist => '待看清单';

  @override
  String get syncWatchlist => '以后要看的剧集和电影';

  @override
  String get stoppedShows => '弃剧';

  @override
  String get syncStopped => '在 Trakt 上显示为“dropped”';

  @override
  String get syncFavourites => '你在 Trakt 上的收藏';

  @override
  String get disconnectTrakt => '断开 Trakt';

  @override
  String get disconnectTraktQ => '断开 Trakt？';

  @override
  String get disconnectTraktBody =>
      'NextCue 将在你的所有设备上停用你的 Trakt 账号。Trakt 上的记录会保留。';

  @override
  String get disconnect => '断开';

  @override
  String get traktDisconnected => 'Trakt 已断开。';

  @override
  String get traktLimitTitle => '已达到 Trakt 应用上限';

  @override
  String get traktLimitBody =>
      '你的 Trakt 账号连接的应用数已达免费账号上限，因此 Trakt 未允许 NextCue 连接。';

  @override
  String get traktLimitYouCan => '要连接 NextCue，你可以：';

  @override
  String get traktLimitDisconnect => '在 trakt.tv 上断开不再使用的应用，然后再次点“连接 Trakt”。';

  @override
  String get traktLimitVip => '或者开通 Trakt VIP，可以连接更多应用。';

  @override
  String get manageApps => '管理已连接的应用';

  @override
  String get learnVip => '了解 Trakt VIP';

  @override
  String get traktSupport =>
      '希望 NextCue 不受此限制？你的支持能帮我们支付 Trakt 的付费 API，从而为所有人解除限制。感谢你的支持与理解！';

  @override
  String get traktCodeExpired => '验证码已过期，请重试。';

  @override
  String get traktDenied => 'Trakt 上拒绝了访问。';

  @override
  String get traktConnectTitle => '连接 Trakt';

  @override
  String traktOpenAndEnter(Object url) {
    return '打开 $url 并输入此代码：';
  }

  @override
  String get traktWindowCloses => '批准后此窗口会自动关闭。';

  @override
  String get traktCopyAndOpen => '复制代码并打开 Trakt';

  @override
  String get traktFailed => 'Trakt 登录失败。';

  @override
  String get traktCancelled => '已取消 Trakt 登录。';

  @override
  String get traktMismatch => 'Trakt 登录信息不匹配，请重试。';

  @override
  String get traktNotSetUp => '尚未配置 Trakt。';

  @override
  String get traktConnectFirst => '请先连接 Trakt。';

  @override
  String get traktBusy => 'Trakt 正忙，请稍后再试。';

  @override
  String get traktExpired => 'Trakt 登录已过期，请重新连接。';

  @override
  String traktHttp(Object code) {
    return 'Trakt 返回了错误（$code）。';
  }

  @override
  String get traktUnreachable => '暂时无法连接 Trakt，请稍后再试。';

  @override
  String get traktAccountLimit => '你的 Trakt 账号已达到此项上限，Trakt VIP 可提高上限。';

  @override
  String get traktAppsLimit => '你的 Trakt 账号已达到连接应用的上限。';

  @override
  String get traktUnknownTitle => 'Trakt 还没有收录此作品。';

  @override
  String get syncTooMany => '当前请求过多，稍后会自动重试同步。';

  @override
  String get syncProblem => '同步出现问题，将自动重试。';

  @override
  String get importTitle => '带上你的观看记录';

  @override
  String get importIntro => '三步，大约五分钟。由 Trakt 负责导入，NextCue 从 Trakt 获取。';

  @override
  String get importStep1 => '从旧应用导出数据';

  @override
  String get importStep1Body => '大多数应用都能把记录下载为文件。在下方选择你的应用，查看在哪里导出。';

  @override
  String get importStep2 => '在 Trakt 导入文件';

  @override
  String get importStep2Body =>
      '登录 trakt.tv，打开 Settings，再打开 Data，在 Import 下选择你的旧应用。Trakt 会自动匹配剧集和电影。';

  @override
  String get importOpenTrakt => '打开 Trakt 导入页';

  @override
  String get importStep3Sync => '同步 NextCue';

  @override
  String get importStep3Connect => '在 NextCue 中连接 Trakt';

  @override
  String get importStep3SyncBody =>
      '回到这里点“立即同步”。NextCue 会把 Trakt 的记录、评分和片单与你在这里追踪的内容合并，不会删除任何内容。';

  @override
  String get importStep3ConnectBody =>
      '在设置中连接 Trakt。首次连接会把 Trakt 的记录、评分和片单与你在这里追踪的内容合并，不会删除任何内容。';

  @override
  String get importNote => '导入量较大时，Trakt 可能需要一些时间处理。如有缺失，请稍后再同步一次。';

  @override
  String get importSyncing => '正在与 Trakt 同步…';

  @override
  String get importGoConnect => '前往连接 Trakt';

  @override
  String get importExportData => '导出我的数据';

  @override
  String get importSaved => 'history.csv 已保存';

  @override
  String get importApps => '应用';

  @override
  String get importData => '数据';

  @override
  String get importWord => '导入';

  @override
  String get connected => '已连接';

  @override
  String get importTvTime =>
      '向 TV Time 申请一份你的数据副本（在设置或其支持页面，“download my data”），他们会通过邮件发送文件。';

  @override
  String get importLetterboxd =>
      '依次打开 Settings、Import & Export、Export your data。';

  @override
  String get importImdb => '打开 Ratings 或 Watchlist，再打开菜单，选择 Export。';

  @override
  String get importNetflix =>
      '依次打开 Account、Profile、Viewing activity，再点 Download all（在页面底部）。';

  @override
  String get statEpisodeTime => '观看剧集的时长';

  @override
  String get statEpisodes => '看过的总集数';

  @override
  String statAcross(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '来自 $n 部剧集',
    );
    return '$_temp0';
  }

  @override
  String get statMostWatched => '看得最多的剧集';

  @override
  String get statShowsByStatus => '按状态统计的剧集';

  @override
  String get statAddedShows => '已添加的剧集';

  @override
  String get statInLibrary => '在你的片库中';

  @override
  String get statMovieTime => '观看电影的时长';

  @override
  String statOfLibrary(Object n) {
    return '片库共 $n 部';
  }

  @override
  String get statMoviesByStatus => '按状态统计的电影';

  @override
  String get statNothing => '还没有追踪任何内容。';

  @override
  String get advertisement => '广告';

  @override
  String get sponsored => '赞助内容';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get cancel => '取消';

  @override
  String get close => '關閉';

  @override
  String get save => '儲存';

  @override
  String get remove => '移除';

  @override
  String get undo => '復原';

  @override
  String get skip => '略過';

  @override
  String get back => '返回';

  @override
  String get add => '加入';

  @override
  String get share => '分享';

  @override
  String get reload => '重新載入';

  @override
  String get loading => '載入中…';

  @override
  String get notSet => '未設定';

  @override
  String get loadingFailed => '載入失敗。';

  @override
  String get errorTryAgain => '發生問題，請再試一次。';

  @override
  String errorWithCode(Object code) {
    return '沒有成功（$code），請再試一次。';
  }

  @override
  String get unknown => '未知';

  @override
  String get show => '影集';

  @override
  String get shows => '影集';

  @override
  String get movie => '電影';

  @override
  String get movies => '電影';

  @override
  String get series => '影集';

  @override
  String get explore => '探索';

  @override
  String get profile => '我的';

  @override
  String get settings => '設定';

  @override
  String get email => '電子郵件';

  @override
  String get password => '密碼';

  @override
  String get username => '使用者名稱';

  @override
  String get country => '國家/地區';

  @override
  String get comments => '留言';

  @override
  String get privacy => '隱私權';

  @override
  String get today => '今天';

  @override
  String get yesterday => '昨天';

  @override
  String get earlier => '更早';

  @override
  String get justNow => '剛剛';

  @override
  String minutesAgo(Object n) {
    return '$n 分鐘前';
  }

  @override
  String hoursAgo(Object n) {
    return '$n 小時前';
  }

  @override
  String daysAgo(Object n) {
    return '$n 天前';
  }

  @override
  String monthsAgo(Object n) {
    return '$n 個月前';
  }

  @override
  String get nowShort => '現在';

  @override
  String minutesShort(Object n) {
    return '$n 分鐘';
  }

  @override
  String hoursShort(Object n) {
    return '$n 小時';
  }

  @override
  String daysShort(Object n) {
    return '$n 天';
  }

  @override
  String showsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 部影集',
    );
    return '$_temp0';
  }

  @override
  String moviesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 部電影',
    );
    return '$_temp0';
  }

  @override
  String episodeN(Object n) {
    return '第 $n 集';
  }

  @override
  String seasonN(Object n) {
    return '第 $n 季';
  }

  @override
  String seasonsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '共 $n 季',
    );
    return '$_temp0';
  }

  @override
  String get watching => '在看';

  @override
  String get planToWatch => '想看';

  @override
  String get completed => '看完';

  @override
  String get stopped => '棄追';

  @override
  String get notStarted => '未開始';

  @override
  String get watchLater => '稍後觀看';

  @override
  String get notAdded => '未加入';

  @override
  String get newEpisode => '新一集';

  @override
  String get statusEnded => '已完結';

  @override
  String get statusContinuing => '連載中';

  @override
  String get statusUpcoming => '即將上映';

  @override
  String get statusReleased => '已上映';

  @override
  String get statusAnnounced => '已公布';

  @override
  String get statusInProduction => '製作中';

  @override
  String get statusCancelled => '已取消';

  @override
  String get genreAction => '動作';

  @override
  String get genreAdventure => '冒險';

  @override
  String get genreAnimation => '動畫';

  @override
  String get genreAnime => '動漫';

  @override
  String get genreChildren => '兒童';

  @override
  String get genreComedy => '喜劇';

  @override
  String get genreCrime => '犯罪';

  @override
  String get genreDocumentary => '紀錄片';

  @override
  String get genreDrama => '劇情';

  @override
  String get genreFamily => '家庭';

  @override
  String get genreFantasy => '奇幻';

  @override
  String get genreFood => '美食';

  @override
  String get genreGameShow => '遊戲節目';

  @override
  String get genreHistory => '歷史';

  @override
  String get genreHorror => '恐怖';

  @override
  String get genreMartialArts => '武術';

  @override
  String get genreMiniSeries => '迷你影集';

  @override
  String get genreMusic => '音樂';

  @override
  String get genreMusical => '音樂劇';

  @override
  String get genreMystery => '懸疑';

  @override
  String get genreNews => '新聞';

  @override
  String get genrePsychological => '心理';

  @override
  String get genreReality => '實境秀';

  @override
  String get genreRomance => '愛情';

  @override
  String get genreSciFi => '科幻';

  @override
  String get genreSliceOfLife => '日常';

  @override
  String get genreSoap => '肥皂劇';

  @override
  String get genreSport => '運動';

  @override
  String get genreSupernatural => '超自然';

  @override
  String get genreSuspense => '懸念';

  @override
  String get genreTalkShow => '脫口秀';

  @override
  String get genreThriller => '驚悚';

  @override
  String get genreTravel => '旅遊';

  @override
  String get genreWar => '戰爭';

  @override
  String get genreWestern => '西部';

  @override
  String get introTitle1a => '聰明追劇。';

  @override
  String get introTitle1b => '下一集心裡有數。';

  @override
  String get introBody1 => 'NextCue 是你的影集和電影之家，讓你隨時清楚知道接下來該看哪一集。';

  @override
  String get introTitle2a => '一滑，看過。';

  @override
  String get introTitle2b => '搞定。';

  @override
  String get introBody2 => '滑一下就標示為看過，反向滑動即可復原。跟上進度從來沒有這麼快。';

  @override
  String get introTitle3a => '選不出來？';

  @override
  String get introTitle3b => '轉一轉。';

  @override
  String get introBody3 => '讓轉盤或擲硬幣從你的片單挑出今晚看什麼，把時間花在觀看，而不是挑選。';

  @override
  String get introTitle4a => '你的片架。';

  @override
  String get introTitle4b => '你的統計。';

  @override
  String get introBody4 => '看完的作品會擺上收藏架，你看的每一集都會變成你專屬的統計和圖表。';

  @override
  String get introContinue => '繼續';

  @override
  String get introJoin => '加入';

  @override
  String introLegal(Object terms, Object privacy) {
    return '繼續即表示你同意$terms和$privacy。';
  }

  @override
  String get introTerms => '使用條款';

  @override
  String get introPrivacy => '隱私權政策';

  @override
  String get tagline => '追蹤每一部影集，一集不漏。';

  @override
  String get displayName => '顯示名稱';

  @override
  String get logIn => '登入';

  @override
  String get register => '註冊';

  @override
  String get createAccount => '建立帳號';

  @override
  String get continueWithApple => '使用 Apple 繼續';

  @override
  String get continueWithGoogle => '使用 Google 繼續';

  @override
  String get forgotPassword => '忘記密碼？';

  @override
  String get enterEmailFirst => '請先在上方填寫電子郵件，再點一次。';

  @override
  String resetLinkSent(Object email) {
    return '如果 $email 有對應的帳號，重設連結已經寄出。';
  }

  @override
  String get haveAccount => '已經有帳號？';

  @override
  String get noAccount => '還沒有帳號？';

  @override
  String get tryDemo => '試用示範版';

  @override
  String get tryDemoHint => '預先裝好影集的帳號，隨意逛逛';

  @override
  String get hidePassword => '隱藏密碼';

  @override
  String get showPassword => '顯示密碼';

  @override
  String get ruleLength => '至少 8 個字元';

  @override
  String get ruleUpper => '一個大寫字母';

  @override
  String get ruleLower => '一個小寫字母';

  @override
  String get ruleNumber => '一個數字';

  @override
  String get ruleNoName => '不含你的名字或電子郵件';

  @override
  String passwordNeeds(Object rules) {
    return '密碼需要：$rules。';
  }

  @override
  String get authNeedsOnline => '此功能需要線上帳號。';

  @override
  String get authCancelled => '已取消登入。';

  @override
  String get authInvalidEmail => '請輸入有效的電子郵件地址。';

  @override
  String get authShortPassword => '密碼至少需要 6 個字元。';

  @override
  String get authEmailTaken => '此電子郵件已有帳號。';

  @override
  String get authNoAccount => '找不到此電子郵件的帳號，請先註冊。';

  @override
  String get authWrongPassword => '密碼不正確。';

  @override
  String get authNotSignedIn => '尚未登入。';

  @override
  String get authGoogleFailed => 'Google 登入失敗，請再試一次。';

  @override
  String get authNotAllowedHere => '無法從這個網址登入。';

  @override
  String get authWeakPassword => '這個密碼太弱了。';

  @override
  String get authLinkUsed => '此連結已過期或已使用過，請重新索取郵件。';

  @override
  String get authLoginAgain => '為了安全，請先登出，再重新登入後重試。';

  @override
  String get authEmailSentRecently => '剛剛已寄出郵件，請查看收件匣或稍等一分鐘。';

  @override
  String get authWrongLogin => '電子郵件或密碼不正確。';

  @override
  String get authDisabled => '此帳號已停用。';

  @override
  String get authTooManyTries => '嘗試次數過多，請稍後再試。';

  @override
  String get authNoConnection => '沒有網路連線，請檢查網路後再試一次。';

  @override
  String get authMethodOff => 'App 尚未啟用這種登入方式。';

  @override
  String get authUsePassword => '此電子郵件已有帳號，請用密碼登入。';

  @override
  String get authAllowPopups => '請允許本站的彈出式視窗，然後再試一次。';

  @override
  String get authEmailConfirmed => '電子郵件已確認，請登入以繼續。';

  @override
  String get authNameLength => '名稱需為 1 到 40 個字元。';

  @override
  String get authSessionExpired => '登入已過期，請重新登入。';

  @override
  String get emailNotSent => '郵件寄送失敗，請再試一次。';

  @override
  String get codeNotSent => '驗證碼寄送失敗。';

  @override
  String get codeNotChecked => '無法核對驗證碼，請再試一次。';

  @override
  String codeWait(Object seconds) {
    return '請等待 $seconds 秒後再索取新的驗證碼。';
  }

  @override
  String get codeTooManyToday => '今天索取的驗證碼過多，請明天再試。';

  @override
  String get codeAskFirst => '請先索取新的驗證碼。';

  @override
  String get codeExpiredAsk => '此驗證碼已過期，請重新索取。';

  @override
  String get codeTooManyTries => '錯誤次數過多，請索取新的驗證碼。';

  @override
  String codeWrong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '驗證碼不正確，還可以試 $n 次。',
    );
    return '$_temp0';
  }

  @override
  String get verifyTitle => '確認你的電子郵件';

  @override
  String get verifySixDigits => '請輸入完整的 6 位數驗證碼。';

  @override
  String get verifyYourAddress => '你的信箱';

  @override
  String verifyCodeResent(Object email) {
    return '新的驗證碼已寄到 $email。';
  }

  @override
  String verifyLinkResent(Object email, Object button) {
    return '確認連結已寄到 $email。開啟連結後，請點「$button」。';
  }

  @override
  String verifyLinkIntro(Object email) {
    return '我們已將確認連結寄到 $email。請在這部裝置上開啟，再回到這裡。沒收到的話，請查看垃圾郵件。';
  }

  @override
  String verifyCodeIntro(Object email) {
    return '我們已將 6 位數驗證碼寄到 $email，請在下方輸入。沒收到的話，請查看垃圾郵件。';
  }

  @override
  String get verifyOpenedLink => '我已開啟連結';

  @override
  String get verifyNotYet => '尚未確認，請先開啟郵件中的連結。';

  @override
  String get confirm => '確認';

  @override
  String verifySendAgainIn(Object seconds) {
    return '$seconds 秒後可重新寄送';
  }

  @override
  String get verifySendAgain => '重新寄送郵件';

  @override
  String get verifyOtherAccount => '使用其他帳號';

  @override
  String get watchList => '片單';

  @override
  String get upcoming => '即將播出';

  @override
  String get watchlistEmpty => '你的片單是空的！';

  @override
  String get watchlistEmptyHint => '加入你想看的影集。';

  @override
  String get browseAllShows => '瀏覽全部影集';

  @override
  String get browseAllMovies => '瀏覽全部電影';

  @override
  String get continueWatching => '繼續觀看';

  @override
  String get staleShows => '有段時間沒看了';

  @override
  String get allFiltered => '全部都被篩選掉了';

  @override
  String get allFilteredHint => '可在「設定 > 即將播出」變更電視網篩選。';

  @override
  String get filterNetworks => '篩選電視網';

  @override
  String get nothingUpcoming => '目前沒有即將播出的內容！';

  @override
  String get nothingUpcomingHint => '你追蹤的影集會在這裡顯示新集數。';

  @override
  String get thisWeek => '本週';

  @override
  String get later => '以後';

  @override
  String get scrollUpForHistory => '向上捲動查看最近看過的';

  @override
  String get nothingAiring => '這一天沒有播出內容。';

  @override
  String caughtUpCount(Object n) {
    return '已全部看完（$n）';
  }

  @override
  String get allCaughtUp => '已全部看完';

  @override
  String unwatchedSnack(Object title, Object episode) {
    return '$title $episode 已標示為未看';
  }

  @override
  String watchedSnack(Object title, Object episode) {
    return '$title $episode 已標示為看過';
  }

  @override
  String get latest => '最新';

  @override
  String get days => '天後';

  @override
  String get unwatch => '設為未看';

  @override
  String get upcomingMoviesEmpty => '沒有即將上映的電影！';

  @override
  String get upcomingMoviesHint => '加入你想看的電影。';

  @override
  String get watchNext => '接下來看';

  @override
  String get watchHistory => '觀看紀錄';

  @override
  String get historyEmpty => '還沒看過任何內容。\n你勾選的集數會顯示在這裡，點錯了也能復原。';

  @override
  String historyLast(Object n) {
    return '最近看的 $n 集';
  }

  @override
  String get historyAll => '這就是你看過的全部';

  @override
  String historySeeAll(Object n) {
    return '查看全部紀錄（$n）';
  }

  @override
  String watchedAgo(Object ago) {
    return '$ago看過';
  }

  @override
  String get markNotWatched => '標示為未看';

  @override
  String get markedNotWatched => '已標示為未看';

  @override
  String markEpisodeWatched(Object episode) {
    return '將 $episode 標示為看過';
  }

  @override
  String get unwatchLast => '復原最後一集';

  @override
  String markAllWatched(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '將全部 $n 集標示為看過',
    );
    return '$_temp0';
  }

  @override
  String get clearHistoryOfTitle => '清除此作品的觀看紀錄';

  @override
  String get addFavourite => '加入收藏';

  @override
  String get removeFavourite => '取消收藏';

  @override
  String shelfFull(Object n) {
    return '收藏架已滿（$n），請先取下一部。';
  }

  @override
  String get openDetails => '開啟詳細資料';

  @override
  String get removeFromLists => '從我的片單移除';

  @override
  String episodesOf(Object watched, Object total) {
    return '$watched/$total 集';
  }

  @override
  String episodesWatchedOf(Object watched, Object total) {
    return '已看 $watched/$total 集';
  }

  @override
  String get status => '狀態';

  @override
  String removedFromLists(Object title) {
    return '已將 $title 從片單移除';
  }

  @override
  String addedToPlan(Object title) {
    return '已將 $title 加入「想看」';
  }

  @override
  String get removeShowQ => '移除這部影集？';

  @override
  String get removeMovieQ => '移除這部電影？';

  @override
  String removeManyQ(Object titles) {
    return '移除 $titles？';
  }

  @override
  String removeSure(Object titles) {
    return '確定要從片庫移除 $titles 嗎？';
  }

  @override
  String removeKeepQ(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '你已看過 $n 集。',
    );
    return '$_temp0要保留在觀看紀錄和統計中，還是一併刪除？';
  }

  @override
  String get keepHistory => '保留紀錄';

  @override
  String get deleteEpisodes => '刪除集數紀錄';

  @override
  String removedTitles(Object titles) {
    return '已移除 $titles';
  }

  @override
  String removedTitlesHistory(Object titles) {
    return '已移除 $titles 及其看過的集數';
  }

  @override
  String get upNext => '下一集';

  @override
  String episodeMarkedWatched(Object episode) {
    return '$episode 已標示為看過';
  }

  @override
  String get markWatched => '標示為看過';

  @override
  String get markedWatched => '已標示為看過';

  @override
  String get watchedRewind => '看完了，別忘了倒帶。';

  @override
  String get tape => '錄影帶';

  @override
  String get tapeHint => '點兩下查看';

  @override
  String get tapeTurnHint => '錄影帶。左右拖曳可旋轉。';

  @override
  String get tapeTurned => '已旋轉';

  @override
  String get tapeFront => '正面';

  @override
  String get tapeSpine => '側脊';

  @override
  String get tapeOpenSide => '開口側，錄影帶標籤';

  @override
  String get tapeBack => '背面';

  @override
  String tapeDegrees(Object n) {
    return '$n 度';
  }

  @override
  String tapeNext(Object episode) {
    return '下一集 $episode';
  }

  @override
  String get favourites => '收藏';

  @override
  String get favouritesEmpty => '點影集或電影上的愛心，把它的錄影帶放上片架。';

  @override
  String get about => '簡介';

  @override
  String get episodes => '集數';

  @override
  String get more => '更多';

  @override
  String get startWatching => '開始看';

  @override
  String get customize => '自訂';

  @override
  String get takeOffShelf => '從片架取下';

  @override
  String get addToShelf => '放上收藏架';

  @override
  String get stopWatching => '不再觀看';

  @override
  String get removeShow => '移除影集';

  @override
  String get removeMovie => '移除電影';

  @override
  String shareTitle(Object title) {
    return '$title，我正在 NextCue 上追蹤';
  }

  @override
  String get copied => '已複製到剪貼簿';

  @override
  String get changePoster => '更換海報';

  @override
  String get changeBanner => '更換橫幅';

  @override
  String get cast => '演員';

  @override
  String get peopleAlsoWatched => '看過的人也看了';

  @override
  String get whereToWatch => '在哪裡看';

  @override
  String get lookingUp => '查詢中…';

  @override
  String get offersFailed => '目前無法查詢，請稍後再試。';

  @override
  String notOnJustWatch(Object country) {
    return 'JustWatch 上沒有 $country 的資訊';
  }

  @override
  String get dataFromJustWatch => '資料來自 JustWatch';

  @override
  String get offerStream => '訂閱';

  @override
  String get offerFree => '免費';

  @override
  String get offerRent => '租借';

  @override
  String get offerBuy => '購買';

  @override
  String get offerYours => '已訂閱';

  @override
  String get offerYourService => '你的服務';

  @override
  String get askInterestShow => '這部影集最吸引你的是什麼？';

  @override
  String get askInterestMovie => '這部電影最吸引你的是什麼？';

  @override
  String get pickAny => '可複選';

  @override
  String get interestCast => '演員';

  @override
  String get interestPremise => '故事設定';

  @override
  String get interestCreators => '主創';

  @override
  String get interestNetwork => '電視網/平台';

  @override
  String get interestStudio => '製作公司';

  @override
  String get interestFranchise => '系列或宇宙';

  @override
  String get interestReviews => '評價';

  @override
  String get interestFriend => '朋友推薦';

  @override
  String get askRecommend => '你會推薦它嗎？';

  @override
  String get yes => '會';

  @override
  String get maybe => '也許';

  @override
  String get no => '不會';

  @override
  String get showInfo => '影集資訊';

  @override
  String get movieInfo => '電影資訊';

  @override
  String addedByShow(Object n) {
    return '$n 人加入了這部影集';
  }

  @override
  String addedByMovie(Object n) {
    return '$n 人加入了這部電影';
  }

  @override
  String traktRating(Object rating, Object votes) {
    return 'Trakt 評分 $rating/10，共 $votes 票';
  }

  @override
  String get continueTracking => '繼續追蹤';

  @override
  String get allEpisodes => '全部集數';

  @override
  String markedUnwatchedX(Object what) {
    return '$what 已標示為未看';
  }

  @override
  String markedWatchedX(Object what) {
    return '$what 已標示為看過';
  }

  @override
  String get whereWatched => '你在哪裡看的？';

  @override
  String get whereTheater => '電影院';

  @override
  String get whereOther => '其他';

  @override
  String get whereUnofficial => '非官方';

  @override
  String get rateShow => '為這部影集評分';

  @override
  String get rateMovie => '為這部電影評分';

  @override
  String get showRating => '影集評分';

  @override
  String get movieRating => '電影評分';

  @override
  String get noArtwork => '沒有其他圖片可用。';

  @override
  String get posterUpdated => '海報已更換';

  @override
  String get bannerUpdated => '橫幅已更換';

  @override
  String get selected => '已選';

  @override
  String get spoilersAhead => '劇透警告';

  @override
  String get spoilersBody =>
      '你還沒把這一集標示為看過，而討論區會聊到這一集的所有內容。\n\n請先標示為看過，或者自負風險偷看一眼。';

  @override
  String get notYet => '還沒看';

  @override
  String get peekAnyway => '還是要看';

  @override
  String get markAsWatched => '標示為看過';

  @override
  String get watched => '看過';

  @override
  String get notWatched => '未看';

  @override
  String get markToRate => '標示為看過後，即可評分、表達感受並選出你最喜歡的角色。';

  @override
  String get watchedOn => '觀看裝置';

  @override
  String get devicePhone => '手機';

  @override
  String get deviceTablet => '平板';

  @override
  String get deviceLaptop => '筆電';

  @override
  String get rateBad => '差';

  @override
  String get rateOk => '普通';

  @override
  String get rateGood => '不錯';

  @override
  String get rateGreat => '很棒';

  @override
  String get rateWow => '超讚';

  @override
  String get rateEpisode => '為這一集評分';

  @override
  String get episodeRating => '單集評分';

  @override
  String get rating => '評分';

  @override
  String get notRated => '未評分';

  @override
  String starsOf(Object n) {
    return '$n/5 顆星';
  }

  @override
  String get howFeel => '你的感受如何？';

  @override
  String get feelShocked => '震驚';

  @override
  String get feelFrustrated => '沮喪';

  @override
  String get feelSad => '難過';

  @override
  String get feelReflective => '沉思';

  @override
  String get feelTouched => '感動';

  @override
  String get feelAmused => '好笑';

  @override
  String get feelScared => '害怕';

  @override
  String get feelBored => '無聊';

  @override
  String get feelUnderstood => '共鳴';

  @override
  String get feelThrilled => '激動';

  @override
  String get feelConfused => '困惑';

  @override
  String get feelTense => '緊張';

  @override
  String get favoriteQ => '你最喜歡誰？';

  @override
  String get episodeInfo => '本集資訊';

  @override
  String get noSynopsis => '尚無簡介。';

  @override
  String get pullForDiscussion => '向上拉進入討論';

  @override
  String get discussionLocked => '討論已鎖定';

  @override
  String get discussionLockedHint => '請先看完這一集，這裡有劇透。';

  @override
  String get unlockDiscussion => '解鎖討論';

  @override
  String get discussion => '討論';

  @override
  String get write => '寫留言';

  @override
  String get commentsFailed => '留言載入失敗，請稍後再試。';

  @override
  String get noEpisodeComments => '這一集還沒有留言。';

  @override
  String get commentMinWords => '請至少寫 5 個字詞。';

  @override
  String get commentDemo => '留言需要你自己的帳號，示範帳號僅供體驗。';

  @override
  String get commentConnectTitle => '連結 Trakt 參與討論';

  @override
  String get commentConnectBody => '留言、回覆和按讚會透過你的 Trakt 帳號發布，在設定中連結一次即可。';

  @override
  String get notNow => '以後再說';

  @override
  String get openSettings => '開啟設定';

  @override
  String get postFailed => '發布失敗，請再試一次。';

  @override
  String get addComment => '新增留言';

  @override
  String replyTo(Object user) {
    return '回覆 $user';
  }

  @override
  String get commentRules => '將以英文發布到 Trakt，至少 5 個字詞。';

  @override
  String get commentHint => '你覺得怎麼樣？';

  @override
  String commentReview(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 個字詞',
    );
    return '$_temp0：Trakt 會將其發布為影評。';
  }

  @override
  String get containsSpoilers => '包含劇透';

  @override
  String get containsSpoilersHint => '其他人點開後才會看到。';

  @override
  String get posting => '發布中…';

  @override
  String get post => '發布';

  @override
  String get fromTrakt => '來自 Trakt';

  @override
  String get writeComment => '寫留言';

  @override
  String get sortBy => '排序';

  @override
  String get popular => '熱門';

  @override
  String get newest => '最新';

  @override
  String get noComments => '還沒有留言。';

  @override
  String get spoilerTap => '劇透 · 點一下顯示';

  @override
  String get review => '影評';

  @override
  String ratedOf(Object n) {
    return '評分 $n/10';
  }

  @override
  String get like => '讚';

  @override
  String get unlike => '收回讚';

  @override
  String get reply => '回覆';

  @override
  String get repliesFailed => '回覆載入失敗。';

  @override
  String repliesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 則回覆',
    );
    return '$_temp0';
  }

  @override
  String get traktUser => 'Trakt 使用者';

  @override
  String get feed => '動態';

  @override
  String get discover => '發現';

  @override
  String get activity => '活動';

  @override
  String get search => '搜尋';

  @override
  String get searchShowsMovies => '搜尋影集和電影';

  @override
  String get showsAndMovies => '影集和電影';

  @override
  String get users => '使用者';

  @override
  String get groups => '群組';

  @override
  String get keepTyping => '繼續輸入…';

  @override
  String get sorry => '很抱歉！';

  @override
  String noMatchesFor(Object query) {
    return '找不到與「$query」相符的內容';
  }

  @override
  String get noMatches => '沒有結果';

  @override
  String get trendingFallback => '本週 NextCue 上的熱門作品。';

  @override
  String get tasteProfile => '你的喜好';

  @override
  String get tastePersonalise => '打造專屬推薦';

  @override
  String get tasteIn30s => '30 秒告訴我們你喜歡什麼';

  @override
  String favouritesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 部最愛',
    );
    return '$_temp0';
  }

  @override
  String get topShowsForYou => '為你精選的影集';

  @override
  String get moviesForYou => '為你推薦的電影';

  @override
  String get mostAnticipated => '最受期待的影集';

  @override
  String get trendingMovies => '熱門電影';

  @override
  String get decideForMe => '選不出來？幫你選';

  @override
  String decideCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '從你的 $n 部影集中抽一部',
    );
    return '$_temp0';
  }

  @override
  String get decideNeedsTwo => '請先在片單加入至少 2 部影集';

  @override
  String watchedByCount(Object n) {
    return '$n 人看過';
  }

  @override
  String get browse => '瀏覽';

  @override
  String get tvShows => '影集';

  @override
  String get browseFailed => '作品載入失敗。';

  @override
  String get browseEmpty => '目前沒有可瀏覽的內容。';

  @override
  String get decide => '幫我選';

  @override
  String get decideEmpty => '請先在片單\n加入至少 2 部影集。';

  @override
  String get flipAgain => '再擲一次';

  @override
  String get spinAgain => '再轉一次';

  @override
  String get rollAgain => '再抽一次';

  @override
  String get pickIs => '選中的是…';

  @override
  String get spinning => '轉動中…';

  @override
  String get flickWheel => '撥動轉盤或點「轉動」';

  @override
  String get spin => '轉動';

  @override
  String showsInDrum(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '抽籤筒裡有 $n 部影集',
    );
    return '$_temp0';
  }

  @override
  String get rolling => '抽籤中…';

  @override
  String get roll => '抽籤';

  @override
  String get flipping => '擲硬幣中…';

  @override
  String get flip => '擲硬幣';

  @override
  String get tonightWatching => '今晚就看';

  @override
  String get collection => '收藏';

  @override
  String get noTapes => '還沒有錄影帶';

  @override
  String get noTapesHint => '追蹤影集和電影，把片架填滿。';

  @override
  String tapesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 捲錄影帶',
    );
    return '$_temp0';
  }

  @override
  String shelfRange(Object from, Object to, Object total) {
    return '$from–$to/$total';
  }

  @override
  String selectedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已選 $n 部',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => '清除選取';

  @override
  String get listView => '清單檢視';

  @override
  String get tileView => '並排檢視';

  @override
  String get noShowsYet => '還沒有影集';

  @override
  String get noMoviesYet => '還沒有電影';

  @override
  String get addShowsHint => '在「探索」加入影集，就會顯示在這裡。';

  @override
  String get addMoviesHint => '在「探索」加入電影，就會顯示在這裡。';

  @override
  String removeTitles(Object titles) {
    return '移除 $titles';
  }

  @override
  String get selectForRemoval => '選取以移除';

  @override
  String watchedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已看 $n 集',
    );
    return '$_temp0';
  }

  @override
  String get next => '下一步';

  @override
  String get showMyPicks => '查看我的推薦';

  @override
  String get quizGenresTitle => '你喜歡看什麼？';

  @override
  String get quizGenresHint => '想選多少都行，NextCue 會據此推薦。';

  @override
  String get quizPlenty => '這樣就夠了，我們了解你的喜好了。';

  @override
  String get quizTap => '點一部作品，我們會推薦幾部類似的。';

  @override
  String quizProgress(Object percent) {
    return '喜好了解度 $percent%。可以繼續，也可以隨時結束。';
  }

  @override
  String get quizTitlesTitle => '選幾部你喜歡的';

  @override
  String get quizTitlesHint => '點選你喜歡的影集和電影。';

  @override
  String get quizThreeBest => '三部以上效果最好。';

  @override
  String quizPicked(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已選 $n 部。',
    );
    return '$_temp0';
  }

  @override
  String likeTitle(Object title) {
    return '類似 $title';
  }

  @override
  String get tasteIntro => 'NextCue 會從你喜歡、評分和觀看的內容中學習。在這裡微調，「探索」的推薦會立即更新。';

  @override
  String get tasteWeThink => '我們猜你喜歡';

  @override
  String get tasteGenres => '你的類型';

  @override
  String get tasteLoved => '你喜歡的作品';

  @override
  String get tasteLovedEmpty => '加入你喜歡的作品，我們會找到更多類似的。';

  @override
  String get tasteNotForYou => '不適合你';

  @override
  String get tasteNotForYouEmpty => '這裡的作品以及類似作品會減少顯示。';

  @override
  String get tasteAlso => '也會參考';

  @override
  String tasteSourceRated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '你評 8 分以上的 $n 部作品',
    );
    return '$_temp0';
  }

  @override
  String get tasteSourceWatched => '你看得最多的影集';

  @override
  String get tasteSourceTrakt => 'Trakt 的個人推薦（連結 Trakt 後）';

  @override
  String get tasteStart => '先在下方選幾個類型或作品吧。';

  @override
  String tasteLess(Object genres) {
    return '不太喜歡：$genres';
  }

  @override
  String removeTitle(Object title) {
    return '移除 $title';
  }

  @override
  String get tasteAddLoved => '你喜歡的影集或電影';

  @override
  String get tasteAddNot => '不適合你的影集或電影';

  @override
  String get guest => '訪客';

  @override
  String get tvTime => '影集時數';

  @override
  String get episodesWatched => '看過的集數';

  @override
  String get movieTime => '電影時數';

  @override
  String get moviesWatched => '看過的電影';

  @override
  String get favouritesShelf => '收藏架';

  @override
  String get stats => '統計';

  @override
  String get trackShowsHint => '追蹤影集後會顯示在這裡';

  @override
  String get trackMoviesHint => '追蹤電影後會顯示在這裡';

  @override
  String get edit => '編輯';

  @override
  String get inviteText => '來 NextCue 和我一起追劇吧！';

  @override
  String get inviteCopied => '邀請已複製';

  @override
  String get helpCenter => '說明中心';

  @override
  String get helpText =>
      '• 點集數旁的勾，即可標示為看過。\n• 長按影集或電影，可開啟快速操作。\n• 下拉片單，可查看並復原觀看紀錄。\n• 點「探索」中的 + 按鈕，可將作品加入「想看」。';

  @override
  String get helpCredit => '作品資料由 TheTVDB 提供。';

  @override
  String get gotIt => '知道了';

  @override
  String get following => '追蹤中';

  @override
  String get followers => '粉絲';

  @override
  String get months => '月';

  @override
  String get daysAmount => '天';

  @override
  String get hours => '小時';

  @override
  String get searchFollowing => '搜尋追蹤中的人';

  @override
  String get peopleYouFollow => '你追蹤的人';

  @override
  String get followsYou => '追蹤了你';

  @override
  String get follow => '追蹤';

  @override
  String get notifications => '通知';

  @override
  String get editProfile => '編輯個人資料';

  @override
  String get female => '女';

  @override
  String get male => '男';

  @override
  String get nonBinary => '非二元';

  @override
  String get otherGender => '其他';

  @override
  String get preferNotToSay => '不願透露';

  @override
  String get birthYear => '出生年份';

  @override
  String get gender => '性別';

  @override
  String get personalInfo => '個人資訊';

  @override
  String get onlyYouSee => '只有你看得到。';

  @override
  String get saving => '儲存中…';

  @override
  String get removing => '移除中…';

  @override
  String get coverUpdated => '封面已更換';

  @override
  String get demoReadOnly => '示範個人資料無法編輯。';

  @override
  String get demoReadOnlyHint => '建立免費帳號，即可設定自己的頭像和封面。';

  @override
  String get coverPhoto => '封面圖片';

  @override
  String get coverSet => '來自你的某部作品';

  @override
  String get coverHint => '從你的影集和電影選擇圖片';

  @override
  String get searchCountries => '搜尋國家/地區';

  @override
  String get chooseTitle => '選擇作品';

  @override
  String get coverNeedsTitles => '請先加入影集或電影，封面取自它們的圖片。';

  @override
  String get noTvdbArtwork => 'TVDB 尚無此作品的圖片。';

  @override
  String artworkN(Object n) {
    return '圖片 $n';
  }

  @override
  String get profilePhoto => '頭像';

  @override
  String get yourPhoto => '你的照片';

  @override
  String get changePicture => '更換頭像';

  @override
  String get photoHintWeb => '選擇檔案、拖入或貼上（Ctrl+V）';

  @override
  String get photoHintPhone => '從你的照片中選擇';

  @override
  String get pictureUpdated => '頭像已更換';

  @override
  String get photosFailed => '無法開啟你的照片。';

  @override
  String get checkingPicture => '正在檢查你的圖片…';

  @override
  String get pictureRules =>
      '你可以使用任何喜歡的圖片：自己、寵物、角色或海報。禁止：裸露、色情或血腥內容、自殘、仇恨和極端主義標誌。';

  @override
  String get pictureChecked => '每張圖片在顯示前都會由 Cloudflare 自動檢查，Cloudflare 不會保留圖片。';

  @override
  String get pictureRefused => '圖片未通過';

  @override
  String get pictureRefusedNotice => '自動檢查並不完美。如果你認為判斷有誤，可以由真人查看。';

  @override
  String get askForReview => '申請人工審核';

  @override
  String get sendingForReview => '正在送出審核…';

  @override
  String get sentForReview => '已送出審核';

  @override
  String get sentForReviewBody => '已送出審核。通過後會成為你的頭像，結果會顯示在「頭像」一欄。';

  @override
  String get reviewPending => '你上一張圖片正在等待人工審核。';

  @override
  String get reviewRejected => '你的圖片經人工審核，未獲通過。';

  @override
  String get dropPicture => '把圖片拖到這裡\n或按 Ctrl+V 貼上';

  @override
  String get noFilePicker => '此瀏覽器無法開啟檔案選擇器，請把圖片拖到這裡，或按 Ctrl+V 貼上。';

  @override
  String get chooseAnother => '換一張';

  @override
  String get chooseFile => '選擇檔案';

  @override
  String get refusedSexual => '這張圖片似乎過於暴露或帶有性意味。';

  @override
  String get refusedGore => '這張圖片似乎血腥或過於刺激。';

  @override
  String get refusedHate => '這張圖片似乎含有極端主義標誌。';

  @override
  String get refusedOther => '這張圖片不能用作頭像。';

  @override
  String get pictureUnreadable => '此檔案不是可讀取的圖片。';

  @override
  String get pictureTooLarge => '這張圖片太大了。';

  @override
  String get pictureTooMany => '新圖片過多，請明天再試。';

  @override
  String get pictureCheckDown => '目前無法檢查圖片，請稍後再試。';

  @override
  String get pictureGone => '此圖片已失效，請重新上傳。';

  @override
  String get profileNeedsOnline => '編輯個人資料需要線上帳號。';

  @override
  String get nextCueUnreachable => '無法連線到 NextCue，請檢查網路。';

  @override
  String get account => '帳號';

  @override
  String get app => 'App';

  @override
  String get identification => '身分資訊';

  @override
  String get userId => '使用者 ID';

  @override
  String get changePassword => '變更密碼';

  @override
  String get currentPassword => '目前密碼';

  @override
  String get newPassword => '新密碼';

  @override
  String get passwordChanged => '密碼已變更';

  @override
  String get connectedApps => '已連結的 App';

  @override
  String get traktDemo => '示範帳號無法使用 Trakt。請建立自己的帳號來連結。';

  @override
  String get importFromApps => '從其他 App 匯入';

  @override
  String get importFromAppsHint =>
      '透過 Trakt 匯入 TV Time、Letterboxd、IMDb 等 App 的紀錄';

  @override
  String get traktOff => '此版本未設定 Trakt。';

  @override
  String get streamingServices => '串流服務';

  @override
  String get myServices => '我的服務';

  @override
  String get pickServices => '選擇你在用的服務';

  @override
  String get readPrivacy => '閱讀隱私權與法律條款';

  @override
  String get privateProfile => '將個人資料設為私人';

  @override
  String get privateProfileHint => '設為私人後，追蹤請求需要你核准，只有粉絲能看到你的活動。';

  @override
  String get logOut => '登出';

  @override
  String get deleteAccount => '刪除帳號';

  @override
  String get deleteAccountQ => '刪除帳號？';

  @override
  String get deleteAccountBody => '你的帳號、觀看紀錄、片單和評分將從所有裝置永久刪除，且無法復原。';

  @override
  String get passwordToConfirm => '輸入密碼以確認';

  @override
  String get deleteFailed => '帳號刪除失敗，請再試一次。';

  @override
  String get deleteForever => '永久刪除';

  @override
  String get language => '語言';

  @override
  String get languageDevice => '與此裝置相同';

  @override
  String get languageHint => '片名維持英文。TheTVDB 有翻譯時，簡介會使用你的語言。';

  @override
  String get commentLanguages => '選擇留言語言';

  @override
  String get commentLanguagesHint => '預設顯示英文和裝置語言的留言';

  @override
  String get theme => '主題';

  @override
  String get themeSystem => '依裝置設定';

  @override
  String get themeLight => '淺色模式';

  @override
  String get themeDark => '深色模式';

  @override
  String get accentColour => '強調色';

  @override
  String get purple => '紫色';

  @override
  String get red => '紅色';

  @override
  String get blue => '藍色';

  @override
  String get green => '綠色';

  @override
  String get yellow => '黃色';

  @override
  String get orange => '橘色';

  @override
  String get pink => '粉紅色';

  @override
  String get teal => '藍綠色';

  @override
  String get recommendations => '推薦';

  @override
  String get manageDisliked => '管理不喜歡的影集和電影';

  @override
  String get clearCache => '清除快取';

  @override
  String get cacheCleared => '快取已清除';

  @override
  String get tvDataCredit => '影集資料來自 TheTVDB';

  @override
  String get episodesToDisplay => '顯示哪些集數';

  @override
  String get showingAllNetworks => '顯示所有電視網';

  @override
  String hidingNetworks(Object networks) {
    return '已隱藏 $networks';
  }

  @override
  String get hideWatched => '隱藏看過的集數';

  @override
  String get hideWatchedHint => '標示為看過的集數會從「即將播出」消失';

  @override
  String get notAvailableYet => '目前無法使用，將在後續更新推出';

  @override
  String get showAll => '全部顯示';

  @override
  String get noNetworks => '還沒有電視網。追蹤一些影集後，它們的電視網會顯示在這裡。';

  @override
  String get networksHint => '關閉某個電視網，即可在「即將播出」隱藏其集數。';

  @override
  String get networkNothing => '目前沒有更新';

  @override
  String upcomingEpisodes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 集即將播出',
    );
    return '$_temp0';
  }

  @override
  String get servicesFailed => '服務載入失敗，點一下重試。';

  @override
  String servicesIntro(Object country) {
    return '選擇你付費或使用的服務，它們會在「在哪裡看」優先顯示。目前國家/地區：$country。';
  }

  @override
  String get notConnected => '未連結';

  @override
  String get traktPerkSync => '觀看紀錄、評分和片單雙向同步';

  @override
  String get traktPerkDevices => '連結一次，所有裝置通用';

  @override
  String get traktPerkComments => '閱讀和發表每部作品的留言';

  @override
  String get traktPerkTaste => '依你的喜好提供更好的推薦';

  @override
  String get connectTrakt => '連結 Trakt';

  @override
  String get traktConnected => 'Trakt 已連結。';

  @override
  String traktConnectedAs(Object name) {
    return '已連結為 $name';
  }

  @override
  String get traktYourAccount => '你的 Trakt 帳號';

  @override
  String get syncingNow => '同步中…';

  @override
  String get notSyncedYet => '尚未同步';

  @override
  String syncedAgo(Object ago) {
    return '$ago已同步';
  }

  @override
  String get syncNow => '立即同步';

  @override
  String changesWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 項變更等待傳送',
    );
    return '$_temp0';
  }

  @override
  String get autoSync => '自動同步';

  @override
  String get autoSyncOn => '變更會在幾秒內同步，開啟 App 時以及每 15 分鐘會檢查一次 Trakt';

  @override
  String get autoSyncOff => '在你點「立即同步」之前不會同步任何內容';

  @override
  String get whatToSync => '同步內容';

  @override
  String get syncHistory => '你看過的集數和電影';

  @override
  String get ratings => '評分';

  @override
  String get syncRatings => '你的星級評分（Trakt 上為 1–10）';

  @override
  String get watchlist => '待看清單';

  @override
  String get syncWatchlist => '以後要看的影集和電影';

  @override
  String get stoppedShows => '棄追的影集';

  @override
  String get syncStopped => '在 Trakt 上顯示為「dropped」';

  @override
  String get syncFavourites => '你在 Trakt 上的收藏';

  @override
  String get disconnectTrakt => '中斷 Trakt 連結';

  @override
  String get disconnectTraktQ => '要中斷 Trakt 連結嗎？';

  @override
  String get disconnectTraktBody =>
      'NextCue 將在你的所有裝置停止使用你的 Trakt 帳號。Trakt 上的紀錄會保留。';

  @override
  String get disconnect => '中斷連結';

  @override
  String get traktDisconnected => 'Trakt 已中斷連結。';

  @override
  String get traktLimitTitle => '已達 Trakt App 上限';

  @override
  String get traktLimitBody =>
      '你的 Trakt 帳號連結的 App 數已達免費帳號上限，因此 Trakt 未允許 NextCue 連結。';

  @override
  String get traktLimitYouCan => '要連結 NextCue，你可以：';

  @override
  String get traktLimitDisconnect =>
      '在 trakt.tv 上中斷不再使用的 App，然後再點一次「連結 Trakt」。';

  @override
  String get traktLimitVip => '或者升級 Trakt VIP，可以連結更多 App。';

  @override
  String get manageApps => '管理已連結的 App';

  @override
  String get learnVip => '了解 Trakt VIP';

  @override
  String get traktSupport =>
      '希望 NextCue 不受此限制？你的支持能幫我們支付 Trakt 的付費 API，為所有人解除限制。感謝你的支持與諒解！';

  @override
  String get traktCodeExpired => '代碼已過期，請再試一次。';

  @override
  String get traktDenied => 'Trakt 上拒絕了存取。';

  @override
  String get traktConnectTitle => '連結 Trakt';

  @override
  String traktOpenAndEnter(Object url) {
    return '開啟 $url 並輸入此代碼：';
  }

  @override
  String get traktWindowCloses => '核准後此視窗會自動關閉。';

  @override
  String get traktCopyAndOpen => '複製代碼並開啟 Trakt';

  @override
  String get traktFailed => 'Trakt 登入失敗。';

  @override
  String get traktCancelled => '已取消 Trakt 登入。';

  @override
  String get traktMismatch => 'Trakt 登入資訊不符，請再試一次。';

  @override
  String get traktNotSetUp => '尚未設定 Trakt。';

  @override
  String get traktConnectFirst => '請先連結 Trakt。';

  @override
  String get traktBusy => 'Trakt 忙碌中，請稍後再試。';

  @override
  String get traktExpired => 'Trakt 登入已過期，請重新連結。';

  @override
  String traktHttp(Object code) {
    return 'Trakt 傳回錯誤（$code）。';
  }

  @override
  String get traktUnreachable => '目前無法連線到 Trakt，請稍後再試。';

  @override
  String get traktAccountLimit => '你的 Trakt 帳號已達此項上限，Trakt VIP 可提高上限。';

  @override
  String get traktAppsLimit => '你的 Trakt 帳號已達連結 App 的上限。';

  @override
  String get traktUnknownTitle => 'Trakt 尚未收錄此作品。';

  @override
  String get syncTooMany => '目前請求過多，稍後會自動重試同步。';

  @override
  String get syncProblem => '同步發生問題，將自動重試。';

  @override
  String get importTitle => '帶上你的觀看紀錄';

  @override
  String get importIntro => '三個步驟，大約五分鐘。由 Trakt 負責匯入，NextCue 從 Trakt 取得。';

  @override
  String get importStep1 => '從舊 App 匯出資料';

  @override
  String get importStep1Body => '大多數 App 都能把紀錄下載成檔案。在下方選擇你的 App，查看在哪裡匯出。';

  @override
  String get importStep2 => '在 Trakt 匯入檔案';

  @override
  String get importStep2Body =>
      '登入 trakt.tv，開啟 Settings，再開啟 Data，在 Import 下選擇你的舊 App。Trakt 會自動比對影集和電影。';

  @override
  String get importOpenTrakt => '開啟 Trakt 匯入頁';

  @override
  String get importStep3Sync => '同步 NextCue';

  @override
  String get importStep3Connect => '在 NextCue 連結 Trakt';

  @override
  String get importStep3SyncBody =>
      '回到這裡點「立即同步」。NextCue 會把 Trakt 的紀錄、評分和片單與你在這裡追蹤的內容合併，不會刪除任何內容。';

  @override
  String get importStep3ConnectBody =>
      '在設定中連結 Trakt。首次連結會把 Trakt 的紀錄、評分和片單與你在這裡追蹤的內容合併，不會刪除任何內容。';

  @override
  String get importNote => '匯入量較大時，Trakt 可能需要一些時間處理。如有缺漏，請稍後再同步一次。';

  @override
  String get importSyncing => '正在與 Trakt 同步…';

  @override
  String get importGoConnect => '前往連結 Trakt';

  @override
  String get importExportData => '匯出我的資料';

  @override
  String get importSaved => 'history.csv 已儲存';

  @override
  String get importApps => 'App';

  @override
  String get importData => '資料';

  @override
  String get importWord => '匯入';

  @override
  String get connected => '已連結';

  @override
  String get importTvTime =>
      '向 TV Time 申請一份你的資料副本（在設定或其支援頁面，「download my data」），他們會用電子郵件寄送檔案。';

  @override
  String get importLetterboxd =>
      '依序開啟 Settings、Import & Export、Export your data。';

  @override
  String get importImdb => '開啟 Ratings 或 Watchlist，再開啟選單，選擇 Export。';

  @override
  String get importNetflix =>
      '依序開啟 Account、Profile、Viewing activity，再點 Download all（在頁面底部）。';

  @override
  String get statEpisodeTime => '觀看影集的時間';

  @override
  String get statEpisodes => '看過的總集數';

  @override
  String statAcross(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '來自 $n 部影集',
    );
    return '$_temp0';
  }

  @override
  String get statMostWatched => '看得最多的影集';

  @override
  String get statShowsByStatus => '依狀態統計的影集';

  @override
  String get statAddedShows => '已加入的影集';

  @override
  String get statInLibrary => '在你的片庫中';

  @override
  String get statMovieTime => '觀看電影的時間';

  @override
  String statOfLibrary(Object n) {
    return '片庫共 $n 部';
  }

  @override
  String get statMoviesByStatus => '依狀態統計的電影';

  @override
  String get statNothing => '還沒有追蹤任何內容。';

  @override
  String get advertisement => '廣告';

  @override
  String get sponsored => '贊助內容';
}
