// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get cancel => 'İptal';

  @override
  String get close => 'Kapat';

  @override
  String get save => 'Kaydet';

  @override
  String get remove => 'Kaldır';

  @override
  String get undo => 'Geri al';

  @override
  String get skip => 'Atla';

  @override
  String get back => 'Geri';

  @override
  String get add => 'Ekle';

  @override
  String get share => 'Paylaş';

  @override
  String get reload => 'Yeniden yükle';

  @override
  String get loading => 'Yükleniyor…';

  @override
  String get notSet => 'Ayarlanmadı';

  @override
  String get loadingFailed => 'Yüklenemedi.';

  @override
  String get errorTryAgain => 'Bir sorun oluştu. Tekrar dene.';

  @override
  String errorWithCode(Object code) {
    return 'Olmadı ($code). Tekrar dene.';
  }

  @override
  String get unknown => 'Bilinmiyor';

  @override
  String get show => 'Dizi';

  @override
  String get shows => 'Diziler';

  @override
  String get movie => 'Film';

  @override
  String get movies => 'Filmler';

  @override
  String get series => 'Dizi';

  @override
  String get explore => 'Keşfet';

  @override
  String get profile => 'Profil';

  @override
  String get settings => 'Ayarlar';

  @override
  String get email => 'E-posta';

  @override
  String get password => 'Şifre';

  @override
  String get username => 'Kullanıcı adı';

  @override
  String get country => 'Ülke';

  @override
  String get comments => 'Yorumlar';

  @override
  String get privacy => 'Gizlilik';

  @override
  String get today => 'Bugün';

  @override
  String get yesterday => 'Dün';

  @override
  String get earlier => 'Daha önce';

  @override
  String get justNow => 'az önce';

  @override
  String minutesAgo(Object n) {
    return '$n dk önce';
  }

  @override
  String hoursAgo(Object n) {
    return '$n sa önce';
  }

  @override
  String daysAgo(Object n) {
    return '$n g önce';
  }

  @override
  String monthsAgo(Object n) {
    return '$n ay önce';
  }

  @override
  String get nowShort => 'şimdi';

  @override
  String minutesShort(Object n) {
    return '$n dk';
  }

  @override
  String hoursShort(Object n) {
    return '$n sa';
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
      other: '$n dizi',
    );
    return '$_temp0';
  }

  @override
  String moviesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n film',
    );
    return '$_temp0';
  }

  @override
  String episodeN(Object n) {
    return '$n. bölüm';
  }

  @override
  String seasonN(Object n) {
    return '$n. sezon';
  }

  @override
  String seasonsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sezon',
    );
    return '$_temp0';
  }

  @override
  String get watching => 'İzliyorum';

  @override
  String get planToWatch => 'İzleyeceğim';

  @override
  String get completed => 'Tamamlandı';

  @override
  String get stopped => 'Bıraktım';

  @override
  String get notStarted => 'Başlanmadı';

  @override
  String get watchLater => 'Sonra izle';

  @override
  String get notAdded => 'Eklenmedi';

  @override
  String get newEpisode => 'Yeni bölüm';

  @override
  String get statusEnded => 'Sona erdi';

  @override
  String get statusContinuing => 'Devam ediyor';

  @override
  String get statusUpcoming => 'Yakında';

  @override
  String get statusReleased => 'Yayınlandı';

  @override
  String get statusAnnounced => 'Duyuruldu';

  @override
  String get statusInProduction => 'Yapım aşamasında';

  @override
  String get statusCancelled => 'İptal edildi';

  @override
  String get genreAction => 'Aksiyon';

  @override
  String get genreAdventure => 'Macera';

  @override
  String get genreAnimation => 'Animasyon';

  @override
  String get genreAnime => 'Anime';

  @override
  String get genreChildren => 'Çocuk';

  @override
  String get genreComedy => 'Komedi';

  @override
  String get genreCrime => 'Suç';

  @override
  String get genreDocumentary => 'Belgesel';

  @override
  String get genreDrama => 'Dram';

  @override
  String get genreFamily => 'Aile';

  @override
  String get genreFantasy => 'Fantastik';

  @override
  String get genreFood => 'Yemek';

  @override
  String get genreGameShow => 'Yarışma';

  @override
  String get genreHistory => 'Tarih';

  @override
  String get genreHorror => 'Korku';

  @override
  String get genreMartialArts => 'Dövüş sanatları';

  @override
  String get genreMiniSeries => 'Mini dizi';

  @override
  String get genreMusic => 'Müzik';

  @override
  String get genreMusical => 'Müzikal';

  @override
  String get genreMystery => 'Gizem';

  @override
  String get genreNews => 'Haber';

  @override
  String get genrePsychological => 'Psikolojik';

  @override
  String get genreReality => 'Reality şov';

  @override
  String get genreRomance => 'Romantik';

  @override
  String get genreSciFi => 'Bilim kurgu';

  @override
  String get genreSliceOfLife => 'Günlük yaşam';

  @override
  String get genreSoap => 'Pembe dizi';

  @override
  String get genreSport => 'Spor';

  @override
  String get genreSupernatural => 'Doğaüstü';

  @override
  String get genreSuspense => 'Gerilim';

  @override
  String get genreTalkShow => 'Talk şov';

  @override
  String get genreThriller => 'Polisiye gerilim';

  @override
  String get genreTravel => 'Seyahat';

  @override
  String get genreWar => 'Savaş';

  @override
  String get genreWestern => 'Western';

  @override
  String get introTitle1a => 'Daha akıllı takip.';

  @override
  String get introTitle1b => 'Sırada ne var, bil.';

  @override
  String get introBody1 =>
      'NextCue, dizilerinin ve filmlerinin evi. Sırada tam olarak hangi bölümün olduğunu her zaman bilirsin.';

  @override
  String get introTitle2a => 'Kaydır. İzlendi.';

  @override
  String get introTitle2b => 'Bitti.';

  @override
  String get introBody2 =>
      'Bir kaydırma bölümü izlendi yapar, geri kaydırma bunu geri alır. Takipte kalmak hiç bu kadar hızlı olmamıştı.';

  @override
  String get introTitle3a => 'Karar veremiyor musun?';

  @override
  String get introTitle3b => 'Çarkı çevir.';

  @override
  String get introBody3 =>
      'Bu akşam ne izleyeceğini listenden çark ya da yazı tura seçsin. Akşamın aramakla değil, izlemekle geçsin.';

  @override
  String get introTitle4a => 'Senin rafın.';

  @override
  String get introTitle4b => 'Senin istatistiklerin.';

  @override
  String get introBody4 =>
      'Bitirdiğin yapımlar koleksiyon rafına dizilir, izlediğin her bölüm kişisel istatistiklerini ve grafiklerini oluşturur.';

  @override
  String get introContinue => 'Devam et';

  @override
  String get introJoin => 'Katıl';

  @override
  String introLegal(Object terms, Object privacy) {
    return 'Devam ederek şunları kabul edersin: $terms ve $privacy.';
  }

  @override
  String get introTerms => 'Kullanım Koşulları';

  @override
  String get introPrivacy => 'Gizlilik Politikası';

  @override
  String get tagline => 'Her diziyi takip et. Hiçbir şeyi kaçırma.';

  @override
  String get displayName => 'Görünen ad';

  @override
  String get logIn => 'Giriş yap';

  @override
  String get register => 'Kaydol';

  @override
  String get createAccount => 'Hesap oluştur';

  @override
  String get continueWithApple => 'Apple ile devam et';

  @override
  String get continueWithGoogle => 'Google ile devam et';

  @override
  String get forgotPassword => 'Şifreni mi unuttun?';

  @override
  String get enterEmailFirst => 'E-postanı yukarıya yaz, sonra tekrar dokun.';

  @override
  String resetLinkSent(Object email) {
    return '$email için bir hesap varsa sıfırlama bağlantısı yolda.';
  }

  @override
  String get haveAccount => 'Zaten hesabın var mı?';

  @override
  String get noAccount => 'Hesabın yok mu?';

  @override
  String get tryDemo => 'Demoyu dene';

  @override
  String get tryDemoHint => 'Keşfetmen için dizilerle dolu hazır hesap';

  @override
  String get hidePassword => 'Şifreyi gizle';

  @override
  String get showPassword => 'Şifreyi göster';

  @override
  String get ruleLength => 'En az 8 karakter';

  @override
  String get ruleUpper => 'Bir büyük harf';

  @override
  String get ruleLower => 'Bir küçük harf';

  @override
  String get ruleNumber => 'Bir rakam';

  @override
  String get ruleNoName => 'Adının veya e-postanın hiçbir parçası olmamalı';

  @override
  String passwordNeeds(Object rules) {
    return 'Şifrede şunlar olmalı: $rules.';
  }

  @override
  String get authNeedsOnline => 'Bunun için çevrimiçi hesap gerekir.';

  @override
  String get authCancelled => 'Giriş iptal edildi.';

  @override
  String get authInvalidEmail => 'Geçerli bir e-posta adresi yaz.';

  @override
  String get authShortPassword => 'Şifre en az 6 karakter olmalı.';

  @override
  String get authEmailTaken => 'Bu e-postayla zaten bir hesap var.';

  @override
  String get authNoAccount => 'Bu e-posta için hesap bulunamadı, önce kaydol.';

  @override
  String get authWrongPassword => 'Şifre yanlış.';

  @override
  String get authNotSignedIn => 'Giriş yapılmadı.';

  @override
  String get authGoogleFailed =>
      'Google ile giriş başarısız oldu. Tekrar dene.';

  @override
  String get authNotAllowedHere => 'Bu adresten giriş yapılamıyor.';

  @override
  String get authWeakPassword => 'Bu şifre çok zayıf.';

  @override
  String get authLinkUsed =>
      'Bu bağlantının süresi dolmuş ya da zaten kullanılmış. Yeni bir e-posta iste.';

  @override
  String get authLoginAgain =>
      'Güvenlik için çıkış yap, yeniden giriş yap ve tekrar dene.';

  @override
  String get authEmailSentRecently =>
      'Az önce bir e-posta gönderildi. Gelen kutuna bak ya da bir dakika bekle.';

  @override
  String get authWrongLogin => 'E-posta veya şifre yanlış.';

  @override
  String get authDisabled => 'Bu hesap devre dışı bırakıldı.';

  @override
  String get authTooManyTries =>
      'Çok fazla deneme. Biraz bekle ve tekrar dene.';

  @override
  String get authNoConnection =>
      'Bağlantı yok. Ağını kontrol et ve tekrar dene.';

  @override
  String get authMethodOff => 'Bu giriş yöntemi uygulamada henüz açık değil.';

  @override
  String get authUsePassword =>
      'Bu e-postanın zaten bir hesabı var. Şifrenle giriş yap.';

  @override
  String get authAllowPopups =>
      'Bu site için açılır pencerelere izin ver, sonra tekrar dene.';

  @override
  String get authEmailConfirmed =>
      'E-posta doğrulandı. Devam etmek için giriş yap.';

  @override
  String get authNameLength => 'Ad 1 ile 40 karakter arasında olmalı.';

  @override
  String get authSessionExpired =>
      'Oturumunun süresi doldu. Yeniden giriş yap.';

  @override
  String get emailNotSent => 'E-posta gönderilemedi. Tekrar dene.';

  @override
  String get codeNotSent => 'Kod gönderilemedi.';

  @override
  String get codeNotChecked => 'Kod kontrol edilemedi. Tekrar dene.';

  @override
  String codeWait(Object seconds) {
    return 'Yeni kod istemeden önce $seconds saniye bekle.';
  }

  @override
  String get codeTooManyToday =>
      'Bugün çok fazla kod istendi. Yarın tekrar dene.';

  @override
  String get codeAskFirst => 'Önce yeni bir kod iste.';

  @override
  String get codeExpiredAsk => 'Bu kodun süresi doldu. Yenisini iste.';

  @override
  String get codeTooManyTries => 'Çok fazla yanlış deneme. Yeni bir kod iste.';

  @override
  String codeWrong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Bu kod doğru değil. $n hakkın kaldı.',
    );
    return '$_temp0';
  }

  @override
  String get verifyTitle => 'E-postanı doğrula';

  @override
  String get verifySixDigits => 'Kodun 6 rakamını da yaz.';

  @override
  String get verifyYourAddress => 'adresin';

  @override
  String verifyCodeResent(Object email) {
    return 'Yeni kod şu adrese gönderildi: $email.';
  }

  @override
  String verifyLinkResent(Object email, Object button) {
    return 'Doğrulama bağlantısı şu adrese gönderildi: $email. Aç, sonra “$button” düğmesine dokun.';
  }

  @override
  String verifyLinkIntro(Object email) {
    return 'Şu adrese bir doğrulama bağlantısı gönderdik: $email. Bu cihazda aç, sonra geri dön. Göremiyorsan spam klasörüne bak.';
  }

  @override
  String verifyCodeIntro(Object email) {
    return 'Şu adrese 6 haneli bir kod gönderdik: $email. Aşağıya yaz. Göremiyorsan spam klasörüne bak.';
  }

  @override
  String get verifyOpenedLink => 'Bağlantıyı açtım';

  @override
  String get verifyNotYet =>
      'Henüz doğrulanmadı. Önce e-postadaki bağlantıyı aç.';

  @override
  String get confirm => 'Onayla';

  @override
  String verifySendAgainIn(Object seconds) {
    return '$seconds sn sonra yeniden gönder';
  }

  @override
  String get verifySendAgain => 'E-postayı yeniden gönder';

  @override
  String get verifyOtherAccount => 'Başka hesap kullan';

  @override
  String get watchList => 'Listem';

  @override
  String get upcoming => 'Yakında';

  @override
  String get watchlistEmpty => 'Listen boş!';

  @override
  String get watchlistEmptyHint => 'İzlemek istediğin dizileri ekle.';

  @override
  String get browseAllShows => 'Tüm dizilere göz at';

  @override
  String get browseAllMovies => 'Tüm filmlere göz at';

  @override
  String get continueWatching => 'İzlemeye devam et';

  @override
  String get staleShows => 'Uzun süredir izlenmeyenler';

  @override
  String get allFiltered => 'Filtre her şeyi gizledi';

  @override
  String get allFilteredHint =>
      'Kanal filtresini Ayarlar > Yakında bölümünden değiştir.';

  @override
  String get filterNetworks => 'Kanalları filtrele';

  @override
  String get nothingUpcoming => 'Henüz yaklaşan bir şey yok!';

  @override
  String get nothingUpcomingHint =>
      'Takip ettiğin dizilerin bölümleri burada görünür.';

  @override
  String get thisWeek => 'Bu hafta';

  @override
  String get later => 'Sonra';

  @override
  String get scrollUpForHistory => 'Son izlenenler için yukarı kaydır';

  @override
  String get nothingAiring => 'Bu gün yayın yok.';

  @override
  String caughtUpCount(Object n) {
    return 'Hepsi izlendi ($n)';
  }

  @override
  String get allCaughtUp => 'Hepsi izlendi';

  @override
  String unwatchedSnack(Object title, Object episode) {
    return '$title $episode izlenmedi yapıldı';
  }

  @override
  String watchedSnack(Object title, Object episode) {
    return '$title $episode izlendi yapıldı';
  }

  @override
  String get latest => 'En yeni';

  @override
  String get days => 'Gün';

  @override
  String get unwatch => 'İzlenmedi yap';

  @override
  String get upcomingMoviesEmpty => 'Yaklaşan film yok!';

  @override
  String get upcomingMoviesHint => 'İzlemek istediğin filmleri ekle.';

  @override
  String get watchNext => 'Sıradaki';

  @override
  String get watchHistory => 'İzleme geçmişi';

  @override
  String get historyEmpty =>
      'Henüz bir şey izlenmedi.\nİşaretlediğin bölümler burada görünür, böylece yanlışları geri alabilirsin.';

  @override
  String historyLast(Object n) {
    return 'Son $n bölümün';
  }

  @override
  String get historyAll => 'İzlediğin her şey bu kadar';

  @override
  String historySeeAll(Object n) {
    return 'Tüm geçmişi gör ($n)';
  }

  @override
  String watchedAgo(Object ago) {
    return '$ago izlendi';
  }

  @override
  String get markNotWatched => 'İzlenmedi yap';

  @override
  String get markedNotWatched => 'İzlenmedi yapıldı';

  @override
  String markEpisodeWatched(Object episode) {
    return '$episode bölümünü izlendi yap';
  }

  @override
  String get unwatchLast => 'Son bölümü geri al';

  @override
  String markAllWatched(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bölümün tümünü izlendi yap',
    );
    return '$_temp0';
  }

  @override
  String get clearHistoryOfTitle => 'Bu yapımın geçmişini temizle';

  @override
  String get addFavourite => 'Favorilere ekle';

  @override
  String get removeFavourite => 'Favorilerden çıkar';

  @override
  String shelfFull(Object n) {
    return 'Favori rafı dolu ($n). Önce birini indir.';
  }

  @override
  String get openDetails => 'Ayrıntıları aç';

  @override
  String get removeFromLists => 'Listelerimden kaldır';

  @override
  String episodesOf(Object watched, Object total) {
    return '$watched/$total bölüm';
  }

  @override
  String episodesWatchedOf(Object watched, Object total) {
    return '$watched/$total bölüm izlendi';
  }

  @override
  String get status => 'Durum';

  @override
  String removedFromLists(Object title) {
    return '$title listelerinden kaldırıldı';
  }

  @override
  String addedToPlan(Object title) {
    return '$title, İzleyeceğim listesine eklendi';
  }

  @override
  String get removeShowQ => 'Bu dizi kaldırılsın mı?';

  @override
  String get removeMovieQ => 'Bu film kaldırılsın mı?';

  @override
  String removeManyQ(Object titles) {
    return '$titles kaldırılsın mı?';
  }

  @override
  String removeSure(Object titles) {
    return '$titles kitaplığından kaldırılsın mı, emin misin?';
  }

  @override
  String removeKeepQ(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bölüm izledin.',
    );
    return '$_temp0 Geçmişinde ve istatistiklerinde kalsın mı, yoksa onlar da silinsin mi?';
  }

  @override
  String get keepHistory => 'Geçmişi tut';

  @override
  String get deleteEpisodes => 'Bölümleri sil';

  @override
  String removedTitles(Object titles) {
    return '$titles kaldırıldı';
  }

  @override
  String removedTitlesHistory(Object titles) {
    return '$titles izlenen bölümleriyle birlikte kaldırıldı';
  }

  @override
  String get upNext => 'Sıradaki';

  @override
  String episodeMarkedWatched(Object episode) {
    return '$episode izlendi yapıldı';
  }

  @override
  String get markWatched => 'İzlendi yap';

  @override
  String get markedWatched => 'İzlendi yapıldı';

  @override
  String get watchedRewind => 'İzlendi. Başa sarmayı unutma.';

  @override
  String get tape => 'Kaset';

  @override
  String get tapeHint => 'İncelemek için iki kez dokun';

  @override
  String get tapeTurnHint => 'Kaset. Çevirmek için yana sürükle.';

  @override
  String get tapeTurned => 'Çevrildi';

  @override
  String get tapeFront => 'Ön kapak';

  @override
  String get tapeSpine => 'Sırt';

  @override
  String get tapeOpenSide => 'Açık taraf, kaset etiketi';

  @override
  String get tapeBack => 'Arka kapak';

  @override
  String tapeDegrees(Object n) {
    return '$n derece';
  }

  @override
  String tapeNext(Object episode) {
    return 'sırada $episode';
  }

  @override
  String get favourites => 'Favoriler';

  @override
  String get favouritesEmpty =>
      'Kasetini rafa koymak için bir dizi ya da filmin kalbine dokun.';

  @override
  String get about => 'Hakkında';

  @override
  String get episodes => 'Bölümler';

  @override
  String get more => 'Diğer';

  @override
  String get startWatching => 'İzlemeye başla';

  @override
  String get customize => 'Özelleştir';

  @override
  String get takeOffShelf => 'Raftan indir';

  @override
  String get addToShelf => 'Favori rafına koy';

  @override
  String get stopWatching => 'İzlemeyi bırak';

  @override
  String get removeShow => 'Diziyi kaldır';

  @override
  String get removeMovie => 'Filmi kaldır';

  @override
  String shareTitle(Object title) {
    return '$title: NextCue’da takip ediyorum';
  }

  @override
  String get copied => 'Panoya kopyalandı';

  @override
  String get changePoster => 'Afişi değiştir';

  @override
  String get changeBanner => 'Kapağı değiştir';

  @override
  String get cast => 'Oyuncular';

  @override
  String get peopleAlsoWatched => 'Bunları da izlediler';

  @override
  String get whereToWatch => 'Nerede izlenir';

  @override
  String get lookingUp => 'Aranıyor…';

  @override
  String get offersFailed => 'Şu an kontrol edilemiyor. Sonra tekrar dene.';

  @override
  String notOnJustWatch(Object country) {
    return 'JustWatch’ta $country için yok';
  }

  @override
  String get dataFromJustWatch => 'Veriler: JustWatch';

  @override
  String get offerStream => 'Yayın';

  @override
  String get offerFree => 'Ücretsiz';

  @override
  String get offerRent => 'Kirala';

  @override
  String get offerBuy => 'Satın al';

  @override
  String get offerYours => 'Senin';

  @override
  String get offerYourService => 'senin servisin';

  @override
  String get askInterestShow => 'Bu dizide en çok ne ilgini çekiyor?';

  @override
  String get askInterestMovie => 'Bu filmde en çok ne ilgini çekiyor?';

  @override
  String get pickAny => 'İstediğin kadar seç';

  @override
  String get interestCast => 'Oyuncular';

  @override
  String get interestPremise => 'Konusu';

  @override
  String get interestCreators => 'Yaratıcıları';

  @override
  String get interestNetwork => 'Kanal/platform';

  @override
  String get interestStudio => 'Stüdyo';

  @override
  String get interestFranchise => 'Serisi veya evreni';

  @override
  String get interestReviews => 'Eleştiriler';

  @override
  String get interestFriend => 'Bir arkadaşım önerdi';

  @override
  String get askRecommend => 'Önerir misin?';

  @override
  String get yes => 'Evet';

  @override
  String get maybe => 'Belki';

  @override
  String get no => 'Hayır';

  @override
  String get showInfo => 'Dizi bilgisi';

  @override
  String get movieInfo => 'Film bilgisi';

  @override
  String addedByShow(Object n) {
    return 'Bu diziyi $n kişi ekledi';
  }

  @override
  String addedByMovie(Object n) {
    return 'Bu filmi $n kişi ekledi';
  }

  @override
  String traktRating(Object rating, Object votes) {
    return 'Trakt puanı 10 üzerinden $rating, $votes oy';
  }

  @override
  String get continueTracking => 'Takibe devam et';

  @override
  String get allEpisodes => 'Tüm bölümler';

  @override
  String markedUnwatchedX(Object what) {
    return '$what izlenmedi yapıldı';
  }

  @override
  String markedWatchedX(Object what) {
    return '$what izlendi yapıldı';
  }

  @override
  String get whereWatched => 'Nerede izledin?';

  @override
  String get whereTheater => 'Sinema';

  @override
  String get whereOther => 'Diğer';

  @override
  String get whereUnofficial => 'Resmî olmayan';

  @override
  String get rateShow => 'Bu diziyi puanla';

  @override
  String get rateMovie => 'Bu filmi puanla';

  @override
  String get showRating => 'Dizi puanı';

  @override
  String get movieRating => 'Film puanı';

  @override
  String get noArtwork => 'Başka görsel yok.';

  @override
  String get posterUpdated => 'Afiş değiştirildi';

  @override
  String get bannerUpdated => 'Kapak değiştirildi';

  @override
  String get selected => 'Seçildi';

  @override
  String get spoilersAhead => 'Dikkat, spoiler';

  @override
  String get spoilersBody =>
      'Bu bölümü henüz izlendi yapmadın ve tartışmada bölümde olan her şey konuşuluyor.\n\nÖnce izlendi yap ya da riski göze alıp bak.';

  @override
  String get notYet => 'Henüz değil';

  @override
  String get peekAnyway => 'Yine de bak';

  @override
  String get markAsWatched => 'İzlendi yap';

  @override
  String get watched => 'İzlendi';

  @override
  String get notWatched => 'İzlenmedi';

  @override
  String get markToRate =>
      'Puanlamak, tepki vermek ve favorini seçmek için bölümü izlendi yap.';

  @override
  String get watchedOn => 'İzlediğin cihaz';

  @override
  String get devicePhone => 'Telefon';

  @override
  String get deviceTablet => 'Tablet';

  @override
  String get deviceLaptop => 'Dizüstü';

  @override
  String get rateBad => 'Kötü';

  @override
  String get rateOk => 'İdare eder';

  @override
  String get rateGood => 'İyi';

  @override
  String get rateGreat => 'Harika';

  @override
  String get rateWow => 'Vay';

  @override
  String get rateEpisode => 'Bu bölümü puanla';

  @override
  String get episodeRating => 'Bölüm puanı';

  @override
  String get rating => 'Puan';

  @override
  String get notRated => 'puanlanmadı';

  @override
  String starsOf(Object n) {
    return '5 üzerinden $n yıldız';
  }

  @override
  String get howFeel => 'Nasıl hissettin?';

  @override
  String get feelShocked => 'Şok';

  @override
  String get feelFrustrated => 'Sinir';

  @override
  String get feelSad => 'Üzüntü';

  @override
  String get feelReflective => 'Düşünceli';

  @override
  String get feelTouched => 'Duygusal';

  @override
  String get feelAmused => 'Neşe';

  @override
  String get feelScared => 'Korku';

  @override
  String get feelBored => 'Sıkıntı';

  @override
  String get feelUnderstood => 'Empati';

  @override
  String get feelThrilled => 'Coşku';

  @override
  String get feelConfused => 'Şaşkın';

  @override
  String get feelTense => 'Gergin';

  @override
  String get favoriteQ => 'Favorin kimdi?';

  @override
  String get episodeInfo => 'Bölüm bilgisi';

  @override
  String get noSynopsis => 'Henüz açıklama yok.';

  @override
  String get pullForDiscussion => 'Tartışma için yukarı çek';

  @override
  String get discussionLocked => 'Tartışma kilitli';

  @override
  String get discussionLockedHint => 'Önce bölümü bitir, burada spoiler var.';

  @override
  String get unlockDiscussion => 'Tartışmayı aç';

  @override
  String get discussion => 'Tartışma';

  @override
  String get write => 'Yaz';

  @override
  String get commentsFailed => 'Yorumlar yüklenemedi. Sonra tekrar dene.';

  @override
  String get noEpisodeComments => 'Bu bölüme henüz yorum yok.';

  @override
  String get commentMinWords => 'En az 5 kelime yaz.';

  @override
  String get commentDemo =>
      'Yorum yapmak için kendi hesabın gerekir. Demo hesabı yalnızca göz atmak içindir.';

  @override
  String get commentConnectTitle => 'Katılmak için Trakt’ı bağla';

  @override
  String get commentConnectBody =>
      'Yorumlar, yanıtlar ve beğeniler Trakt hesabınla paylaşılır. Ayarlar’dan bir kez bağla.';

  @override
  String get notNow => 'Şimdi değil';

  @override
  String get openSettings => 'Ayarları aç';

  @override
  String get postFailed => 'Paylaşılamadı. Tekrar dene.';

  @override
  String get addComment => 'Yorum ekle';

  @override
  String replyTo(Object user) {
    return 'Yanıtla: $user';
  }

  @override
  String get commentRules =>
      'Trakt’ta İngilizce olarak paylaşılır. En az 5 kelime.';

  @override
  String get commentHint => 'Ne düşündün?';

  @override
  String commentReview(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kelime',
    );
    return '$_temp0: Trakt bunu inceleme olarak paylaşacak.';
  }

  @override
  String get containsSpoilers => 'Spoiler içeriyor';

  @override
  String get containsSpoilersHint => 'Başkaları dokunana kadar gizli görür.';

  @override
  String get posting => 'Paylaşılıyor…';

  @override
  String get post => 'Paylaş';

  @override
  String get fromTrakt => 'Trakt’tan';

  @override
  String get writeComment => 'Yorum yaz';

  @override
  String get sortBy => 'Sırala';

  @override
  String get popular => 'Popüler';

  @override
  String get newest => 'En yeni';

  @override
  String get noComments => 'Henüz yorum yok.';

  @override
  String get spoilerTap => 'Spoiler · görmek için dokun';

  @override
  String get review => 'İnceleme';

  @override
  String ratedOf(Object n) {
    return 'puanı $n/10';
  }

  @override
  String get like => 'Beğen';

  @override
  String get unlike => 'Beğenmekten vazgeç';

  @override
  String get reply => 'Yanıtla';

  @override
  String get repliesFailed => 'Yanıtlar yüklenemedi.';

  @override
  String repliesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n yanıt',
    );
    return '$_temp0';
  }

  @override
  String get traktUser => 'Trakt kullanıcısı';

  @override
  String get feed => 'Akış';

  @override
  String get discover => 'Bul';

  @override
  String get activity => 'Etkinlik';

  @override
  String get search => 'Ara';

  @override
  String get searchShowsMovies => 'Dizi ve film ara';

  @override
  String get showsAndMovies => 'Diziler ve filmler';

  @override
  String get users => 'Kullanıcılar';

  @override
  String get groups => 'Gruplar';

  @override
  String get keepTyping => 'Yazmaya devam et…';

  @override
  String get sorry => 'Üzgünüz!';

  @override
  String noMatchesFor(Object query) {
    return '“$query” için sonuç bulamadık';
  }

  @override
  String get noMatches => 'Sonuç yok';

  @override
  String get trendingFallback => 'Bu hafta NextCue’da öne çıkan bir yapım.';

  @override
  String get tasteProfile => 'Zevkin';

  @override
  String get tastePersonalise => 'Önerilerini kişiselleştir';

  @override
  String get tasteIn30s => '30 saniyede neleri sevdiğini söyle';

  @override
  String favouritesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n favori',
    );
    return '$_temp0';
  }

  @override
  String get topShowsForYou => 'Senin için en iyi diziler';

  @override
  String get moviesForYou => 'Senin için filmler';

  @override
  String get mostAnticipated => 'En çok beklenen diziler';

  @override
  String get trendingMovies => 'Öne çıkan filmler';

  @override
  String get decideForMe => 'Karar veremiyor musun? Biz seçelim';

  @override
  String decideCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dizinden birini çek',
    );
    return '$_temp0';
  }

  @override
  String get decideNeedsTwo => 'Listene en az 2 dizi ekle';

  @override
  String watchedByCount(Object n) {
    return '$n kişi izledi';
  }

  @override
  String get browse => 'Göz at';

  @override
  String get tvShows => 'Diziler';

  @override
  String get browseFailed => 'Yapımlar yüklenemedi.';

  @override
  String get browseEmpty => 'Şu an burada bir şey yok.';

  @override
  String get decide => 'Seç';

  @override
  String get decideEmpty => 'Karar için listene\nen az 2 dizi ekle.';

  @override
  String get flipAgain => 'Yeniden at';

  @override
  String get spinAgain => 'Yeniden çevir';

  @override
  String get rollAgain => 'Yeniden çek';

  @override
  String get pickIs => 'Ve seçilen…';

  @override
  String get spinning => 'Dönüyor…';

  @override
  String get flickWheel => 'Çarkı it ya da Çevir’e dokun';

  @override
  String get spin => 'Çevir';

  @override
  String showsInDrum(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Tamburda $n dizi',
    );
    return '$_temp0';
  }

  @override
  String get rolling => 'Çekiliyor…';

  @override
  String get roll => 'Çek';

  @override
  String get flipping => 'Atılıyor…';

  @override
  String get flip => 'Yazı tura at';

  @override
  String get tonightWatching => 'Bu akşam izlediğin';

  @override
  String get collection => 'Koleksiyon';

  @override
  String get noTapes => 'Henüz kaset yok';

  @override
  String get noTapesHint => 'Raflarını doldurmak için dizi ve film takip et.';

  @override
  String tapesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kaset',
    );
    return '$_temp0';
  }

  @override
  String shelfRange(Object from, Object to, Object total) {
    return '$from–$to / $total';
  }

  @override
  String selectedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n seçildi',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Seçimi temizle';

  @override
  String get listView => 'Liste görünümü';

  @override
  String get tileView => 'Döşeme görünümü';

  @override
  String get noShowsYet => 'Henüz dizi yok';

  @override
  String get noMoviesYet => 'Henüz film yok';

  @override
  String get addShowsHint => 'Keşfet’ten dizi ekle, burada görünsün.';

  @override
  String get addMoviesHint => 'Keşfet’ten film ekle, burada görünsün.';

  @override
  String removeTitles(Object titles) {
    return '$titles kaldır';
  }

  @override
  String get selectForRemoval => 'Kaldırmak için seç';

  @override
  String watchedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n izlendi',
    );
    return '$_temp0';
  }

  @override
  String get next => 'İleri';

  @override
  String get showMyPicks => 'Önerilerimi göster';

  @override
  String get quizGenresTitle => 'Neler izlemeyi seversin?';

  @override
  String get quizGenresHint =>
      'İstediğin kadar seç. NextCue önerilerini buna göre yapar.';

  @override
  String get quizPlenty => 'Bu yeterli. Zevkini anladık.';

  @override
  String get quizTap => 'Bir yapıma dokun, benzerlerini önerelim.';

  @override
  String quizProgress(Object percent) {
    return 'Zevk profili: %$percent. Devam et ya da istediğin an bitir.';
  }

  @override
  String get quizTitlesTitle => 'Sevdiklerinden birkaçını seç';

  @override
  String get quizTitlesHint => 'Hoşuna giden dizi ve filmlere dokun.';

  @override
  String get quizThreeBest => 'En iyisi üç veya daha fazla.';

  @override
  String quizPicked(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n seçildi.',
    );
    return '$_temp0';
  }

  @override
  String likeTitle(Object title) {
    return '$title gibi';
  }

  @override
  String get tasteIntro =>
      'NextCue sevdiklerinden, puanladıklarından ve izlediklerinden öğrenir. Buradan ince ayar yap; Keşfet’teki öneriler hemen değişir.';

  @override
  String get tasteWeThink => 'Bizce bunları seviyorsun';

  @override
  String get tasteGenres => 'Türlerin';

  @override
  String get tasteLoved => 'Sevdiğin yapımlar';

  @override
  String get tasteLovedEmpty =>
      'Sevdiğin yapımları ekle, benzerlerini bulalım.';

  @override
  String get tasteNotForYou => 'Sana göre değil';

  @override
  String get tasteNotForYouEmpty =>
      'Buradaki yapımlar ve benzerleri daha az gösterilir.';

  @override
  String get tasteAlso => 'Şunlardan da öğreniyoruz';

  @override
  String tasteSourceRated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '8 veya üstü puan verdiğin $n yapım',
    );
    return '$_temp0';
  }

  @override
  String get tasteSourceWatched => 'En çok izlediğin diziler';

  @override
  String get tasteSourceTrakt => 'Bağlıysa Trakt’ın kişisel önerileri';

  @override
  String get tasteStart => 'Başlamak için aşağıdan birkaç tür ya da yapım seç.';

  @override
  String tasteLess(Object genres) {
    return 'Daha az sevdiğin: $genres';
  }

  @override
  String removeTitle(Object title) {
    return '$title kaldır';
  }

  @override
  String get tasteAddLoved => 'Sevdiğin bir dizi ya da film';

  @override
  String get tasteAddNot => 'Sana göre olmayan bir dizi ya da film';

  @override
  String get guest => 'Misafir';

  @override
  String get tvTime => 'Dizi süresi';

  @override
  String get episodesWatched => 'İzlenen bölümler';

  @override
  String get movieTime => 'Film süresi';

  @override
  String get moviesWatched => 'İzlenen filmler';

  @override
  String get favouritesShelf => 'Favori rafı';

  @override
  String get stats => 'İstatistikler';

  @override
  String get trackShowsHint => 'Burada görmek için dizi takip et';

  @override
  String get trackMoviesHint => 'Burada görmek için film takip et';

  @override
  String get edit => 'Düzenle';

  @override
  String get inviteText => 'NextCue’da benimle dizi takip et!';

  @override
  String get inviteCopied => 'Davet kopyalandı';

  @override
  String get helpCenter => 'Yardım';

  @override
  String get helpText =>
      '• Bir bölümü izlendi yapmak için yanındaki işarete dokun.\n• Hızlı işlemler için bir dizi ya da filme basılı tut.\n• Geçmişini görmek ve yanlışları geri almak için listeni aşağı çek.\n• Keşfet’teki + düğmesi bir yapımı İzleyeceğim listesine ekler.';

  @override
  String get helpCredit => 'Veriler TheTVDB tarafından sağlanır.';

  @override
  String get gotIt => 'Anladım';

  @override
  String get following => 'Takip';

  @override
  String get followers => 'Takipçi';

  @override
  String get months => 'Ay';

  @override
  String get daysAmount => 'Gün';

  @override
  String get hours => 'Saat';

  @override
  String get searchFollowing => 'Takip ettiklerinde ara';

  @override
  String get peopleYouFollow => 'Takip ettiğin kişiler';

  @override
  String get followsYou => 'Seni takip ediyor';

  @override
  String get follow => 'Takip et';

  @override
  String get notifications => 'Bildirimler';

  @override
  String get editProfile => 'Profili düzenle';

  @override
  String get female => 'Kadın';

  @override
  String get male => 'Erkek';

  @override
  String get nonBinary => 'İkili olmayan';

  @override
  String get otherGender => 'Diğer';

  @override
  String get preferNotToSay => 'Belirtmek istemiyorum';

  @override
  String get birthYear => 'Doğum yılı';

  @override
  String get gender => 'Cinsiyet';

  @override
  String get personalInfo => 'Kişisel bilgiler';

  @override
  String get onlyYouSee => 'Bunları yalnızca sen görürsün.';

  @override
  String get saving => 'Kaydediliyor…';

  @override
  String get removing => 'Kaldırılıyor…';

  @override
  String get coverUpdated => 'Kapak değiştirildi';

  @override
  String get demoReadOnly => 'Demo profili düzenlenemez.';

  @override
  String get demoReadOnlyHint =>
      'Kendi fotoğrafın ve kapağın için ücretsiz hesap oluştur.';

  @override
  String get coverPhoto => 'Kapak fotoğrafı';

  @override
  String get coverSet => 'Yapımlarından birinin görseli';

  @override
  String get coverHint => 'Dizi ve filmlerinden görsel seç';

  @override
  String get searchCountries => 'Ülke ara';

  @override
  String get chooseTitle => 'Yapım seç';

  @override
  String get coverNeedsTitles =>
      'Önce dizi ya da film ekle: kapaklar onların görsellerinden gelir.';

  @override
  String get noTvdbArtwork => 'TVDB’de bu yapım için henüz görsel yok.';

  @override
  String artworkN(Object n) {
    return 'Görsel $n';
  }

  @override
  String get profilePhoto => 'Profil fotoğrafı';

  @override
  String get yourPhoto => 'Fotoğrafın';

  @override
  String get changePicture => 'Profil fotoğrafını değiştir';

  @override
  String get photoHintWeb => 'Dosya seç, sürükle ya da yapıştır (Ctrl+V)';

  @override
  String get photoHintPhone => 'Fotoğraflarından seç';

  @override
  String get pictureUpdated => 'Profil fotoğrafı değiştirildi';

  @override
  String get photosFailed => 'Fotoğrafların açılamadı.';

  @override
  String get checkingPicture => 'Fotoğrafın kontrol ediliyor…';

  @override
  String get pictureRules =>
      'İstediğin her fotoğraf olur: sen, evcil hayvanın, bir karakter, bir afiş. Yasak olanlar: çıplaklık, cinsel veya sarsıcı içerik, kendine zarar verme, nefret ve aşırılıkçı semboller.';

  @override
  String get pictureChecked =>
      'Her fotoğraf, görünmeden önce Cloudflare tarafından otomatik olarak kontrol edilir. Cloudflare onu saklamaz.';

  @override
  String get pictureRefused => 'Fotoğraf kabul edilmedi';

  @override
  String get pictureRefusedNotice =>
      'Otomatik kontrol kusursuz değil. Yanıldığını düşünüyorsan bir insan bakabilir.';

  @override
  String get askForReview => 'Elle kontrol iste';

  @override
  String get sendingForReview => 'Kontrole gönderiliyor…';

  @override
  String get sentForReview => 'Kontrole gönderildi';

  @override
  String get sentForReviewBody =>
      'Kontrole gönderildi. Onaylanırsa profil fotoğrafın olur; sonucu Profil fotoğrafı bölümünde görürsün.';

  @override
  String get reviewPending => 'Son fotoğrafın elle kontrol bekliyor.';

  @override
  String get reviewRejected => 'Fotoğrafına bir insan baktı ve onaylamadı.';

  @override
  String get dropPicture =>
      'Buraya bir fotoğraf bırak\nya da Ctrl+V ile yapıştır';

  @override
  String get noFilePicker =>
      'Bu tarayıcı dosya seçiciyi açamıyor. Buraya bir fotoğraf sürükle ya da Ctrl+V ile yapıştır.';

  @override
  String get chooseAnother => 'Başkasını seç';

  @override
  String get chooseFile => 'Dosya seç';

  @override
  String get refusedSexual => 'Bu fotoğraf fazla açık veya cinsel görünüyor.';

  @override
  String get refusedGore => 'Bu fotoğraf sarsıcı veya kanlı görünüyor.';

  @override
  String get refusedHate =>
      'Bu fotoğrafta aşırılıkçı bir sembol var gibi görünüyor.';

  @override
  String get refusedOther =>
      'Bu fotoğraf profil fotoğrafı olarak kullanılamaz.';

  @override
  String get pictureUnreadable =>
      'Bu dosya okuyabildiğimiz bir fotoğraf değil.';

  @override
  String get pictureTooLarge => 'Bu fotoğraf çok büyük.';

  @override
  String get pictureTooMany => 'Çok fazla yeni fotoğraf. Yarın tekrar dene.';

  @override
  String get pictureCheckDown =>
      'Fotoğraflar şu an kontrol edilemiyor. Sonra tekrar dene.';

  @override
  String get pictureGone => 'Bu fotoğraf artık yok. Yeniden yükle.';

  @override
  String get profileNeedsOnline =>
      'Profili düzenlemek için çevrimiçi hesap gerekir.';

  @override
  String get nextCueUnreachable =>
      'NextCue’ya ulaşılamadı. Bağlantını kontrol et.';

  @override
  String get account => 'Hesap';

  @override
  String get app => 'Uygulama';

  @override
  String get identification => 'Kimlik';

  @override
  String get userId => 'Kullanıcı kimliği';

  @override
  String get changePassword => 'Şifreyi değiştir';

  @override
  String get currentPassword => 'Mevcut şifre';

  @override
  String get newPassword => 'Yeni şifre';

  @override
  String get passwordChanged => 'Şifre değiştirildi';

  @override
  String get connectedApps => 'Bağlı uygulamalar';

  @override
  String get traktDemo =>
      'Trakt demo hesabında kullanılamaz. Bağlamak için kendi hesabını oluştur.';

  @override
  String get importFromApps => 'Başka uygulamalardan aktar';

  @override
  String get importFromAppsHint =>
      'Geçmişini TV Time, Letterboxd, IMDb ve diğerlerinden Trakt üzerinden getir';

  @override
  String get traktOff => 'Trakt bu sürümde ayarlı değil.';

  @override
  String get streamingServices => 'Yayın servisleri';

  @override
  String get myServices => 'Servislerim';

  @override
  String get pickServices => 'Sahip olduğun servisleri seç';

  @override
  String get readPrivacy => 'Gizlilik ve yasal metinleri oku';

  @override
  String get privateProfile => 'Gizli profil';

  @override
  String get privateProfileHint =>
      'Profilin gizliyse takip isteklerini onaylaman gerekir. Etkinliğini yalnızca takipçilerin görür.';

  @override
  String get logOut => 'Çıkış yap';

  @override
  String get deleteAccount => 'Hesabı sil';

  @override
  String get deleteAccountQ => 'Hesap silinsin mi?';

  @override
  String get deleteAccountBody =>
      'Hesabın, geçmişin, listelerin ve puanların tüm cihazlarda kalıcı olarak silinir. Bu geri alınamaz.';

  @override
  String get passwordToConfirm => 'Onay için şifre';

  @override
  String get deleteFailed => 'Hesap silinemedi. Tekrar dene.';

  @override
  String get deleteForever => 'Kalıcı olarak sil';

  @override
  String get language => 'Dil';

  @override
  String get languageDevice => 'Bu cihazla aynı';

  @override
  String get languageHint =>
      'Adlar İngilizce kalır. TheTVDB’de varsa açıklamalar senin dilinde olur.';

  @override
  String get commentLanguages => 'Yorum dillerini seç';

  @override
  String get commentLanguagesHint =>
      'Varsayılan olarak yorumlar İngilizce ve cihazının dilinde gösterilir';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystem => 'Cihaz ayarıyla aynı';

  @override
  String get themeLight => 'Açık mod';

  @override
  String get themeDark => 'Koyu mod';

  @override
  String get accentColour => 'Vurgu rengi';

  @override
  String get purple => 'Mor';

  @override
  String get red => 'Kırmızı';

  @override
  String get blue => 'Mavi';

  @override
  String get green => 'Yeşil';

  @override
  String get yellow => 'Sarı';

  @override
  String get orange => 'Turuncu';

  @override
  String get pink => 'Pembe';

  @override
  String get teal => 'Turkuaz';

  @override
  String get recommendations => 'Öneriler';

  @override
  String get manageDisliked => 'Sevmediğin dizi ve filmleri yönet';

  @override
  String get clearCache => 'Önbelleği temizle';

  @override
  String get cacheCleared => 'Önbellek temizlendi';

  @override
  String get tvDataCredit => 'Dizi verileri: TheTVDB';

  @override
  String get episodesToDisplay => 'Gösterilen bölümler';

  @override
  String get showingAllNetworks => 'Tüm kanallar gösteriliyor';

  @override
  String hidingNetworks(Object networks) {
    return 'Gizlenen: $networks';
  }

  @override
  String get hideWatched => 'İzlenen bölümleri gizle';

  @override
  String get hideWatchedHint =>
      'İzlendi yaptığın bölümler Yakında sekmesinden kalkar';

  @override
  String get notAvailableYet => 'Henüz yok, bir güncellemeyle gelecek';

  @override
  String get showAll => 'Tümünü göster';

  @override
  String get noNetworks =>
      'Henüz kanal yok. Birkaç dizi takip et, kanalları burada görünsün.';

  @override
  String get networksHint =>
      'Bölümlerini Yakında sekmesinden gizlemek için kanalı kapat.';

  @override
  String get networkNothing => 'Yaklaşan bir şey yok';

  @override
  String upcomingEpisodes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n yaklaşan bölüm',
    );
    return '$_temp0';
  }

  @override
  String get servicesFailed =>
      'Servisler yüklenemedi. Tekrar denemek için dokun.';

  @override
  String servicesIntro(Object country) {
    return 'Ödeme yaptığın ya da kullandığın servisleri seç. Nerede izlenir bölümünde önce onlar görünür. Ülke: $country.';
  }

  @override
  String get notConnected => 'Bağlı değil';

  @override
  String get traktPerkSync =>
      'Geçmiş, puanlar ve liste için iki yönlü eşitleme';

  @override
  String get traktPerkDevices => 'Bir kez bağla, tüm cihazlarında çalışsın';

  @override
  String get traktPerkComments => 'Her yapımda yorum oku ve yaz';

  @override
  String get traktPerkTaste => 'Zevkine göre daha iyi öneriler';

  @override
  String get connectTrakt => 'Trakt ile bağlan';

  @override
  String get traktConnected => 'Trakt bağlandı.';

  @override
  String traktConnectedAs(Object name) {
    return 'Bağlı hesap: $name';
  }

  @override
  String get traktYourAccount => 'Trakt hesabın';

  @override
  String get syncingNow => 'Eşitleniyor…';

  @override
  String get notSyncedYet => 'Henüz eşitlenmedi';

  @override
  String syncedAgo(Object ago) {
    return '$ago eşitlendi';
  }

  @override
  String get syncNow => 'Şimdi eşitle';

  @override
  String changesWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n değişiklik gönderilmeyi bekliyor',
    );
    return '$_temp0';
  }

  @override
  String get autoSync => 'Otomatik eşitleme';

  @override
  String get autoSyncOn =>
      'Değişiklikler saniyeler içinde eşitlenir; Trakt uygulama açılınca ve her 15 dakikada bir kontrol edilir';

  @override
  String get autoSyncOff =>
      'Şimdi eşitle’ye dokunana kadar hiçbir şey eşitlenmez';

  @override
  String get whatToSync => 'Neler eşitlensin';

  @override
  String get syncHistory => 'İzlediğin bölümler ve filmler';

  @override
  String get ratings => 'Puanlar';

  @override
  String get syncRatings => 'Yıldızların (Trakt’ta 1-10)';

  @override
  String get watchlist => 'İzleme listesi';

  @override
  String get syncWatchlist => 'Sonra izlenecek dizi ve filmler';

  @override
  String get stoppedShows => 'Bırakılan diziler';

  @override
  String get syncStopped => 'Trakt’ta “dropped” olarak görünür';

  @override
  String get syncFavourites => 'Trakt’taki favorilerin';

  @override
  String get disconnectTrakt => 'Trakt bağlantısını kes';

  @override
  String get disconnectTraktQ => 'Trakt bağlantısı kesilsin mi?';

  @override
  String get disconnectTraktBody =>
      'NextCue, Trakt hesabını hiçbir cihazında kullanmaz. Trakt’taki geçmişin orada kalır.';

  @override
  String get disconnect => 'Bağlantıyı kes';

  @override
  String get traktDisconnected => 'Trakt bağlantısı kesildi.';

  @override
  String get traktLimitTitle => 'Trakt uygulama sınırına ulaşıldı';

  @override
  String get traktLimitBody =>
      'Trakt hesabında ücretsiz hesabın izin verdiği kadar bağlı uygulama var, bu yüzden Trakt NextCue’nun bağlanmasına izin vermedi.';

  @override
  String get traktLimitYouCan =>
      'NextCue’yu bağlamak için şunları yapabilirsin:';

  @override
  String get traktLimitDisconnect =>
      'trakt.tv’de artık kullanmadığın bir uygulamanın bağlantısını kes, sonra yeniden Trakt ile bağlan’a dokun.';

  @override
  String get traktLimitVip =>
      'Ya da daha çok uygulama bağlamana izin veren Trakt VIP’yi al.';

  @override
  String get manageApps => 'Bağlı uygulamaları yönet';

  @override
  String get learnVip => 'Trakt VIP hakkında bilgi al';

  @override
  String get traktSupport =>
      'NextCue bu sınır olmadan çalışsın ister misin? Desteğin, Trakt’ın ücretli API’sini ödememize yardım eder ve sınır herkes için kalkar. Desteğin ve anlayışın için teşekkürler!';

  @override
  String get traktCodeExpired => 'Kodun süresi doldu. Tekrar dene.';

  @override
  String get traktDenied => 'Trakt’ta erişim reddedildi.';

  @override
  String get traktConnectTitle => 'Trakt’ı bağla';

  @override
  String traktOpenAndEnter(Object url) {
    return '$url adresini aç ve bu kodu gir:';
  }

  @override
  String get traktWindowCloses => 'Onayladığında bu pencere kapanır.';

  @override
  String get traktCopyAndOpen => 'Kodu kopyala ve Trakt’ı aç';

  @override
  String get traktFailed => 'Trakt girişi başarısız oldu.';

  @override
  String get traktCancelled => 'Trakt girişi iptal edildi.';

  @override
  String get traktMismatch => 'Trakt girişi eşleşmedi. Tekrar dene.';

  @override
  String get traktNotSetUp => 'Trakt ayarlı değil.';

  @override
  String get traktConnectFirst => 'Önce Trakt’ı bağla.';

  @override
  String get traktBusy => 'Trakt meşgul. Biraz sonra tekrar dene.';

  @override
  String get traktExpired => 'Trakt girişinin süresi doldu. Yeniden bağla.';

  @override
  String traktHttp(Object code) {
    return 'Trakt hata döndürdü ($code).';
  }

  @override
  String get traktUnreachable =>
      'Trakt’a şu an ulaşılamıyor. Biraz sonra tekrar dene.';

  @override
  String get traktAccountLimit =>
      'Trakt hesabın burada sınırına ulaştı. Trakt VIP bunu artırır.';

  @override
  String get traktAppsLimit => 'Trakt hesabın bağlı uygulama sınırına ulaştı.';

  @override
  String get traktUnknownTitle => 'Trakt bu yapımı henüz tanımıyor.';

  @override
  String get syncTooMany =>
      'Şu an çok fazla istek var. Eşitleme birazdan yeniden denenecek.';

  @override
  String get syncProblem =>
      'Eşitlemede sorun oldu. Kendiliğinden yeniden denenecek.';

  @override
  String get importTitle => 'İzleme geçmişini yanında getir';

  @override
  String get importIntro =>
      'Üç adım, yaklaşık beş dakika. Aktarımı Trakt yapar, NextCue oradan alır.';

  @override
  String get importStep1 => 'Verilerini eski uygulamandan dışa aktar';

  @override
  String get importStep1Body =>
      'Çoğu uygulama geçmişini dosya olarak indirmene izin verir. Nerede olduğunu görmek için aşağıdan seninkini seç.';

  @override
  String get importStep2 => 'Dosyayı Trakt’a aktar';

  @override
  String get importStep2Body =>
      'trakt.tv’de giriş yap, Settings, sonra Data bölümünü aç ve Import altında eski uygulamanı seç. Trakt dizileri ve filmleri senin için eşleştirir.';

  @override
  String get importOpenTrakt => 'Trakt aktarımını aç';

  @override
  String get importStep3Sync => 'NextCue’yu eşitle';

  @override
  String get importStep3Connect => 'NextCue’da Trakt’ı bağla';

  @override
  String get importStep3SyncBody =>
      'Geri dön ve Şimdi eşitle’ye dokun. NextCue, Trakt geçmişini, puanlarını ve listeni burada takip ettiklerinle birleştirir. Hiçbir şey silinmez.';

  @override
  String get importStep3ConnectBody =>
      'Ayarlar’dan Trakt’ı bağla. İlk bağlantıda Trakt geçmişin, puanların ve listen burada takip ettiklerinle birleşir. Hiçbir şey silinmez.';

  @override
  String get importNote =>
      'Büyük aktarımlar Trakt’ta biraz sürebilir. Eksik varsa sonra yeniden eşitle.';

  @override
  String get importSyncing => 'Trakt ile eşitleniyor…';

  @override
  String get importGoConnect => 'Trakt bağlantısına git';

  @override
  String get importExportData => 'Verilerimi dışa aktar';

  @override
  String get importSaved => 'history.csv kaydedildi';

  @override
  String get importApps => 'Uygulamalar';

  @override
  String get importData => 'Veriler';

  @override
  String get importWord => 'İçe aktar';

  @override
  String get connected => 'Bağlı';

  @override
  String get importTvTime =>
      'TV Time’dan verilerinin bir kopyasını iste (ayarlardan ya da destek sayfasından, “download my data”). Sana e-postayla bir dosya gönderirler.';

  @override
  String get importLetterboxd =>
      'Settings, sonra Import & Export, sonra Export your data.';

  @override
  String get importImdb => 'Ratings ya da Watchlist, sonra menü, sonra Export.';

  @override
  String get importNetflix =>
      'Account, Profile, Viewing activity, sonra Download all (sayfanın altında).';

  @override
  String get statEpisodeTime => 'Bölüm izleyerek geçen süre';

  @override
  String get statEpisodes => 'Toplam izlenen bölüm';

  @override
  String statAcross(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dizide',
    );
    return '$_temp0';
  }

  @override
  String get statMostWatched => 'En çok izlenen diziler';

  @override
  String get statShowsByStatus => 'Duruma göre diziler';

  @override
  String get statAddedShows => 'Eklenen diziler';

  @override
  String get statInLibrary => 'Kitaplığında';

  @override
  String get statMovieTime => 'Film izleyerek geçen süre';

  @override
  String statOfLibrary(Object n) {
    return 'Kitaplığındaki $n filmden';
  }

  @override
  String get statMoviesByStatus => 'Duruma göre filmler';

  @override
  String get statNothing => 'Henüz bir şey takip etmiyorsun.';

  @override
  String get advertisement => 'Reklam';

  @override
  String get sponsored => 'Sponsorlu';
}
