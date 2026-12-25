// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get cancel => 'キャンセル';

  @override
  String get close => '閉じる';

  @override
  String get save => '保存';

  @override
  String get remove => '削除';

  @override
  String get undo => '元に戻す';

  @override
  String get skip => 'スキップ';

  @override
  String get back => '戻る';

  @override
  String get add => '追加';

  @override
  String get share => '共有';

  @override
  String get reload => '再読み込み';

  @override
  String get loading => '読み込み中…';

  @override
  String get notSet => '未設定';

  @override
  String get loadingFailed => '読み込めませんでした。';

  @override
  String get errorTryAgain => '問題が発生しました。もう一度お試しください。';

  @override
  String errorWithCode(Object code) {
    return 'うまくいきませんでした（$code）。もう一度お試しください。';
  }

  @override
  String get unknown => '不明';

  @override
  String get show => 'ドラマ';

  @override
  String get shows => 'ドラマ';

  @override
  String get movie => '映画';

  @override
  String get movies => '映画';

  @override
  String get series => 'ドラマ';

  @override
  String get explore => '探す';

  @override
  String get profile => 'プロフィール';

  @override
  String get settings => '設定';

  @override
  String get email => 'メール';

  @override
  String get password => 'パスワード';

  @override
  String get username => 'ユーザー名';

  @override
  String get country => '国';

  @override
  String get comments => 'コメント';

  @override
  String get privacy => 'プライバシー';

  @override
  String get today => '今日';

  @override
  String get yesterday => '昨日';

  @override
  String get earlier => 'それ以前';

  @override
  String get justNow => 'たった今';

  @override
  String minutesAgo(Object n) {
    return '$n分前';
  }

  @override
  String hoursAgo(Object n) {
    return '$n時間前';
  }

  @override
  String daysAgo(Object n) {
    return '$n日前';
  }

  @override
  String monthsAgo(Object n) {
    return '$nか月前';
  }

  @override
  String get nowShort => '今';

  @override
  String minutesShort(Object n) {
    return '$n分';
  }

  @override
  String hoursShort(Object n) {
    return '$n時間';
  }

  @override
  String daysShort(Object n) {
    return '$n日';
  }

  @override
  String showsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ドラマ$n本',
    );
    return '$_temp0';
  }

  @override
  String moviesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '映画$n本',
    );
    return '$_temp0';
  }

  @override
  String episodeN(Object n) {
    return '第$n話';
  }

  @override
  String seasonN(Object n) {
    return 'シーズン$n';
  }

  @override
  String seasonsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '全$nシーズン',
    );
    return '$_temp0';
  }

  @override
  String get watching => '視聴中';

  @override
  String get planToWatch => '観たい';

  @override
  String get completed => '視聴済み';

  @override
  String get stopped => '中断';

  @override
  String get notStarted => '未視聴';

  @override
  String get watchLater => 'あとで観る';

  @override
  String get notAdded => '未追加';

  @override
  String get newEpisode => '新エピソード';

  @override
  String get statusEnded => '完結';

  @override
  String get statusContinuing => '放送中';

  @override
  String get statusUpcoming => '近日公開';

  @override
  String get statusReleased => '公開済み';

  @override
  String get statusAnnounced => '制作発表';

  @override
  String get statusInProduction => '制作中';

  @override
  String get statusCancelled => '打ち切り';

  @override
  String get genreAction => 'アクション';

  @override
  String get genreAdventure => 'アドベンチャー';

  @override
  String get genreAnimation => 'アニメーション';

  @override
  String get genreAnime => 'アニメ';

  @override
  String get genreChildren => 'キッズ';

  @override
  String get genreComedy => 'コメディ';

  @override
  String get genreCrime => '犯罪';

  @override
  String get genreDocumentary => 'ドキュメンタリー';

  @override
  String get genreDrama => 'ドラマ';

  @override
  String get genreFamily => 'ファミリー';

  @override
  String get genreFantasy => 'ファンタジー';

  @override
  String get genreFood => 'グルメ';

  @override
  String get genreGameShow => 'クイズ番組';

  @override
  String get genreHistory => '歴史';

  @override
  String get genreHorror => 'ホラー';

  @override
  String get genreMartialArts => '格闘技';

  @override
  String get genreMiniSeries => 'ミニシリーズ';

  @override
  String get genreMusic => '音楽';

  @override
  String get genreMusical => 'ミュージカル';

  @override
  String get genreMystery => 'ミステリー';

  @override
  String get genreNews => 'ニュース';

  @override
  String get genrePsychological => '心理';

  @override
  String get genreReality => 'リアリティ番組';

  @override
  String get genreRomance => '恋愛';

  @override
  String get genreSciFi => 'SF';

  @override
  String get genreSliceOfLife => '日常';

  @override
  String get genreSoap => 'ソープオペラ';

  @override
  String get genreSport => 'スポーツ';

  @override
  String get genreSupernatural => '超自然';

  @override
  String get genreSuspense => 'サスペンス';

  @override
  String get genreTalkShow => 'トーク番組';

  @override
  String get genreThriller => 'スリラー';

  @override
  String get genreTravel => '旅';

  @override
  String get genreWar => '戦争';

  @override
  String get genreWestern => '西部劇';

  @override
  String get introTitle1a => '賢く記録。';

  @override
  String get introTitle1b => '次がすぐわかる。';

  @override
  String get introBody1 => 'NextCueは、ドラマと映画のホームです。次に観るエピソードがいつでも正確にわかります。';

  @override
  String get introTitle2a => 'スワイプで視聴済み。';

  @override
  String get introTitle2b => 'それだけ。';

  @override
  String get introBody2 => 'スワイプすれば視聴済み、逆にスワイプすれば元どおり。これまでにない速さで記録できます。';

  @override
  String get introTitle3a => '迷ったら？';

  @override
  String get introTitle3b => '回して決めよう。';

  @override
  String get introBody3 => 'ルーレットやコイントスが、リストから今夜の一本を選びます。探す時間を、観る時間に。';

  @override
  String get introTitle4a => 'あなたの棚。';

  @override
  String get introTitle4b => 'あなたの記録。';

  @override
  String get introBody4 =>
      '観終えた作品はコレクション棚に並び、観たエピソードの一つひとつが、あなただけの統計とグラフになります。';

  @override
  String get introContinue => '続ける';

  @override
  String get introJoin => 'はじめる';

  @override
  String introLegal(Object terms, Object privacy) {
    return '続けると、$termsと$privacyに同意したことになります。';
  }

  @override
  String get introTerms => '利用規約';

  @override
  String get introPrivacy => 'プライバシーポリシー';

  @override
  String get tagline => 'すべてのドラマを記録。見逃しゼロ。';

  @override
  String get displayName => '表示名';

  @override
  String get logIn => 'ログイン';

  @override
  String get register => '新規登録';

  @override
  String get createAccount => 'アカウントを作成';

  @override
  String get continueWithApple => 'Appleで続ける';

  @override
  String get continueWithGoogle => 'Googleで続ける';

  @override
  String get forgotPassword => 'パスワードをお忘れですか？';

  @override
  String get enterEmailFirst => '上にメールアドレスを入力して、もう一度タップしてください。';

  @override
  String resetLinkSent(Object email) {
    return '$emailのアカウントがあれば、再設定リンクをお送りしました。';
  }

  @override
  String get haveAccount => 'アカウントをお持ちですか？';

  @override
  String get noAccount => 'アカウントをお持ちでないですか？';

  @override
  String get tryDemo => 'デモを試す';

  @override
  String get tryDemoHint => '作品が入った状態のアカウントです';

  @override
  String get hidePassword => 'パスワードを隠す';

  @override
  String get showPassword => 'パスワードを表示';

  @override
  String get ruleLength => '8文字以上';

  @override
  String get ruleUpper => '大文字を1つ';

  @override
  String get ruleLower => '小文字を1つ';

  @override
  String get ruleNumber => '数字を1つ';

  @override
  String get ruleNoName => '名前やメールの一部を含まない';

  @override
  String passwordNeeds(Object rules) {
    return 'パスワードに必要な条件: $rules。';
  }

  @override
  String get authNeedsOnline => 'この操作にはオンラインアカウントが必要です。';

  @override
  String get authCancelled => 'ログインをキャンセルしました。';

  @override
  String get authInvalidEmail => '有効なメールアドレスを入力してください。';

  @override
  String get authShortPassword => 'パスワードは6文字以上にしてください。';

  @override
  String get authEmailTaken => 'このメールアドレスのアカウントは既にあります。';

  @override
  String get authNoAccount => 'このメールアドレスのアカウントはありません。先に登録してください。';

  @override
  String get authWrongPassword => 'パスワードが違います。';

  @override
  String get authNotSignedIn => 'ログインしていません。';

  @override
  String get authGoogleFailed => 'Googleでログインできませんでした。もう一度お試しください。';

  @override
  String get authNotAllowedHere => 'このアドレスからはログインできません。';

  @override
  String get authWeakPassword => 'パスワードが弱すぎます。';

  @override
  String get authLinkUsed => 'リンクの期限が切れたか、使用済みです。新しいメールをリクエストしてください。';

  @override
  String get authLoginAgain => '安全のため、一度ログアウトしてログインし直してからお試しください。';

  @override
  String get authEmailSentRecently => '先ほどメールをお送りしました。受信トレイを確認するか、1分ほどお待ちください。';

  @override
  String get authWrongLogin => 'メールアドレスかパスワードが違います。';

  @override
  String get authDisabled => 'このアカウントは無効になっています。';

  @override
  String get authTooManyTries => '試行回数が多すぎます。少し待ってからお試しください。';

  @override
  String get authNoConnection => '接続できません。ネットワークを確認してもう一度お試しください。';

  @override
  String get authMethodOff => 'このログイン方法は、まだこのアプリで使えません。';

  @override
  String get authUsePassword => 'このメールアドレスには既にアカウントがあります。パスワードでログインしてください。';

  @override
  String get authAllowPopups => 'このサイトのポップアップを許可してから、もう一度お試しください。';

  @override
  String get authEmailConfirmed => 'メールアドレスを確認しました。ログインして続けてください。';

  @override
  String get authNameLength => '名前は1〜40文字にしてください。';

  @override
  String get authSessionExpired => 'セッションの期限が切れました。もう一度ログインしてください。';

  @override
  String get emailNotSent => 'メールを送信できませんでした。もう一度お試しください。';

  @override
  String get codeNotSent => 'コードを送信できませんでした。';

  @override
  String get codeNotChecked => 'コードを確認できませんでした。もう一度お試しください。';

  @override
  String codeWait(Object seconds) {
    return '次のコードをリクエストするまで$seconds秒お待ちください。';
  }

  @override
  String get codeTooManyToday => '本日のコードの上限に達しました。明日お試しください。';

  @override
  String get codeAskFirst => '先に新しいコードをリクエストしてください。';

  @override
  String get codeExpiredAsk => 'コードの期限が切れました。新しいコードをリクエストしてください。';

  @override
  String get codeTooManyTries => '間違いが多すぎます。新しいコードをリクエストしてください。';

  @override
  String codeWrong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'コードが違います。あと$n回試せます。',
    );
    return '$_temp0';
  }

  @override
  String get verifyTitle => 'メールアドレスの確認';

  @override
  String get verifySixDigits => 'コードの6桁をすべて入力してください。';

  @override
  String get verifyYourAddress => 'あなたのアドレス';

  @override
  String verifyCodeResent(Object email) {
    return '$emailに新しいコードを送りました。';
  }

  @override
  String verifyLinkResent(Object email, Object button) {
    return '$emailに確認リンクを送りました。開いてから「$button」をタップしてください。';
  }

  @override
  String verifyLinkIntro(Object email) {
    return '$emailに確認リンクを送りました。この端末で開いてから戻ってきてください。届かない場合は迷惑メールをご確認ください。';
  }

  @override
  String verifyCodeIntro(Object email) {
    return '$emailに6桁のコードを送りました。下に入力してください。届かない場合は迷惑メールをご確認ください。';
  }

  @override
  String get verifyOpenedLink => 'リンクを開きました';

  @override
  String get verifyNotYet => 'まだ確認できていません。先にメールのリンクを開いてください。';

  @override
  String get confirm => '確認';

  @override
  String verifySendAgainIn(Object seconds) {
    return '$seconds秒後に再送できます';
  }

  @override
  String get verifySendAgain => 'メールを再送';

  @override
  String get verifyOtherAccount => '別のアカウントを使う';

  @override
  String get watchList => 'リスト';

  @override
  String get upcoming => '配信予定';

  @override
  String get watchlistEmpty => 'リストは空です！';

  @override
  String get watchlistEmptyHint => '観たいドラマを追加しましょう。';

  @override
  String get browseAllShows => 'ドラマをすべて見る';

  @override
  String get browseAllMovies => '映画をすべて見る';

  @override
  String get continueWatching => '続きを観る';

  @override
  String get staleShows => 'しばらく観ていない作品';

  @override
  String get allFiltered => 'すべて非表示になっています';

  @override
  String get allFilteredHint => '「設定 > 配信予定」で放送局の絞り込みを変更できます。';

  @override
  String get filterNetworks => '放送局を絞り込む';

  @override
  String get nothingUpcoming => '配信予定はまだありません！';

  @override
  String get nothingUpcomingHint => '記録しているドラマのエピソードがここに表示されます。';

  @override
  String get thisWeek => '今週';

  @override
  String get later => '今週以降';

  @override
  String get scrollUpForHistory => '上にスクロールすると最近観た作品が見られます';

  @override
  String get nothingAiring => 'この日の放送はありません。';

  @override
  String caughtUpCount(Object n) {
    return '最新話まで視聴済み（$n）';
  }

  @override
  String get allCaughtUp => '最新話まで視聴済み';

  @override
  String unwatchedSnack(Object title, Object episode) {
    return '$title $episodeを未視聴に戻しました';
  }

  @override
  String watchedSnack(Object title, Object episode) {
    return '$title $episodeを視聴済みにしました';
  }

  @override
  String get latest => '最新';

  @override
  String get days => '日後';

  @override
  String get unwatch => '未視聴に戻す';

  @override
  String get upcomingMoviesEmpty => '公開予定の映画はありません！';

  @override
  String get upcomingMoviesHint => '観たい映画を追加しましょう。';

  @override
  String get watchNext => '次に観る';

  @override
  String get watchHistory => '視聴履歴';

  @override
  String get historyEmpty => 'まだ何も観ていません。\nチェックしたエピソードがここに並び、間違えても元に戻せます。';

  @override
  String historyLast(Object n) {
    return '最近の$n話';
  }

  @override
  String get historyAll => 'これまでに観たものは以上です';

  @override
  String historySeeAll(Object n) {
    return '履歴をすべて見る（$n）';
  }

  @override
  String watchedAgo(Object ago) {
    return '$agoに視聴';
  }

  @override
  String get markNotWatched => '未視聴に戻す';

  @override
  String get markedNotWatched => '未視聴に戻しました';

  @override
  String markEpisodeWatched(Object episode) {
    return '$episodeを視聴済みにする';
  }

  @override
  String get unwatchLast => '最後のエピソードを未視聴に戻す';

  @override
  String markAllWatched(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '全$n話を視聴済みにする',
    );
    return '$_temp0';
  }

  @override
  String get clearHistoryOfTitle => 'この作品の視聴履歴を消去';

  @override
  String get addFavourite => 'お気に入りに追加';

  @override
  String get removeFavourite => 'お気に入りから外す';

  @override
  String shelfFull(Object n) {
    return 'お気に入りの棚がいっぱいです（$n本）。先に1本外してください。';
  }

  @override
  String get openDetails => '詳細を開く';

  @override
  String get removeFromLists => 'リストから削除';

  @override
  String episodesOf(Object watched, Object total) {
    return '$total話中$watched話';
  }

  @override
  String episodesWatchedOf(Object watched, Object total) {
    return '$total話中$watched話視聴済み';
  }

  @override
  String get status => 'ステータス';

  @override
  String removedFromLists(Object title) {
    return '$titleをリストから削除しました';
  }

  @override
  String addedToPlan(Object title) {
    return '$titleを「観たい」に追加しました';
  }

  @override
  String get removeShowQ => 'このドラマを削除しますか？';

  @override
  String get removeMovieQ => 'この映画を削除しますか？';

  @override
  String removeManyQ(Object titles) {
    return '$titlesを削除しますか？';
  }

  @override
  String removeSure(Object titles) {
    return 'ライブラリから$titlesを削除してもよろしいですか？';
  }

  @override
  String removeKeepQ(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n話を視聴済みです。',
    );
    return '$_temp0履歴と統計に残しますか？それとも一緒に削除しますか？';
  }

  @override
  String get keepHistory => '履歴を残す';

  @override
  String get deleteEpisodes => 'エピソードも削除';

  @override
  String removedTitles(Object titles) {
    return '$titlesを削除しました';
  }

  @override
  String removedTitlesHistory(Object titles) {
    return '$titlesと視聴済みエピソードを削除しました';
  }

  @override
  String get upNext => '次のエピソード';

  @override
  String episodeMarkedWatched(Object episode) {
    return '$episodeを視聴済みにしました';
  }

  @override
  String get markWatched => '視聴済みにする';

  @override
  String get markedWatched => '視聴済みにしました';

  @override
  String get watchedRewind => '視聴済み。巻き戻しをお忘れなく。';

  @override
  String get tape => 'テープ';

  @override
  String get tapeHint => 'ダブルタップで手に取る';

  @override
  String get tapeTurnHint => 'テープ。横にドラッグすると回せます。';

  @override
  String get tapeTurned => '回しました';

  @override
  String get tapeFront => '表面';

  @override
  String get tapeSpine => '背';

  @override
  String get tapeOpenSide => '開いた側、テープのラベル';

  @override
  String get tapeBack => '裏面';

  @override
  String tapeDegrees(Object n) {
    return '$n度';
  }

  @override
  String tapeNext(Object episode) {
    return '次は$episode';
  }

  @override
  String get favourites => 'お気に入り';

  @override
  String get favouritesEmpty => 'ドラマや映画のハートをタップすると、テープが棚に並びます。';

  @override
  String get about => '概要';

  @override
  String get episodes => 'エピソード';

  @override
  String get more => 'その他';

  @override
  String get startWatching => '観始める';

  @override
  String get customize => 'カスタマイズ';

  @override
  String get takeOffShelf => '棚から外す';

  @override
  String get addToShelf => 'お気に入りの棚に追加';

  @override
  String get stopWatching => '視聴をやめる';

  @override
  String get removeShow => 'ドラマを削除';

  @override
  String get removeMovie => '映画を削除';

  @override
  String shareTitle(Object title) {
    return '$titleをNextCueで記録中';
  }

  @override
  String get copied => 'コピーしました';

  @override
  String get changePoster => 'ポスターを変更';

  @override
  String get changeBanner => 'バナーを変更';

  @override
  String get cast => 'キャスト';

  @override
  String get peopleAlsoWatched => 'こちらも観られています';

  @override
  String get whereToWatch => '視聴できるサービス';

  @override
  String get lookingUp => '検索中…';

  @override
  String get offersFailed => '今は確認できません。あとでもう一度お試しください。';

  @override
  String notOnJustWatch(Object country) {
    return 'JustWatchに$countryでの情報はありません';
  }

  @override
  String get dataFromJustWatch => 'データ提供: JustWatch';

  @override
  String get offerStream => '見放題';

  @override
  String get offerFree => '無料';

  @override
  String get offerRent => 'レンタル';

  @override
  String get offerBuy => '購入';

  @override
  String get offerYours => '契約中';

  @override
  String get offerYourService => '契約中のサービス';

  @override
  String get askInterestShow => 'このドラマのどこに惹かれますか？';

  @override
  String get askInterestMovie => 'この映画のどこに惹かれますか？';

  @override
  String get pickAny => 'いくつでも選べます';

  @override
  String get interestCast => 'キャスト';

  @override
  String get interestPremise => '設定・ストーリー';

  @override
  String get interestCreators => '制作者';

  @override
  String get interestNetwork => '放送局・配信元';

  @override
  String get interestStudio => 'スタジオ';

  @override
  String get interestFranchise => 'シリーズや世界観';

  @override
  String get interestReviews => 'レビュー';

  @override
  String get interestFriend => '友人のおすすめ';

  @override
  String get askRecommend => '人にすすめたいですか？';

  @override
  String get yes => 'はい';

  @override
  String get maybe => 'どちらとも';

  @override
  String get no => 'いいえ';

  @override
  String get showInfo => '作品情報';

  @override
  String get movieInfo => '作品情報';

  @override
  String addedByShow(Object n) {
    return '$n人がこのドラマを追加';
  }

  @override
  String addedByMovie(Object n) {
    return '$n人がこの映画を追加';
  }

  @override
  String traktRating(Object rating, Object votes) {
    return 'Traktの評価は10点中$rating点、$votes票';
  }

  @override
  String get continueTracking => '記録を続ける';

  @override
  String get allEpisodes => '全エピソード';

  @override
  String markedUnwatchedX(Object what) {
    return '$whatを未視聴に戻しました';
  }

  @override
  String markedWatchedX(Object what) {
    return '$whatを視聴済みにしました';
  }

  @override
  String get whereWatched => 'どこで観ましたか？';

  @override
  String get whereTheater => '映画館';

  @override
  String get whereOther => 'その他';

  @override
  String get whereUnofficial => '非公式';

  @override
  String get rateShow => 'このドラマを評価';

  @override
  String get rateMovie => 'この映画を評価';

  @override
  String get showRating => 'ドラマの評価';

  @override
  String get movieRating => '映画の評価';

  @override
  String get noArtwork => 'ほかの画像はありません。';

  @override
  String get posterUpdated => 'ポスターを変更しました';

  @override
  String get bannerUpdated => 'バナーを変更しました';

  @override
  String get selected => '選択中';

  @override
  String get spoilersAhead => 'ネタバレ注意';

  @override
  String get spoilersBody =>
      'このエピソードはまだ視聴済みになっていません。ディスカッションでは内容がすべて語られています。\n\n先に視聴済みにするか、承知のうえでのぞいてください。';

  @override
  String get notYet => 'まだ';

  @override
  String get peekAnyway => 'それでも見る';

  @override
  String get markAsWatched => '視聴済みにする';

  @override
  String get watched => '視聴済み';

  @override
  String get notWatched => '未視聴';

  @override
  String get markToRate => '視聴済みにすると、評価やリアクション、お気に入りのキャラ選びができます。';

  @override
  String get watchedOn => '観た端末';

  @override
  String get devicePhone => 'スマホ';

  @override
  String get deviceTablet => 'タブレット';

  @override
  String get deviceLaptop => 'パソコン';

  @override
  String get rateBad => 'いまいち';

  @override
  String get rateOk => '普通';

  @override
  String get rateGood => '良い';

  @override
  String get rateGreat => 'すごく良い';

  @override
  String get rateWow => '最高';

  @override
  String get rateEpisode => 'このエピソードを評価';

  @override
  String get episodeRating => 'エピソードの評価';

  @override
  String get rating => '評価';

  @override
  String get notRated => '未評価';

  @override
  String starsOf(Object n) {
    return '5つ星中$n';
  }

  @override
  String get howFeel => 'どう感じましたか？';

  @override
  String get feelShocked => '衝撃';

  @override
  String get feelFrustrated => 'もどかしい';

  @override
  String get feelSad => '悲しい';

  @override
  String get feelReflective => '考えさせられた';

  @override
  String get feelTouched => '感動';

  @override
  String get feelAmused => '楽しい';

  @override
  String get feelScared => '怖い';

  @override
  String get feelBored => '退屈';

  @override
  String get feelUnderstood => '共感';

  @override
  String get feelThrilled => '興奮';

  @override
  String get feelConfused => '混乱';

  @override
  String get feelTense => '緊張';

  @override
  String get favoriteQ => 'お気に入りは誰？';

  @override
  String get episodeInfo => 'エピソード情報';

  @override
  String get noSynopsis => '説明はまだありません。';

  @override
  String get pullForDiscussion => '引き上げるとディスカッションへ';

  @override
  String get discussionLocked => 'ディスカッションはロック中';

  @override
  String get discussionLockedHint => '先に最後まで観てください。ネタバレがあります。';

  @override
  String get unlockDiscussion => 'ディスカッションを開く';

  @override
  String get discussion => 'ディスカッション';

  @override
  String get write => '書く';

  @override
  String get commentsFailed => 'コメントを読み込めませんでした。あとでもう一度お試しください。';

  @override
  String get noEpisodeComments => 'このエピソードにはまだコメントがありません。';

  @override
  String get commentMinWords => '5語以上で書いてください。';

  @override
  String get commentDemo => 'コメントにはご自分のアカウントが必要です。デモはお試し用です。';

  @override
  String get commentConnectTitle => 'Traktを連携して参加';

  @override
  String get commentConnectBody =>
      'コメント、返信、いいねはTraktアカウントで投稿されます。設定で一度だけ連携してください。';

  @override
  String get notNow => '今はしない';

  @override
  String get openSettings => '設定を開く';

  @override
  String get postFailed => '投稿できませんでした。もう一度お試しください。';

  @override
  String get addComment => 'コメントを追加';

  @override
  String replyTo(Object user) {
    return '$userさんに返信';
  }

  @override
  String get commentRules => 'Traktに英語で投稿されます。5語以上。';

  @override
  String get commentHint => 'いかがでしたか？';

  @override
  String commentReview(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n語');
    return '$_temp0: Traktではレビューとして投稿されます。';
  }

  @override
  String get containsSpoilers => 'ネタバレを含む';

  @override
  String get containsSpoilersHint => 'ほかの人にはタップするまで隠されます。';

  @override
  String get posting => '投稿中…';

  @override
  String get post => '投稿';

  @override
  String get fromTrakt => 'Traktより';

  @override
  String get writeComment => 'コメントを書く';

  @override
  String get sortBy => '並べ替え';

  @override
  String get popular => '人気順';

  @override
  String get newest => '新着順';

  @override
  String get noComments => 'コメントはまだありません。';

  @override
  String get spoilerTap => 'ネタバレ・タップで表示';

  @override
  String get review => 'レビュー';

  @override
  String ratedOf(Object n) {
    return '評価 $n/10';
  }

  @override
  String get like => 'いいね';

  @override
  String get unlike => 'いいねを取り消す';

  @override
  String get reply => '返信';

  @override
  String get repliesFailed => '返信を読み込めませんでした。';

  @override
  String repliesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '返信$n件',
    );
    return '$_temp0';
  }

  @override
  String get traktUser => 'Traktユーザー';

  @override
  String get feed => 'フィード';

  @override
  String get discover => '発見';

  @override
  String get activity => 'アクティビティ';

  @override
  String get search => '検索';

  @override
  String get searchShowsMovies => 'ドラマや映画を検索';

  @override
  String get showsAndMovies => 'ドラマと映画';

  @override
  String get users => 'ユーザー';

  @override
  String get groups => 'グループ';

  @override
  String get keepTyping => '続けて入力…';

  @override
  String get sorry => 'ごめんなさい！';

  @override
  String noMatchesFor(Object query) {
    return '「$query」に一致する作品は見つかりませんでした';
  }

  @override
  String get noMatches => '見つかりませんでした';

  @override
  String get trendingFallback => '今週NextCueで話題の作品です。';

  @override
  String get tasteProfile => 'あなたの好み';

  @override
  String get tastePersonalise => 'おすすめを自分好みに';

  @override
  String get tasteIn30s => '30秒で好みを教えてください';

  @override
  String favouritesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'お気に入り$n本',
    );
    return '$_temp0';
  }

  @override
  String get topShowsForYou => 'あなたへのおすすめドラマ';

  @override
  String get moviesForYou => 'あなたへのおすすめ映画';

  @override
  String get mostAnticipated => '期待の新作ドラマ';

  @override
  String get trendingMovies => '話題の映画';

  @override
  String get decideForMe => '決められない？おまかせで選びます';

  @override
  String decideCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n本のドラマから選ぶ',
    );
    return '$_temp0';
  }

  @override
  String get decideNeedsTwo => 'リストにドラマを2本以上追加してください';

  @override
  String watchedByCount(Object n) {
    return '$n人が視聴';
  }

  @override
  String get browse => '見てまわる';

  @override
  String get tvShows => 'ドラマ';

  @override
  String get browseFailed => '作品を読み込めませんでした。';

  @override
  String get browseEmpty => '今は表示できる作品がありません。';

  @override
  String get decide => 'おまかせ';

  @override
  String get decideEmpty => 'リストにドラマを\n2本以上追加してください。';

  @override
  String get flipAgain => 'もう一度投げる';

  @override
  String get spinAgain => 'もう一度回す';

  @override
  String get rollAgain => 'もう一度引く';

  @override
  String get pickIs => '選ばれたのは…';

  @override
  String get spinning => '回転中…';

  @override
  String get flickWheel => 'ルーレットをはじくか「回す」をタップ';

  @override
  String get spin => '回す';

  @override
  String showsInDrum(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ドラマ$n本から抽選',
    );
    return '$_temp0';
  }

  @override
  String get rolling => '抽選中…';

  @override
  String get roll => '抽選する';

  @override
  String get flipping => 'コイントス中…';

  @override
  String get flip => 'コインを投げる';

  @override
  String get tonightWatching => '今夜観るのは';

  @override
  String get collection => 'コレクション';

  @override
  String get noTapes => 'テープはまだありません';

  @override
  String get noTapesHint => 'ドラマや映画を記録して棚を埋めましょう。';

  @override
  String tapesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'テープ$n本',
    );
    return '$_temp0';
  }

  @override
  String shelfRange(Object from, Object to, Object total) {
    return '$from〜$to / $total';
  }

  @override
  String selectedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n件選択中',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => '選択を解除';

  @override
  String get listView => 'リスト表示';

  @override
  String get tileView => 'タイル表示';

  @override
  String get noShowsYet => 'ドラマはまだありません';

  @override
  String get noMoviesYet => '映画はまだありません';

  @override
  String get addShowsHint => '「探す」からドラマを追加すると、ここに表示されます。';

  @override
  String get addMoviesHint => '「探す」から映画を追加すると、ここに表示されます。';

  @override
  String removeTitles(Object titles) {
    return '$titlesを削除';
  }

  @override
  String get selectForRemoval => '削除する作品として選択';

  @override
  String watchedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n話視聴済み',
    );
    return '$_temp0';
  }

  @override
  String get next => '次へ';

  @override
  String get showMyPicks => 'おすすめを見る';

  @override
  String get quizGenresTitle => 'どんな作品が好きですか？';

  @override
  String get quizGenresHint => 'いくつでも選べます。おすすめの参考にします。';

  @override
  String get quizPlenty => 'もう十分です。あなたの好みがわかりました。';

  @override
  String get quizTap => '作品をタップすると、似た作品をいくつか提案します。';

  @override
  String quizProgress(Object percent) {
    return '好みの把握度 $percent%。続けても、いつ終えてもかまいません。';
  }

  @override
  String get quizTitlesTitle => 'お気に入りをいくつか選択';

  @override
  String get quizTitlesHint => '楽しめたドラマや映画をタップしてください。';

  @override
  String get quizThreeBest => '3本以上がおすすめです。';

  @override
  String quizPicked(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n本選択中。',
    );
    return '$_temp0';
  }

  @override
  String likeTitle(Object title) {
    return '$titleに似た作品';
  }

  @override
  String get tasteIntro =>
      'NextCueは、好きな作品、評価、視聴から学びます。ここで調整すると「探す」のおすすめがすぐに変わります。';

  @override
  String get tasteWeThink => 'あなたの好みの予想';

  @override
  String get tasteGenres => '好きなジャンル';

  @override
  String get tasteLoved => '大好きな作品';

  @override
  String get tasteLovedEmpty => '大好きな作品を追加すると、似た作品を探します。';

  @override
  String get tasteNotForYou => '好みではない作品';

  @override
  String get tasteNotForYouEmpty => 'ここにある作品と似た作品は、あまり表示されません。';

  @override
  String get tasteAlso => 'こちらも参考にしています';

  @override
  String tasteSourceRated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '8点以上をつけた$n作品',
    );
    return '$_temp0';
  }

  @override
  String get tasteSourceWatched => 'いちばん観ているドラマ';

  @override
  String get tasteSourceTrakt => 'Traktのおすすめ（連携している場合）';

  @override
  String get tasteStart => 'まずは下からジャンルや作品をいくつか選んでください。';

  @override
  String tasteLess(Object genres) {
    return 'あまり好みではない: $genres';
  }

  @override
  String removeTitle(Object title) {
    return '$titleを削除';
  }

  @override
  String get tasteAddLoved => '大好きなドラマや映画';

  @override
  String get tasteAddNot => '好みではないドラマや映画';

  @override
  String get guest => 'ゲスト';

  @override
  String get tvTime => 'ドラマの視聴時間';

  @override
  String get episodesWatched => '観たエピソード';

  @override
  String get movieTime => '映画の視聴時間';

  @override
  String get moviesWatched => '観た映画';

  @override
  String get favouritesShelf => 'お気に入りの棚';

  @override
  String get stats => '統計';

  @override
  String get trackShowsHint => '記録したドラマがここに表示されます';

  @override
  String get trackMoviesHint => '記録した映画がここに表示されます';

  @override
  String get edit => '編集';

  @override
  String get inviteText => 'NextCueで一緒にドラマを記録しよう！';

  @override
  String get inviteCopied => '招待文をコピーしました';

  @override
  String get helpCenter => 'ヘルプ';

  @override
  String get helpText =>
      '• エピソード横のチェックをタップすると視聴済みになります。\n• ドラマや映画を長押しするとクイック操作が開きます。\n• リストを下に引くと視聴履歴が表示され、元に戻すこともできます。\n• 「探す」の＋ボタンで「観たい」に追加できます。';

  @override
  String get helpCredit => '作品データ提供: TheTVDB。';

  @override
  String get gotIt => 'OK';

  @override
  String get following => 'フォロー中';

  @override
  String get followers => 'フォロワー';

  @override
  String get months => 'か月';

  @override
  String get daysAmount => '日';

  @override
  String get hours => '時間';

  @override
  String get searchFollowing => 'フォロー中を検索';

  @override
  String get peopleYouFollow => 'フォローしている人';

  @override
  String get followsYou => 'フォローされています';

  @override
  String get follow => 'フォロー';

  @override
  String get notifications => '通知';

  @override
  String get editProfile => 'プロフィールを編集';

  @override
  String get female => '女性';

  @override
  String get male => '男性';

  @override
  String get nonBinary => 'ノンバイナリー';

  @override
  String get otherGender => 'その他';

  @override
  String get preferNotToSay => '回答しない';

  @override
  String get birthYear => '生まれた年';

  @override
  String get gender => '性別';

  @override
  String get personalInfo => '個人情報';

  @override
  String get onlyYouSee => 'あなただけに表示されます。';

  @override
  String get saving => '保存中…';

  @override
  String get removing => '削除中…';

  @override
  String get coverUpdated => 'カバーを変更しました';

  @override
  String get demoReadOnly => 'デモのプロフィールは編集できません。';

  @override
  String get demoReadOnlyHint => '無料アカウントを作ると、自分の画像やカバーを設定できます。';

  @override
  String get coverPhoto => 'カバー画像';

  @override
  String get coverSet => '登録作品のアートワーク';

  @override
  String get coverHint => '登録したドラマや映画から選ぶ';

  @override
  String get searchCountries => '国を検索';

  @override
  String get chooseTitle => '作品を選ぶ';

  @override
  String get coverNeedsTitles => '先にドラマや映画を追加してください。カバーはその画像から選びます。';

  @override
  String get noTvdbArtwork => 'TVDBにこの作品の画像はまだありません。';

  @override
  String artworkN(Object n) {
    return '画像$n';
  }

  @override
  String get profilePhoto => 'プロフィール画像';

  @override
  String get yourPhoto => '設定済み';

  @override
  String get changePicture => 'プロフィール画像を変更';

  @override
  String get photoHintWeb => 'ファイルを選ぶか、ドラッグまたは貼り付け（Ctrl+V）';

  @override
  String get photoHintPhone => '写真から選ぶ';

  @override
  String get pictureUpdated => 'プロフィール画像を変更しました';

  @override
  String get photosFailed => '写真を開けませんでした。';

  @override
  String get checkingPicture => '画像を確認しています…';

  @override
  String get pictureRules =>
      '自分、ペット、キャラクター、ポスターなど、好きな画像を使えます。禁止: ヌード、性的または残虐な内容、自傷、憎悪や過激派のシンボル。';

  @override
  String get pictureChecked =>
      'どの画像も、表示される前にCloudflareが自動で確認します。Cloudflareに画像は残りません。';

  @override
  String get pictureRefused => 'この画像は使えませんでした';

  @override
  String get pictureRefusedNotice => '自動確認は完璧ではありません。間違いだと思う場合は、人が確認します。';

  @override
  String get askForReview => '人による確認を依頼';

  @override
  String get sendingForReview => '確認を依頼しています…';

  @override
  String get sentForReview => '確認を依頼しました';

  @override
  String get sentForReviewBody =>
      '確認を依頼しました。承認されるとプロフィール画像になります。結果は「プロフィール画像」に表示されます。';

  @override
  String get reviewPending => '前回の画像は、人による確認を待っています。';

  @override
  String get reviewRejected => '画像は人が確認し、承認されませんでした。';

  @override
  String get dropPicture => 'ここに画像をドロップ\nまたはCtrl+Vで貼り付け';

  @override
  String get noFilePicker =>
      'このブラウザではファイルを選べません。ここに画像をドラッグするか、Ctrl+Vで貼り付けてください。';

  @override
  String get chooseAnother => '別の画像を選ぶ';

  @override
  String get chooseFile => 'ファイルを選ぶ';

  @override
  String get refusedSexual => '露出が多いか、性的な画像のようです。';

  @override
  String get refusedGore => '残虐または流血のある画像のようです。';

  @override
  String get refusedHate => '過激派のシンボルが写っているようです。';

  @override
  String get refusedOther => 'この画像はプロフィール画像に使えません。';

  @override
  String get pictureUnreadable => 'このファイルは画像として読み込めません。';

  @override
  String get pictureTooLarge => '画像が大きすぎます。';

  @override
  String get pictureTooMany => '新しい画像が多すぎます。明日お試しください。';

  @override
  String get pictureCheckDown => '今は画像を確認できません。あとでもう一度お試しください。';

  @override
  String get pictureGone => 'その画像はもうありません。もう一度アップロードしてください。';

  @override
  String get profileNeedsOnline => 'プロフィールの編集にはオンラインアカウントが必要です。';

  @override
  String get nextCueUnreachable => 'NextCueに接続できません。接続を確認してください。';

  @override
  String get account => 'アカウント';

  @override
  String get app => 'アプリ';

  @override
  String get identification => '登録情報';

  @override
  String get userId => 'ユーザーID';

  @override
  String get changePassword => 'パスワードを変更';

  @override
  String get currentPassword => '現在のパスワード';

  @override
  String get newPassword => '新しいパスワード';

  @override
  String get passwordChanged => 'パスワードを変更しました';

  @override
  String get connectedApps => '連携アプリ';

  @override
  String get traktDemo => 'デモアカウントではTraktを使えません。連携するにはご自分のアカウントを作成してください。';

  @override
  String get importFromApps => 'ほかのアプリから取り込む';

  @override
  String get importFromAppsHint =>
      'TV Time、Letterboxd、IMDbなどの履歴をTrakt経由で取り込めます';

  @override
  String get traktOff => 'このバージョンではTraktが設定されていません。';

  @override
  String get streamingServices => '配信サービス';

  @override
  String get myServices => '契約中のサービス';

  @override
  String get pickServices => '利用中のサービスを選ぶ';

  @override
  String get readPrivacy => 'プライバシーと規約を読む';

  @override
  String get privateProfile => 'プロフィールを非公開にする';

  @override
  String get privateProfileHint =>
      '非公開にすると、フォローは承認制になります。アクティビティはフォロワーだけに表示されます。';

  @override
  String get logOut => 'ログアウト';

  @override
  String get deleteAccount => 'アカウントを削除';

  @override
  String get deleteAccountQ => 'アカウントを削除しますか？';

  @override
  String get deleteAccountBody =>
      'アカウント、視聴履歴、リスト、評価がすべての端末から完全に削除されます。元に戻せません。';

  @override
  String get passwordToConfirm => '確認のためパスワードを入力';

  @override
  String get deleteFailed => 'アカウントを削除できませんでした。もう一度お試しください。';

  @override
  String get deleteForever => '完全に削除';

  @override
  String get language => '言語';

  @override
  String get languageDevice => '端末と同じ';

  @override
  String get languageHint => '作品名は英語のままです。説明文は、TheTVDBにあればこの言語で表示されます。';

  @override
  String get commentLanguages => 'コメントの言語を選ぶ';

  @override
  String get commentLanguagesHint => '初期設定では英語と端末の言語のコメントが表示されます';

  @override
  String get theme => 'テーマ';

  @override
  String get themeSystem => '端末の設定に合わせる';

  @override
  String get themeLight => 'ライトモード';

  @override
  String get themeDark => 'ダークモード';

  @override
  String get accentColour => 'アクセントカラー';

  @override
  String get purple => 'パープル';

  @override
  String get red => 'レッド';

  @override
  String get blue => 'ブルー';

  @override
  String get green => 'グリーン';

  @override
  String get yellow => 'イエロー';

  @override
  String get orange => 'オレンジ';

  @override
  String get pink => 'ピンク';

  @override
  String get teal => 'ティール';

  @override
  String get recommendations => 'おすすめ';

  @override
  String get manageDisliked => '好みではないドラマや映画を管理';

  @override
  String get clearCache => 'キャッシュを消去';

  @override
  String get cacheCleared => 'キャッシュを消去しました';

  @override
  String get tvDataCredit => '番組データ: TheTVDB';

  @override
  String get episodesToDisplay => '表示するエピソード';

  @override
  String get showingAllNetworks => 'すべての放送局を表示中';

  @override
  String hidingNetworks(Object networks) {
    return '非表示: $networks';
  }

  @override
  String get hideWatched => '視聴済みエピソードを隠す';

  @override
  String get hideWatchedHint => '視聴済みにしたエピソードは「配信予定」から消えます';

  @override
  String get notAvailableYet => 'まだ使えません。今後のアップデートで対応します';

  @override
  String get showAll => 'すべて表示';

  @override
  String get noNetworks => '放送局はまだありません。ドラマを記録するとここに表示されます。';

  @override
  String get networksHint => '放送局をオフにすると、そのエピソードが「配信予定」に表示されません。';

  @override
  String get networkNothing => '予定なし';

  @override
  String upcomingEpisodes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '配信予定 $n話',
    );
    return '$_temp0';
  }

  @override
  String get servicesFailed => 'サービスを読み込めませんでした。タップして再試行。';

  @override
  String servicesIntro(Object country) {
    return '契約中または利用中のサービスを選んでください。「視聴できるサービス」で先頭に表示されます。対象の国: $country。';
  }

  @override
  String get notConnected => '未連携';

  @override
  String get traktPerkSync => '履歴、評価、リストを双方向で同期';

  @override
  String get traktPerkDevices => '一度の連携で、すべての端末で使えます';

  @override
  String get traktPerkComments => 'どの作品でもコメントを読み書き';

  @override
  String get traktPerkTaste => '好みに合った、よりよいおすすめ';

  @override
  String get connectTrakt => 'Traktと連携';

  @override
  String get traktConnected => 'Traktと連携しました。';

  @override
  String traktConnectedAs(Object name) {
    return '$nameとして連携中';
  }

  @override
  String get traktYourAccount => 'あなたのTraktアカウント';

  @override
  String get syncingNow => '同期中…';

  @override
  String get notSyncedYet => 'まだ同期していません';

  @override
  String syncedAgo(Object ago) {
    return '$agoに同期';
  }

  @override
  String get syncNow => '今すぐ同期';

  @override
  String changesWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n件の変更が送信待ち',
    );
    return '$_temp0';
  }

  @override
  String get autoSync => '自動同期';

  @override
  String get autoSyncOn => '変更は数秒で同期され、Traktはアプリの起動時と15分ごとに確認します';

  @override
  String get autoSyncOff => '「今すぐ同期」をタップするまで同期しません';

  @override
  String get whatToSync => '同期する内容';

  @override
  String get syncHistory => '観たエピソードと映画';

  @override
  String get ratings => '評価';

  @override
  String get syncRatings => '星の評価（Traktでは1〜10）';

  @override
  String get watchlist => 'ウォッチリスト';

  @override
  String get syncWatchlist => 'あとで観るドラマと映画';

  @override
  String get stoppedShows => '中断したドラマ';

  @override
  String get syncStopped => 'Traktでは「dropped」と表示されます';

  @override
  String get syncFavourites => 'Traktのお気に入り';

  @override
  String get disconnectTrakt => 'Traktとの連携を解除';

  @override
  String get disconnectTraktQ => 'Traktとの連携を解除しますか？';

  @override
  String get disconnectTraktBody =>
      'すべての端末で、NextCueはTraktアカウントを使わなくなります。Traktの履歴はそのまま残ります。';

  @override
  String get disconnect => '連携を解除';

  @override
  String get traktDisconnected => 'Traktとの連携を解除しました。';

  @override
  String get traktLimitTitle => 'Traktのアプリ数の上限です';

  @override
  String get traktLimitBody =>
      '無料アカウントで連携できるアプリ数の上限に達しているため、TraktがNextCueの連携を許可しませんでした。';

  @override
  String get traktLimitYouCan => 'NextCueを連携するには:';

  @override
  String get traktLimitDisconnect =>
      'trakt.tvで使っていないアプリの連携を解除し、もう一度「Traktと連携」をタップしてください。';

  @override
  String get traktLimitVip => 'または、より多くのアプリを連携できるTrakt VIPをご利用ください。';

  @override
  String get manageApps => '連携アプリを管理';

  @override
  String get learnVip => 'Trakt VIPについて';

  @override
  String get traktSupport =>
      'この上限なしでNextCueを使いたいですか？ご支援はTraktの有料APIの費用になり、全員の上限がなくなります。ご支援とご理解に感謝します！';

  @override
  String get traktCodeExpired => 'コードの期限が切れました。もう一度お試しください。';

  @override
  String get traktDenied => 'Traktでアクセスが拒否されました。';

  @override
  String get traktConnectTitle => 'Traktを連携';

  @override
  String traktOpenAndEnter(Object url) {
    return '$urlを開いて、このコードを入力してください:';
  }

  @override
  String get traktWindowCloses => '承認すると、この画面は閉じます。';

  @override
  String get traktCopyAndOpen => 'コードをコピーしてTraktを開く';

  @override
  String get traktFailed => 'Traktにログインできませんでした。';

  @override
  String get traktCancelled => 'Traktのログインをキャンセルしました。';

  @override
  String get traktMismatch => 'Traktのログイン情報が一致しませんでした。もう一度お試しください。';

  @override
  String get traktNotSetUp => 'Traktが設定されていません。';

  @override
  String get traktConnectFirst => '先にTraktを連携してください。';

  @override
  String get traktBusy => 'Traktが混み合っています。少し待ってからお試しください。';

  @override
  String get traktExpired => 'Traktのログイン期限が切れました。もう一度連携してください。';

  @override
  String traktHttp(Object code) {
    return 'Traktからエラーが返されました（$code）。';
  }

  @override
  String get traktUnreachable => '今はTraktに接続できません。少し待ってからお試しください。';

  @override
  String get traktAccountLimit => 'Traktアカウントの上限に達しました。Trakt VIPなら上限が増えます。';

  @override
  String get traktAppsLimit => 'Traktアカウントの連携アプリ数が上限に達しました。';

  @override
  String get traktUnknownTitle => 'Traktにはこの作品がまだありません。';

  @override
  String get syncTooMany => 'リクエストが多すぎます。まもなく自動で再試行します。';

  @override
  String get syncProblem => '同期で問題が発生しました。自動で再試行します。';

  @override
  String get importTitle => '視聴履歴を引き継ごう';

  @override
  String get importIntro => '3ステップ、約5分です。取り込みはTraktが行い、NextCueがTraktから受け取ります。';

  @override
  String get importStep1 => '前のアプリからデータを書き出す';

  @override
  String get importStep1Body =>
      '多くのアプリで履歴をファイルとしてダウンロードできます。下からアプリを選ぶと場所がわかります。';

  @override
  String get importStep2 => 'Traktでファイルを取り込む';

  @override
  String get importStep2Body =>
      'trakt.tvにログインし、Settings、Dataの順に開き、Importで前のアプリを選びます。ドラマと映画はTraktが照合します。';

  @override
  String get importOpenTrakt => 'Traktの取り込み画面を開く';

  @override
  String get importStep3Sync => 'NextCueを同期';

  @override
  String get importStep3Connect => 'NextCueでTraktを連携';

  @override
  String get importStep3SyncBody =>
      '戻ってきて「今すぐ同期」をタップしてください。Traktの履歴、評価、リストが、ここでの記録とまとめられます。何も削除されません。';

  @override
  String get importStep3ConnectBody =>
      '設定でTraktを連携してください。初回に、Traktの履歴、評価、リストが、ここでの記録とまとめられます。何も削除されません。';

  @override
  String get importNote =>
      '量が多いと、Traktでの処理に時間がかかることがあります。足りないものがあれば、あとでもう一度同期してください。';

  @override
  String get importSyncing => 'Traktと同期中…';

  @override
  String get importGoConnect => 'Traktの連携へ進む';

  @override
  String get importExportData => 'データを書き出す';

  @override
  String get importSaved => 'history.csvを保存しました';

  @override
  String get importApps => 'アプリ';

  @override
  String get importData => 'データ';

  @override
  String get importWord => '取り込み';

  @override
  String get connected => '連携済み';

  @override
  String get importTvTime =>
      'TV Timeにデータのコピーを請求してください（設定またはサポートページの「download my data」）。ファイルがメールで届きます。';

  @override
  String get importLetterboxd =>
      'Settings、Import & Export、Export your dataの順に進みます。';

  @override
  String get importImdb => 'RatingsまたはWatchlist、メニュー、Exportの順に進みます。';

  @override
  String get importNetflix =>
      'Account、Profile、Viewing activity、Download all（ページ下部）の順に進みます。';

  @override
  String get statEpisodeTime => 'エピソードの視聴時間';

  @override
  String get statEpisodes => '観たエピソードの合計';

  @override
  String statAcross(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n本のドラマで',
    );
    return '$_temp0';
  }

  @override
  String get statMostWatched => 'いちばん観たドラマ';

  @override
  String get statShowsByStatus => 'ステータス別のドラマ';

  @override
  String get statAddedShows => '追加したドラマ';

  @override
  String get statInLibrary => 'ライブラリ内';

  @override
  String get statMovieTime => '映画の視聴時間';

  @override
  String statOfLibrary(Object n) {
    return 'ライブラリの$n本中';
  }

  @override
  String get statMoviesByStatus => 'ステータス別の映画';

  @override
  String get statNothing => 'まだ何も記録していません。';

  @override
  String get advertisement => '広告';

  @override
  String get sponsored => 'スポンサー';
}
