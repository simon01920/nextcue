// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get cancel => 'Cancel';

  @override
  String get close => 'Close';

  @override
  String get save => 'Save';

  @override
  String get remove => 'Remove';

  @override
  String get undo => 'Undo';

  @override
  String get skip => 'Skip';

  @override
  String get back => 'Back';

  @override
  String get add => 'Add';

  @override
  String get share => 'Share';

  @override
  String get reload => 'Reload';

  @override
  String get loading => 'Loading…';

  @override
  String get notSet => 'Not set';

  @override
  String get loadingFailed => 'Loading failed.';

  @override
  String get errorTryAgain => 'Something went wrong. Try again.';

  @override
  String errorWithCode(Object code) {
    return 'That didn’t work ($code). Try again.';
  }

  @override
  String get unknown => 'Unknown';

  @override
  String get show => 'Show';

  @override
  String get shows => 'Shows';

  @override
  String get movie => 'Movie';

  @override
  String get movies => 'Movies';

  @override
  String get series => 'Series';

  @override
  String get explore => 'Explore';

  @override
  String get profile => 'Profile';

  @override
  String get settings => 'Settings';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get username => 'Username';

  @override
  String get country => 'Country';

  @override
  String get comments => 'Comments';

  @override
  String get privacy => 'Privacy';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get earlier => 'Earlier';

  @override
  String get justNow => 'just now';

  @override
  String minutesAgo(Object n) {
    return '${n}m ago';
  }

  @override
  String hoursAgo(Object n) {
    return '${n}h ago';
  }

  @override
  String daysAgo(Object n) {
    return '${n}d ago';
  }

  @override
  String monthsAgo(Object n) {
    return '${n}mo ago';
  }

  @override
  String get nowShort => 'now';

  @override
  String minutesShort(Object n) {
    return '${n}m';
  }

  @override
  String hoursShort(Object n) {
    return '${n}h';
  }

  @override
  String daysShort(Object n) {
    return '${n}d';
  }

  @override
  String showsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n shows',
      one: '$n show',
    );
    return '$_temp0';
  }

  @override
  String moviesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n movies',
      one: '$n movie',
    );
    return '$_temp0';
  }

  @override
  String episodeN(Object n) {
    return 'Episode $n';
  }

  @override
  String seasonN(Object n) {
    return 'Season $n';
  }

  @override
  String seasonsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n seasons',
      one: '$n season',
    );
    return '$_temp0';
  }

  @override
  String get watching => 'Watching';

  @override
  String get planToWatch => 'Plan to watch';

  @override
  String get completed => 'Completed';

  @override
  String get stopped => 'Stopped';

  @override
  String get notStarted => 'Not started';

  @override
  String get watchLater => 'Watch later';

  @override
  String get notAdded => 'Not added';

  @override
  String get newEpisode => 'New episode';

  @override
  String get statusEnded => 'Ended';

  @override
  String get statusContinuing => 'Continuing';

  @override
  String get statusUpcoming => 'Upcoming';

  @override
  String get statusReleased => 'Released';

  @override
  String get statusAnnounced => 'Announced';

  @override
  String get statusInProduction => 'In production';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get genreAction => 'Action';

  @override
  String get genreAdventure => 'Adventure';

  @override
  String get genreAnimation => 'Animation';

  @override
  String get genreAnime => 'Anime';

  @override
  String get genreChildren => 'Children';

  @override
  String get genreComedy => 'Comedy';

  @override
  String get genreCrime => 'Crime';

  @override
  String get genreDocumentary => 'Documentary';

  @override
  String get genreDrama => 'Drama';

  @override
  String get genreFamily => 'Family';

  @override
  String get genreFantasy => 'Fantasy';

  @override
  String get genreFood => 'Food';

  @override
  String get genreGameShow => 'Game show';

  @override
  String get genreHistory => 'History';

  @override
  String get genreHorror => 'Horror';

  @override
  String get genreMartialArts => 'Martial arts';

  @override
  String get genreMiniSeries => 'Mini-series';

  @override
  String get genreMusic => 'Music';

  @override
  String get genreMusical => 'Musical';

  @override
  String get genreMystery => 'Mystery';

  @override
  String get genreNews => 'News';

  @override
  String get genrePsychological => 'Psychological';

  @override
  String get genreReality => 'Reality';

  @override
  String get genreRomance => 'Romance';

  @override
  String get genreSciFi => 'Sci-Fi';

  @override
  String get genreSliceOfLife => 'Slice of life';

  @override
  String get genreSoap => 'Soap';

  @override
  String get genreSport => 'Sport';

  @override
  String get genreSupernatural => 'Supernatural';

  @override
  String get genreSuspense => 'Suspense';

  @override
  String get genreTalkShow => 'Talk show';

  @override
  String get genreThriller => 'Thriller';

  @override
  String get genreTravel => 'Travel';

  @override
  String get genreWar => 'War';

  @override
  String get genreWestern => 'Western';

  @override
  String get introTitle1a => 'Track Smarter.';

  @override
  String get introTitle1b => 'Cue What’s Next.';

  @override
  String get introBody1 =>
      'NextCue is your home base for TV shows and movies. Always know exactly which episode is up next.';

  @override
  String get introTitle2a => 'Swipe. Watched.';

  @override
  String get introTitle2b => 'Done.';

  @override
  String get introBody2 =>
      'One swipe marks an episode watched, one swipe back undoes it. Keeping up has never been this fast.';

  @override
  String get introTitle3a => 'Can’t Pick?';

  @override
  String get introTitle3b => 'Spin for It.';

  @override
  String get introBody3 =>
      'Let the Decide wheel — or a coin flip — choose tonight’s watch from your list, so you spend the evening watching, not browsing.';

  @override
  String get introTitle4a => 'Your Shelf.';

  @override
  String get introTitle4b => 'Your Stats.';

  @override
  String get introBody4 =>
      'Finished titles line up on a collector’s DVD shelf, and every episode you watch builds your personal stats and charts.';

  @override
  String get introContinue => 'Continue';

  @override
  String get introJoin => 'Join';

  @override
  String introLegal(Object terms, Object privacy) {
    return 'By continuing, you agree to our $terms and $privacy.';
  }

  @override
  String get introTerms => 'Terms';

  @override
  String get introPrivacy => 'Privacy Policy';

  @override
  String get tagline => 'Track every show. Miss nothing.';

  @override
  String get displayName => 'Display name';

  @override
  String get logIn => 'Log in';

  @override
  String get register => 'Register';

  @override
  String get createAccount => 'Create account';

  @override
  String get continueWithApple => 'Continue with Apple';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get enterEmailFirst => 'Enter your email above, then tap again.';

  @override
  String resetLinkSent(Object email) {
    return 'If an account exists for $email, a reset link is on its way.';
  }

  @override
  String get haveAccount => 'Already have an account?';

  @override
  String get noAccount => 'Don’t have an account?';

  @override
  String get tryDemo => 'Try the demo';

  @override
  String get tryDemoHint => 'Preloaded account with shows to explore';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get showPassword => 'Show password';

  @override
  String get ruleLength => 'At least 8 characters';

  @override
  String get ruleUpper => 'An uppercase letter';

  @override
  String get ruleLower => 'A lowercase letter';

  @override
  String get ruleNumber => 'A number';

  @override
  String get ruleNoName => 'No part of your name or email';

  @override
  String passwordNeeds(Object rules) {
    return 'Password needs: $rules.';
  }

  @override
  String get authNeedsOnline => 'This needs an online account.';

  @override
  String get authCancelled => 'Sign-in cancelled.';

  @override
  String get authInvalidEmail => 'Enter a valid email address.';

  @override
  String get authShortPassword => 'Password must be at least 6 characters.';

  @override
  String get authEmailTaken => 'An account with this email already exists.';

  @override
  String get authNoAccount =>
      'No account found for this email — register first.';

  @override
  String get authWrongPassword => 'Incorrect password.';

  @override
  String get authNotSignedIn => 'Not signed in.';

  @override
  String get authGoogleFailed => 'Google sign-in failed. Try again.';

  @override
  String get authNotAllowedHere => 'Sign-in is not allowed from this address.';

  @override
  String get authWeakPassword => 'That password is too weak.';

  @override
  String get authLinkUsed =>
      'That link has expired or was already used. Ask for a new email.';

  @override
  String get authLoginAgain =>
      'For security, log out and log in again, then retry.';

  @override
  String get authEmailSentRecently =>
      'An email was sent recently. Check your inbox, or wait a minute.';

  @override
  String get authWrongLogin => 'Incorrect email or password.';

  @override
  String get authDisabled => 'This account has been disabled.';

  @override
  String get authTooManyTries =>
      'Too many attempts. Wait a moment and try again.';

  @override
  String get authNoConnection =>
      'No connection. Check your network and try again.';

  @override
  String get authMethodOff =>
      'This sign-in method is not enabled for this app yet.';

  @override
  String get authUsePassword =>
      'This email already has an account. Log in with your password.';

  @override
  String get authAllowPopups => 'Allow pop-ups for this site, then try again.';

  @override
  String get authEmailConfirmed => 'Email confirmed. Log in to continue.';

  @override
  String get authNameLength => 'Names are 1 to 40 characters.';

  @override
  String get authSessionExpired => 'Your session has expired. Sign in again.';

  @override
  String get emailNotSent => 'Could not send the email. Try again.';

  @override
  String get codeNotSent => 'Could not send the code.';

  @override
  String get codeNotChecked => 'Could not check the code. Try again.';

  @override
  String codeWait(Object seconds) {
    return 'Wait $seconds seconds before asking for another code.';
  }

  @override
  String get codeTooManyToday =>
      'Too many codes requested today. Try again tomorrow.';

  @override
  String get codeAskFirst => 'Ask for a new code first.';

  @override
  String get codeExpiredAsk => 'That code has expired. Ask for a new one.';

  @override
  String get codeTooManyTries => 'Too many wrong tries. Ask for a new code.';

  @override
  String codeWrong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'That code isn’t right. $n tries left.',
      one: 'That code isn’t right. $n try left.',
    );
    return '$_temp0';
  }

  @override
  String get verifyTitle => 'Confirm your email';

  @override
  String get verifySixDigits => 'Enter all 6 digits of the code.';

  @override
  String get verifyYourAddress => 'your address';

  @override
  String verifyCodeResent(Object email) {
    return 'Sent a new code to $email.';
  }

  @override
  String verifyLinkResent(Object email, Object button) {
    return 'Sent a confirmation link to $email. Open it, then tap “$button”.';
  }

  @override
  String verifyLinkIntro(Object email) {
    return 'We emailed a confirmation link to $email. Open it on this device, then come back. Check your spam folder if it isn’t there.';
  }

  @override
  String verifyCodeIntro(Object email) {
    return 'We emailed a 6-digit code to $email. Enter it below. Check your spam folder if it isn’t there.';
  }

  @override
  String get verifyOpenedLink => 'I’ve opened the link';

  @override
  String get verifyNotYet =>
      'Not confirmed yet. Open the link in the email first.';

  @override
  String get confirm => 'Confirm';

  @override
  String verifySendAgainIn(Object seconds) {
    return 'Send again in ${seconds}s';
  }

  @override
  String get verifySendAgain => 'Send the email again';

  @override
  String get verifyOtherAccount => 'Use a different account';

  @override
  String get watchList => 'Watch list';

  @override
  String get upcoming => 'Upcoming';

  @override
  String get watchlistEmpty => 'Your watchlist is empty!';

  @override
  String get watchlistEmptyHint => 'Add shows you want to watch.';

  @override
  String get browseAllShows => 'Browse all shows';

  @override
  String get browseAllMovies => 'Browse all movies';

  @override
  String get continueWatching => 'Continue watching';

  @override
  String get staleShows => 'Haven’t watched for a while';

  @override
  String get allFiltered => 'Everything is filtered out';

  @override
  String get allFilteredHint =>
      'Change the network filter in Settings > Upcoming.';

  @override
  String get filterNetworks => 'Filter networks';

  @override
  String get nothingUpcoming => 'Nothing upcoming yet!';

  @override
  String get nothingUpcomingHint =>
      'Episodes of shows you track will show up here.';

  @override
  String get thisWeek => 'This week';

  @override
  String get later => 'Later';

  @override
  String get scrollUpForHistory => 'Scroll up for recently watched';

  @override
  String get nothingAiring => 'Nothing airing this day.';

  @override
  String caughtUpCount(Object n) {
    return 'Caught up ($n)';
  }

  @override
  String get allCaughtUp => 'All caught up';

  @override
  String unwatchedSnack(Object title, Object episode) {
    return '$title $episode unwatched';
  }

  @override
  String watchedSnack(Object title, Object episode) {
    return '$title $episode marked watched';
  }

  @override
  String get latest => 'Latest';

  @override
  String get days => 'Days';

  @override
  String get unwatch => 'Unwatch';

  @override
  String get upcomingMoviesEmpty => 'Your upcoming list is empty!';

  @override
  String get upcomingMoviesHint => 'Add movies you want to watch.';

  @override
  String get watchNext => 'Watch next';

  @override
  String get watchHistory => 'Watch history';

  @override
  String get historyEmpty =>
      'Nothing watched yet.\nEpisodes you tick off show up here so you can undo mistakes.';

  @override
  String historyLast(Object n) {
    return 'Your last $n episodes';
  }

  @override
  String get historyAll => 'That’s everything you’ve watched';

  @override
  String historySeeAll(Object n) {
    return 'See full history ($n)';
  }

  @override
  String watchedAgo(Object ago) {
    return 'Watched $ago';
  }

  @override
  String get markNotWatched => 'Mark as not watched';

  @override
  String get markedNotWatched => 'Marked as not watched';

  @override
  String markEpisodeWatched(Object episode) {
    return 'Mark $episode watched';
  }

  @override
  String get unwatchLast => 'Unwatch last episode';

  @override
  String markAllWatched(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Mark all $n episodes watched',
      one: 'Mark $n episode watched',
    );
    return '$_temp0';
  }

  @override
  String get clearHistoryOfTitle => 'Clear watched history for this title';

  @override
  String get addFavourite => 'Add to favourites';

  @override
  String get removeFavourite => 'Remove from favourites';

  @override
  String shelfFull(Object n) {
    return 'Favourites shelf is full ($n). Take one off first.';
  }

  @override
  String get openDetails => 'Open details';

  @override
  String get removeFromLists => 'Remove from my lists';

  @override
  String episodesOf(Object watched, Object total) {
    return '$watched of $total episodes';
  }

  @override
  String episodesWatchedOf(Object watched, Object total) {
    return '$watched of $total episodes watched';
  }

  @override
  String get status => 'Status';

  @override
  String removedFromLists(Object title) {
    return 'Removed $title from your lists';
  }

  @override
  String addedToPlan(Object title) {
    return 'Added $title to Plan to watch';
  }

  @override
  String get removeShowQ => 'Remove this show?';

  @override
  String get removeMovieQ => 'Remove this movie?';

  @override
  String removeManyQ(Object titles) {
    return 'Remove $titles?';
  }

  @override
  String removeSure(Object titles) {
    return 'Are you sure you want to remove $titles from your library?';
  }

  @override
  String removeKeepQ(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'You’ve watched $n episodes.',
      one: 'You’ve watched $n episode.',
    );
    return '$_temp0 Keep them in your watch history and stats, or delete them too?';
  }

  @override
  String get keepHistory => 'Keep history';

  @override
  String get deleteEpisodes => 'Delete episodes';

  @override
  String removedTitles(Object titles) {
    return 'Removed $titles';
  }

  @override
  String removedTitlesHistory(Object titles) {
    return 'Removed $titles and their watched episodes';
  }

  @override
  String get upNext => 'Up next';

  @override
  String episodeMarkedWatched(Object episode) {
    return '$episode marked watched';
  }

  @override
  String get markWatched => 'Mark watched';

  @override
  String get markedWatched => 'Marked watched';

  @override
  String get watchedRewind => 'Watched. Be kind, rewind.';

  @override
  String get tape => 'Tape';

  @override
  String get tapeHint => 'Double tap to inspect';

  @override
  String get tapeTurnHint => 'Tape. Drag sideways to turn it.';

  @override
  String get tapeTurned => 'Turned';

  @override
  String get tapeFront => 'Front cover';

  @override
  String get tapeSpine => 'Spine';

  @override
  String get tapeOpenSide => 'Open side, cassette label';

  @override
  String get tapeBack => 'Back cover';

  @override
  String tapeDegrees(Object n) {
    return '$n degrees';
  }

  @override
  String tapeNext(Object episode) {
    return 'next $episode';
  }

  @override
  String get favourites => 'Favourites';

  @override
  String get favouritesEmpty =>
      'Tap the heart on a show or movie to shelve its tape.';

  @override
  String get about => 'About';

  @override
  String get episodes => 'Episodes';

  @override
  String get more => 'More';

  @override
  String get startWatching => 'Start watching';

  @override
  String get customize => 'Customize';

  @override
  String get takeOffShelf => 'Take off the shelf';

  @override
  String get addToShelf => 'Add to favourites shelf';

  @override
  String get stopWatching => 'Stop watching';

  @override
  String get removeShow => 'Remove show';

  @override
  String get removeMovie => 'Remove movie';

  @override
  String shareTitle(Object title) {
    return '$title — tracking it on NextCue';
  }

  @override
  String get copied => 'Copied to clipboard';

  @override
  String get changePoster => 'Change poster';

  @override
  String get changeBanner => 'Change banner';

  @override
  String get cast => 'Cast';

  @override
  String get peopleAlsoWatched => 'People also watched';

  @override
  String get whereToWatch => 'Where to watch';

  @override
  String get lookingUp => 'Looking it up…';

  @override
  String get offersFailed => 'Couldn’t check right now. Try again later.';

  @override
  String notOnJustWatch(Object country) {
    return 'Not listed on JustWatch for $country';
  }

  @override
  String get dataFromJustWatch => 'Data from JustWatch';

  @override
  String get offerStream => 'Stream';

  @override
  String get offerFree => 'Free';

  @override
  String get offerRent => 'Rent';

  @override
  String get offerBuy => 'Buy';

  @override
  String get offerYours => 'Yours';

  @override
  String get offerYourService => 'your service';

  @override
  String get askInterestShow => 'What interests you most about this show?';

  @override
  String get askInterestMovie => 'What interests you most about this movie?';

  @override
  String get pickAny => 'Pick any';

  @override
  String get interestCast => 'The cast';

  @override
  String get interestPremise => 'The premise';

  @override
  String get interestCreators => 'The creators';

  @override
  String get interestNetwork => 'The network/platform';

  @override
  String get interestStudio => 'The studio';

  @override
  String get interestFranchise => 'The franchise or universe';

  @override
  String get interestReviews => 'The reviews';

  @override
  String get interestFriend => 'A friend recommended it';

  @override
  String get askRecommend => 'Would you recommend it?';

  @override
  String get yes => 'Yes';

  @override
  String get maybe => 'Maybe';

  @override
  String get no => 'No';

  @override
  String get showInfo => 'Show info';

  @override
  String get movieInfo => 'Movie info';

  @override
  String addedByShow(Object n) {
    return '$n people added this show';
  }

  @override
  String addedByMovie(Object n) {
    return '$n people added this movie';
  }

  @override
  String traktRating(Object rating, Object votes) {
    return 'Trakt rating $rating out of 10 from $votes votes';
  }

  @override
  String get continueTracking => 'Continue tracking';

  @override
  String get allEpisodes => 'All episodes';

  @override
  String markedUnwatchedX(Object what) {
    return '$what marked unwatched';
  }

  @override
  String markedWatchedX(Object what) {
    return '$what marked watched';
  }

  @override
  String get whereWatched => 'Where did you watch?';

  @override
  String get whereTheater => 'Theater';

  @override
  String get whereOther => 'Other';

  @override
  String get whereUnofficial => 'Unofficial';

  @override
  String get rateShow => 'Rate this show';

  @override
  String get rateMovie => 'Rate this movie';

  @override
  String get showRating => 'Show rating';

  @override
  String get movieRating => 'Movie rating';

  @override
  String get noArtwork => 'No alternate artwork available.';

  @override
  String get posterUpdated => 'Poster updated';

  @override
  String get bannerUpdated => 'Banner updated';

  @override
  String get selected => 'Selected';

  @override
  String get spoilersAhead => 'Spoilers ahead';

  @override
  String get spoilersBody =>
      'You haven’t marked this episode as watched yet, and the discussion talks about everything that happens in it.\n\nMark it watched first — or peek at your own risk.';

  @override
  String get notYet => 'Not yet';

  @override
  String get peekAnyway => 'Peek anyway';

  @override
  String get markAsWatched => 'Mark as watched';

  @override
  String get watched => 'Watched';

  @override
  String get notWatched => 'Not watched';

  @override
  String get markToRate =>
      'Mark the episode as watched to rate it, react and pick your favorite.';

  @override
  String get watchedOn => 'Watched on';

  @override
  String get devicePhone => 'Phone';

  @override
  String get deviceTablet => 'Tablet';

  @override
  String get deviceLaptop => 'Laptop';

  @override
  String get rateBad => 'Bad';

  @override
  String get rateOk => 'OK';

  @override
  String get rateGood => 'Good';

  @override
  String get rateGreat => 'Great';

  @override
  String get rateWow => 'Wow';

  @override
  String get rateEpisode => 'Rate this episode';

  @override
  String get episodeRating => 'Episode rating';

  @override
  String get rating => 'Rating';

  @override
  String get notRated => 'not rated';

  @override
  String starsOf(Object n) {
    return '$n of 5 stars';
  }

  @override
  String get howFeel => 'How did you feel?';

  @override
  String get feelShocked => 'Shocked';

  @override
  String get feelFrustrated => 'Frustrated';

  @override
  String get feelSad => 'Sad';

  @override
  String get feelReflective => 'Reflective';

  @override
  String get feelTouched => 'Touched';

  @override
  String get feelAmused => 'Amused';

  @override
  String get feelScared => 'Scared';

  @override
  String get feelBored => 'Bored';

  @override
  String get feelUnderstood => 'Understood';

  @override
  String get feelThrilled => 'Thrilled';

  @override
  String get feelConfused => 'Confused';

  @override
  String get feelTense => 'Tense';

  @override
  String get favoriteQ => 'Who was your favorite?';

  @override
  String get episodeInfo => 'Episode info';

  @override
  String get noSynopsis => 'No description yet.';

  @override
  String get pullForDiscussion => 'Pull up for the discussion';

  @override
  String get discussionLocked => 'Discussion locked';

  @override
  String get discussionLockedHint =>
      'Finish the episode first — spoilers live here.';

  @override
  String get unlockDiscussion => 'Unlock discussion';

  @override
  String get discussion => 'Discussion';

  @override
  String get write => 'Write';

  @override
  String get commentsFailed => 'Comments couldn’t load. Try again later.';

  @override
  String get noEpisodeComments => 'No comments on this episode yet.';

  @override
  String get commentMinWords => 'Write at least 5 words.';

  @override
  String get commentDemo =>
      'Commenting needs your own account. The demo account is for looking around.';

  @override
  String get commentConnectTitle => 'Connect Trakt to join';

  @override
  String get commentConnectBody =>
      'Comments, replies and likes are posted with your Trakt account. Connect it once in Settings.';

  @override
  String get notNow => 'Not now';

  @override
  String get openSettings => 'Open Settings';

  @override
  String get postFailed => 'Could not post. Try again.';

  @override
  String get addComment => 'Add a comment';

  @override
  String replyTo(Object user) {
    return 'Reply to $user';
  }

  @override
  String get commentRules => 'Posted on Trakt in English. At least 5 words.';

  @override
  String get commentHint => 'What did you think?';

  @override
  String commentReview(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n words',
      one: '$n word',
    );
    return '$_temp0: Trakt will post this as a review.';
  }

  @override
  String get containsSpoilers => 'Contains spoilers';

  @override
  String get containsSpoilersHint => 'Others see it hidden until they tap it.';

  @override
  String get posting => 'Posting…';

  @override
  String get post => 'Post';

  @override
  String get fromTrakt => 'from Trakt';

  @override
  String get writeComment => 'Write a comment';

  @override
  String get sortBy => 'Sort by';

  @override
  String get popular => 'Popular';

  @override
  String get newest => 'Newest';

  @override
  String get noComments => 'No comments yet.';

  @override
  String get spoilerTap => 'Spoiler · tap to show';

  @override
  String get review => 'Review';

  @override
  String ratedOf(Object n) {
    return 'rated $n/10';
  }

  @override
  String get like => 'Like';

  @override
  String get unlike => 'Unlike';

  @override
  String get reply => 'Reply';

  @override
  String get repliesFailed => 'Replies couldn’t load.';

  @override
  String repliesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n replies',
      one: '$n reply',
    );
    return '$_temp0';
  }

  @override
  String get traktUser => 'Trakt user';

  @override
  String get feed => 'Feed';

  @override
  String get discover => 'Discover';

  @override
  String get activity => 'Activity';

  @override
  String get search => 'Search';

  @override
  String get searchShowsMovies => 'Search shows and movies';

  @override
  String get showsAndMovies => 'Shows & movies';

  @override
  String get users => 'Users';

  @override
  String get groups => 'Groups';

  @override
  String get keepTyping => 'Keep typing…';

  @override
  String get sorry => 'We’re sorry!';

  @override
  String noMatchesFor(Object query) {
    return 'We couldn’t find any matches for “$query”';
  }

  @override
  String get noMatches => 'No matches';

  @override
  String get trendingFallback => 'A trending title on NextCue this week.';

  @override
  String get tasteProfile => 'Your taste profile';

  @override
  String get tastePersonalise => 'Personalise your picks';

  @override
  String get tasteIn30s => 'Tell us what you like in 30 seconds';

  @override
  String favouritesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n favourites',
      one: '$n favourite',
    );
    return '$_temp0';
  }

  @override
  String get topShowsForYou => 'Top shows for you';

  @override
  String get moviesForYou => 'Movies for you';

  @override
  String get mostAnticipated => 'Most anticipated shows';

  @override
  String get trendingMovies => 'Trending movies';

  @override
  String get decideForMe => 'Can’t pick? Decide for me';

  @override
  String decideCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Spin for one of your $n shows',
      one: 'Spin for your $n show',
    );
    return '$_temp0';
  }

  @override
  String get decideNeedsTwo => 'Add at least 2 shows to your watch list';

  @override
  String watchedByCount(Object n) {
    return 'Watched by $n people';
  }

  @override
  String get browse => 'Browse';

  @override
  String get tvShows => 'TV Shows';

  @override
  String get browseFailed => 'Couldn’t load titles.';

  @override
  String get browseEmpty => 'Nothing to browse right now.';

  @override
  String get decide => 'Decide';

  @override
  String get decideEmpty =>
      'Add at least 2 shows to your\nwatch list to decide.';

  @override
  String get flipAgain => 'Flip again';

  @override
  String get spinAgain => 'Spin again';

  @override
  String get rollAgain => 'Roll again';

  @override
  String get pickIs => 'And the pick is…';

  @override
  String get spinning => 'Spinning…';

  @override
  String get flickWheel => 'Flick the wheel or tap Spin';

  @override
  String get spin => 'Spin';

  @override
  String showsInDrum(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n shows in the drum',
      one: '$n show in the drum',
    );
    return '$_temp0';
  }

  @override
  String get rolling => 'Rolling…';

  @override
  String get roll => 'Roll';

  @override
  String get flipping => 'Flipping…';

  @override
  String get flip => 'Flip';

  @override
  String get tonightWatching => 'Tonight you’re watching';

  @override
  String get collection => 'Collection';

  @override
  String get noTapes => 'No tapes yet';

  @override
  String get noTapesHint => 'Track shows and movies to fill your shelves.';

  @override
  String tapesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tapes',
      one: '$n tape',
    );
    return '$_temp0';
  }

  @override
  String shelfRange(Object from, Object to, Object total) {
    return '$from–$to of $total';
  }

  @override
  String selectedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n selected',
      one: '$n selected',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Clear selection';

  @override
  String get listView => 'List view';

  @override
  String get tileView => 'Tile view';

  @override
  String get noShowsYet => 'No shows yet';

  @override
  String get noMoviesYet => 'No movies yet';

  @override
  String get addShowsHint => 'Add shows from Explore and they show up here.';

  @override
  String get addMoviesHint => 'Add movies from Explore and they show up here.';

  @override
  String removeTitles(Object titles) {
    return 'Remove $titles';
  }

  @override
  String get selectForRemoval => 'Select for removal';

  @override
  String watchedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n watched',
      one: '$n watched',
    );
    return '$_temp0';
  }

  @override
  String get next => 'Next';

  @override
  String get showMyPicks => 'Show my picks';

  @override
  String get quizGenresTitle => 'What do you like to watch?';

  @override
  String get quizGenresHint =>
      'Pick as many as you like. It shapes what NextCue recommends.';

  @override
  String get quizPlenty => 'That’s plenty. We’ve got a feel for your taste.';

  @override
  String get quizTap => 'Tap a title and we’ll suggest a few like it.';

  @override
  String quizProgress(Object percent) {
    return 'Taste profile $percent%. Keep going or finish any time.';
  }

  @override
  String get quizTitlesTitle => 'Pick a few you love';

  @override
  String get quizTitlesHint => 'Tap shows and movies you enjoyed.';

  @override
  String get quizThreeBest => 'Three or more works best.';

  @override
  String quizPicked(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n picked.',
      one: '$n picked.',
    );
    return '$_temp0';
  }

  @override
  String likeTitle(Object title) {
    return 'Like $title';
  }

  @override
  String get tasteIntro =>
      'NextCue learns from what you love, rate and watch. Fine-tune it here; Explore’s “for you” rails update right away.';

  @override
  String get tasteWeThink => 'What we think you like';

  @override
  String get tasteGenres => 'Your genres';

  @override
  String get tasteLoved => 'Titles you love';

  @override
  String get tasteLovedEmpty =>
      'Add titles you love and we’ll find more like them.';

  @override
  String get tasteNotForYou => 'Not for you';

  @override
  String get tasteNotForYouEmpty =>
      'Titles here, and ones like them, are shown less.';

  @override
  String get tasteAlso => 'Also learning from';

  @override
  String tasteSourceRated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n titles you rated 8 or more',
      one: '$n title you rated 8 or more',
    );
    return '$_temp0';
  }

  @override
  String get tasteSourceWatched => 'The shows you watch most';

  @override
  String get tasteSourceTrakt =>
      'Trakt’s personal suggestions, when Trakt is connected';

  @override
  String get tasteStart => 'Pick some genres or titles below to get started.';

  @override
  String tasteLess(Object genres) {
    return 'Less into: $genres';
  }

  @override
  String removeTitle(Object title) {
    return 'Remove $title';
  }

  @override
  String get tasteAddLoved => 'A show or movie you love';

  @override
  String get tasteAddNot => 'A show or movie that’s not for you';

  @override
  String get guest => 'Guest';

  @override
  String get tvTime => 'TV time';

  @override
  String get episodesWatched => 'Episodes watched';

  @override
  String get movieTime => 'Movie time';

  @override
  String get moviesWatched => 'Movies watched';

  @override
  String get favouritesShelf => 'Favourites shelf';

  @override
  String get stats => 'Stats';

  @override
  String get trackShowsHint => 'Track shows to see them here';

  @override
  String get trackMoviesHint => 'Track movies to see them here';

  @override
  String get edit => 'Edit';

  @override
  String get inviteText => 'Track shows with me on NextCue!';

  @override
  String get inviteCopied => 'Invite copied to clipboard';

  @override
  String get helpCenter => 'Help center';

  @override
  String get helpText =>
      '• Tap the check next to an episode to mark it watched.\n• Long-press any show or movie for quick actions.\n• Pull down on your watch list to see (and undo) your watch history.\n• Use the + button anywhere in Explore to add a title to Plan to watch.';

  @override
  String get helpCredit => 'Metadata provided by TheTVDB.';

  @override
  String get gotIt => 'Got it';

  @override
  String get following => 'Following';

  @override
  String get followers => 'Followers';

  @override
  String get months => 'Months';

  @override
  String get daysAmount => 'Days';

  @override
  String get hours => 'Hours';

  @override
  String get searchFollowing => 'Search following';

  @override
  String get peopleYouFollow => 'People you follow';

  @override
  String get followsYou => 'Follows you';

  @override
  String get follow => 'Follow';

  @override
  String get notifications => 'Notifications';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get female => 'Female';

  @override
  String get male => 'Male';

  @override
  String get nonBinary => 'Non-binary';

  @override
  String get otherGender => 'Other';

  @override
  String get preferNotToSay => 'Prefer not to say';

  @override
  String get birthYear => 'Birth year';

  @override
  String get gender => 'Gender';

  @override
  String get personalInfo => 'Personal information';

  @override
  String get onlyYouSee => 'Only you see these.';

  @override
  String get saving => 'Saving…';

  @override
  String get removing => 'Removing…';

  @override
  String get coverUpdated => 'Cover updated';

  @override
  String get demoReadOnly => 'The demo profile can’t be edited.';

  @override
  String get demoReadOnlyHint =>
      'Create a free account to set your own picture and cover.';

  @override
  String get coverPhoto => 'Cover photo';

  @override
  String get coverSet => 'Artwork from one of your titles';

  @override
  String get coverHint => 'Pick artwork from your shows and movies';

  @override
  String get searchCountries => 'Search countries';

  @override
  String get chooseTitle => 'Choose a title';

  @override
  String get coverNeedsTitles =>
      'Add shows or movies first: covers come from their artwork.';

  @override
  String get noTvdbArtwork => 'TVDB has no artwork for this title yet.';

  @override
  String artworkN(Object n) {
    return 'Artwork $n';
  }

  @override
  String get profilePhoto => 'Profile photo';

  @override
  String get yourPhoto => 'Your photo';

  @override
  String get changePicture => 'Change profile picture';

  @override
  String get photoHintWeb => 'Choose a file, drag one in or paste it (Ctrl+V)';

  @override
  String get photoHintPhone => 'Choose from your photos';

  @override
  String get pictureUpdated => 'Profile picture updated';

  @override
  String get photosFailed => 'Could not open your photos.';

  @override
  String get checkingPicture => 'Checking your picture…';

  @override
  String get pictureRules =>
      'Any picture of your choice works: you, your pet, a character, a poster. Not allowed: nudity, sexual or graphic content, self-harm, hate and extremist symbols.';

  @override
  String get pictureChecked =>
      'Every picture is checked automatically by Cloudflare before it appears. Cloudflare doesn’t keep it.';

  @override
  String get pictureRefused => 'Picture not accepted';

  @override
  String get pictureRefusedNotice =>
      'The automatic check isn’t perfect. If you think it got this wrong, a person can take a look.';

  @override
  String get askForReview => 'Ask for a manual review';

  @override
  String get sendingForReview => 'Sending for review…';

  @override
  String get sentForReview => 'Sent for review';

  @override
  String get sentForReviewBody =>
      'Sent for review. If it’s approved, it becomes your profile picture; you’ll see the outcome under Profile photo.';

  @override
  String get reviewPending =>
      'Your last picture is waiting for a manual review.';

  @override
  String get reviewRejected =>
      'Your picture was reviewed by a person and not approved.';

  @override
  String get dropPicture => 'Drop a picture here\nor paste it with Ctrl+V';

  @override
  String get noFilePicker =>
      'This browser can’t open a file picker. Drag a picture here or paste one with Ctrl+V.';

  @override
  String get chooseAnother => 'Choose another';

  @override
  String get chooseFile => 'Choose a file';

  @override
  String get refusedSexual => 'This picture looks too revealing or sexual.';

  @override
  String get refusedGore => 'This picture looks graphic or gory.';

  @override
  String get refusedHate =>
      'This picture looks like it shows an extremist symbol.';

  @override
  String get refusedOther => 'This picture can’t be used as a profile photo.';

  @override
  String get pictureUnreadable => 'That file isn’t a picture we can read.';

  @override
  String get pictureTooLarge => 'That picture is too large.';

  @override
  String get pictureTooMany => 'Too many new pictures. Try again tomorrow.';

  @override
  String get pictureCheckDown =>
      'Pictures can’t be checked right now. Try again later.';

  @override
  String get pictureGone =>
      'That picture is no longer available. Upload it again.';

  @override
  String get profileNeedsOnline => 'Profile editing needs an online account.';

  @override
  String get nextCueUnreachable =>
      'Could not reach NextCue. Check your connection.';

  @override
  String get account => 'Account';

  @override
  String get app => 'App';

  @override
  String get identification => 'Identification';

  @override
  String get userId => 'User ID';

  @override
  String get changePassword => 'Change password';

  @override
  String get currentPassword => 'Current password';

  @override
  String get newPassword => 'New password';

  @override
  String get passwordChanged => 'Password changed';

  @override
  String get connectedApps => 'Connected apps';

  @override
  String get traktDemo =>
      'Trakt isn’t available on the demo account. Create your own account to connect it.';

  @override
  String get importFromApps => 'Import from other apps';

  @override
  String get importFromAppsHint =>
      'Bring your history from TV Time, Letterboxd, IMDb and more, through Trakt';

  @override
  String get traktOff => 'Trakt is not set up in this build.';

  @override
  String get streamingServices => 'Streaming services';

  @override
  String get myServices => 'My services';

  @override
  String get pickServices => 'Pick the services you have';

  @override
  String get readPrivacy => 'Read Privacy & Legal';

  @override
  String get privateProfile => 'Set profile to private';

  @override
  String get privateProfileHint =>
      'If your profile is private, you must approve follow requests. Only followers can see your activity.';

  @override
  String get logOut => 'Log out';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountQ => 'Delete account?';

  @override
  String get deleteAccountBody =>
      'This permanently deletes your account, watch history, lists and ratings, on every device. It cannot be undone.';

  @override
  String get passwordToConfirm => 'Password to confirm';

  @override
  String get deleteFailed => 'Could not delete the account. Try again.';

  @override
  String get deleteForever => 'Delete forever';

  @override
  String get language => 'Language';

  @override
  String get languageDevice => 'Same as this device';

  @override
  String get languageHint =>
      'Titles stay in English. Descriptions use your language when TheTVDB has them.';

  @override
  String get commentLanguages => 'Select comment languages';

  @override
  String get commentLanguagesHint =>
      'By default, comments are displayed in English and your device language';

  @override
  String get theme => 'Theme';

  @override
  String get themeSystem => 'Automatically sync app with device setting';

  @override
  String get themeLight => 'Light mode';

  @override
  String get themeDark => 'Dark mode';

  @override
  String get accentColour => 'Accent colour';

  @override
  String get purple => 'Purple';

  @override
  String get red => 'Red';

  @override
  String get blue => 'Blue';

  @override
  String get green => 'Green';

  @override
  String get yellow => 'Yellow';

  @override
  String get orange => 'Orange';

  @override
  String get pink => 'Pink';

  @override
  String get teal => 'Teal';

  @override
  String get recommendations => 'Recommendations';

  @override
  String get manageDisliked => 'Manage disliked shows and movies';

  @override
  String get clearCache => 'Clear cache';

  @override
  String get cacheCleared => 'Cache cleared';

  @override
  String get tvDataCredit => 'TV data from TheTVDB';

  @override
  String get episodesToDisplay => 'Episodes to display';

  @override
  String get showingAllNetworks => 'Showing every network';

  @override
  String hidingNetworks(Object networks) {
    return 'Hiding $networks';
  }

  @override
  String get hideWatched => 'Hide watched episodes';

  @override
  String get hideWatchedHint =>
      'Episodes you already marked as watched leave Upcoming';

  @override
  String get notAvailableYet => 'Not available yet — coming in an update';

  @override
  String get showAll => 'Show all';

  @override
  String get noNetworks =>
      'No networks yet. Track some shows and their networks appear here.';

  @override
  String get networksHint =>
      'Switch off a network to hide its episodes from Upcoming.';

  @override
  String get networkNothing => 'Nothing upcoming';

  @override
  String upcomingEpisodes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n upcoming episodes',
      one: '$n upcoming episode',
    );
    return '$_temp0';
  }

  @override
  String get servicesFailed => 'Couldn’t load services. Tap to retry.';

  @override
  String servicesIntro(Object country) {
    return 'Pick the services you pay for or use. Where to watch shows them first. Services in $country.';
  }

  @override
  String get notConnected => 'Not connected';

  @override
  String get traktPerkSync => 'Two-way sync of history, ratings and watchlist';

  @override
  String get traktPerkDevices => 'Connect once, works on all your devices';

  @override
  String get traktPerkComments => 'Read and write comments on every title';

  @override
  String get traktPerkTaste => 'Better recommendations from your taste';

  @override
  String get connectTrakt => 'Connect with Trakt';

  @override
  String get traktConnected => 'Trakt connected.';

  @override
  String traktConnectedAs(Object name) {
    return 'Connected as $name';
  }

  @override
  String get traktYourAccount => 'your Trakt account';

  @override
  String get syncingNow => 'Syncing now…';

  @override
  String get notSyncedYet => 'Not synced yet';

  @override
  String syncedAgo(Object ago) {
    return 'Synced $ago';
  }

  @override
  String get syncNow => 'Sync now';

  @override
  String changesWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n changes waiting to send',
      one: '$n change waiting to send',
    );
    return '$_temp0';
  }

  @override
  String get autoSync => 'Auto-sync';

  @override
  String get autoSyncOn =>
      'Changes sync within seconds and Trakt is checked when you open the app and every 15 minutes';

  @override
  String get autoSyncOff => 'Nothing syncs until you tap Sync now';

  @override
  String get whatToSync => 'What to sync';

  @override
  String get syncHistory => 'Episodes and movies you watched';

  @override
  String get ratings => 'Ratings';

  @override
  String get syncRatings => 'Your star ratings (1-10 on Trakt)';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get syncWatchlist => 'Shows and movies to watch later';

  @override
  String get stoppedShows => 'Stopped shows';

  @override
  String get syncStopped => 'Shown as “dropped” on Trakt';

  @override
  String get syncFavourites => 'Your favorites on Trakt';

  @override
  String get disconnectTrakt => 'Disconnect Trakt';

  @override
  String get disconnectTraktQ => 'Disconnect Trakt?';

  @override
  String get disconnectTraktBody =>
      'NextCue stops using your Trakt account on all your devices. Your history on Trakt stays there.';

  @override
  String get disconnect => 'Disconnect';

  @override
  String get traktDisconnected => 'Trakt disconnected.';

  @override
  String get traktLimitTitle => 'Trakt app limit reached';

  @override
  String get traktLimitBody =>
      'Your Trakt account already has the most connected apps a free account allows, so Trakt didn’t let NextCue connect.';

  @override
  String get traktLimitYouCan => 'To connect NextCue, you can:';

  @override
  String get traktLimitDisconnect =>
      'Disconnect an app you no longer use on trakt.tv, then tap Connect with Trakt again.';

  @override
  String get traktLimitVip =>
      'Or get Trakt VIP, which lets you connect more apps.';

  @override
  String get manageApps => 'Manage connected apps';

  @override
  String get learnVip => 'Learn about Trakt VIP';

  @override
  String get traktSupport =>
      'Want NextCue to work without this limit? Supporting NextCue helps us pay for Trakt’s paid API, which lifts it for everyone. Thank you for your support and understanding!';

  @override
  String get traktCodeExpired => 'The code expired. Try again.';

  @override
  String get traktDenied => 'Access was denied on Trakt.';

  @override
  String get traktConnectTitle => 'Connect Trakt';

  @override
  String traktOpenAndEnter(Object url) {
    return 'Open $url and enter this code:';
  }

  @override
  String get traktWindowCloses => 'This window closes once you approve.';

  @override
  String get traktCopyAndOpen => 'Copy code and open Trakt';

  @override
  String get traktFailed => 'Trakt sign-in failed.';

  @override
  String get traktCancelled => 'Trakt sign-in was cancelled.';

  @override
  String get traktMismatch => 'The Trakt sign-in did not match. Try again.';

  @override
  String get traktNotSetUp => 'Trakt is not set up.';

  @override
  String get traktConnectFirst => 'Connect Trakt first.';

  @override
  String get traktBusy => 'Trakt is busy. Try again in a moment.';

  @override
  String get traktExpired => 'Trakt sign-in expired. Connect again.';

  @override
  String traktHttp(Object code) {
    return 'Trakt answered with an error ($code).';
  }

  @override
  String get traktUnreachable =>
      'Trakt is not reachable right now. Try again in a moment.';

  @override
  String get traktAccountLimit =>
      'Your Trakt account has reached its limit for this. Trakt VIP raises it.';

  @override
  String get traktAppsLimit =>
      'Your Trakt account has reached its limit of connected apps.';

  @override
  String get traktUnknownTitle => 'Trakt doesn’t know this title yet.';

  @override
  String get syncTooMany =>
      'Too many requests right now. Sync will retry shortly.';

  @override
  String get syncProblem => 'Sync hit a problem. It will retry automatically.';

  @override
  String get importTitle => 'Bring your watch history with you';

  @override
  String get importIntro =>
      'Three steps, about five minutes. Trakt does the importing, NextCue picks it up from Trakt.';

  @override
  String get importStep1 => 'Export your data from your old app';

  @override
  String get importStep1Body =>
      'Most trackers let you download your history as a file. Pick your app below to see where to find it.';

  @override
  String get importStep2 => 'Import the file on Trakt';

  @override
  String get importStep2Body =>
      'Sign in at trakt.tv, open Settings, then Data, and choose your old app under Import. Trakt matches the shows and movies for you.';

  @override
  String get importOpenTrakt => 'Open Trakt import';

  @override
  String get importStep3Sync => 'Sync NextCue';

  @override
  String get importStep3Connect => 'Connect Trakt in NextCue';

  @override
  String get importStep3SyncBody =>
      'Come back and tap Sync now. NextCue merges your Trakt history, ratings and watchlist with what you already track here. Nothing is deleted.';

  @override
  String get importStep3ConnectBody =>
      'Connect Trakt in Settings. The first connect merges your Trakt history, ratings and watchlist with what you already track here. Nothing is deleted.';

  @override
  String get importNote =>
      'Big imports can take Trakt a while to process. If something is missing, sync again a bit later.';

  @override
  String get importSyncing => 'Syncing with Trakt…';

  @override
  String get importGoConnect => 'Go to Connect Trakt';

  @override
  String get importExportData => 'Export my data';

  @override
  String get importSaved => 'history.csv saved';

  @override
  String get importApps => 'Apps';

  @override
  String get importData => 'Data';

  @override
  String get importWord => 'Import';

  @override
  String get connected => 'Connected';

  @override
  String get importTvTime =>
      'Request a copy of your data from TV Time (Settings or their support page, “download my data”). They email you a file.';

  @override
  String get importLetterboxd =>
      'Settings, then Import & Export, then Export your data.';

  @override
  String get importImdb =>
      'Your Ratings or Watchlist, then the menu, then Export.';

  @override
  String get importNetflix =>
      'Account, Profile, Viewing activity, then Download all (at the bottom of the page).';

  @override
  String get statEpisodeTime => 'Time spent watching episodes';

  @override
  String get statEpisodes => 'Total episodes watched';

  @override
  String statAcross(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Across $n shows',
      one: 'Across $n show',
    );
    return '$_temp0';
  }

  @override
  String get statMostWatched => 'Most watched shows';

  @override
  String get statShowsByStatus => 'Shows by status';

  @override
  String get statAddedShows => 'Added shows';

  @override
  String get statInLibrary => 'In your library';

  @override
  String get statMovieTime => 'Time spent watching movies';

  @override
  String statOfLibrary(Object n) {
    return 'Of $n in your library';
  }

  @override
  String get statMoviesByStatus => 'Movies by status';

  @override
  String get statNothing => 'Nothing tracked yet.';

  @override
  String get advertisement => 'Advertisement';

  @override
  String get sponsored => 'Sponsored';
}
