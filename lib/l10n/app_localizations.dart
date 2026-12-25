import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_cs.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('cs'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hu'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('sk'),
    Locale('tr'),
    Locale('uk'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @reload.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get reload;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loading;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSet;

  /// No description provided for @loadingFailed.
  ///
  /// In en, this message translates to:
  /// **'Loading failed.'**
  String get loadingFailed;

  /// No description provided for @errorTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get errorTryAgain;

  /// No description provided for @errorWithCode.
  ///
  /// In en, this message translates to:
  /// **'That didn’t work ({code}). Try again.'**
  String errorWithCode(Object code);

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @show.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get show;

  /// No description provided for @shows.
  ///
  /// In en, this message translates to:
  /// **'Shows'**
  String get shows;

  /// No description provided for @movie.
  ///
  /// In en, this message translates to:
  /// **'Movie'**
  String get movie;

  /// No description provided for @movies.
  ///
  /// In en, this message translates to:
  /// **'Movies'**
  String get movies;

  /// No description provided for @series.
  ///
  /// In en, this message translates to:
  /// **'Series'**
  String get series;

  /// No description provided for @explore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get explore;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @comments.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get comments;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacy;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @earlier.
  ///
  /// In en, this message translates to:
  /// **'Earlier'**
  String get earlier;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get justNow;

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{n}m ago'**
  String minutesAgo(Object n);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{n}h ago'**
  String hoursAgo(Object n);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{n}d ago'**
  String daysAgo(Object n);

  /// No description provided for @monthsAgo.
  ///
  /// In en, this message translates to:
  /// **'{n}mo ago'**
  String monthsAgo(Object n);

  /// No description provided for @nowShort.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get nowShort;

  /// No description provided for @minutesShort.
  ///
  /// In en, this message translates to:
  /// **'{n}m'**
  String minutesShort(Object n);

  /// No description provided for @hoursShort.
  ///
  /// In en, this message translates to:
  /// **'{n}h'**
  String hoursShort(Object n);

  /// No description provided for @daysShort.
  ///
  /// In en, this message translates to:
  /// **'{n}d'**
  String daysShort(Object n);

  /// No description provided for @showsCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} show} other{{n} shows}}'**
  String showsCount(int n);

  /// No description provided for @moviesCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} movie} other{{n} movies}}'**
  String moviesCount(int n);

  /// No description provided for @episodeN.
  ///
  /// In en, this message translates to:
  /// **'Episode {n}'**
  String episodeN(Object n);

  /// No description provided for @seasonN.
  ///
  /// In en, this message translates to:
  /// **'Season {n}'**
  String seasonN(Object n);

  /// No description provided for @seasonsCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} season} other{{n} seasons}}'**
  String seasonsCount(int n);

  /// No description provided for @watching.
  ///
  /// In en, this message translates to:
  /// **'Watching'**
  String get watching;

  /// No description provided for @planToWatch.
  ///
  /// In en, this message translates to:
  /// **'Plan to watch'**
  String get planToWatch;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @stopped.
  ///
  /// In en, this message translates to:
  /// **'Stopped'**
  String get stopped;

  /// No description provided for @notStarted.
  ///
  /// In en, this message translates to:
  /// **'Not started'**
  String get notStarted;

  /// No description provided for @watchLater.
  ///
  /// In en, this message translates to:
  /// **'Watch later'**
  String get watchLater;

  /// No description provided for @notAdded.
  ///
  /// In en, this message translates to:
  /// **'Not added'**
  String get notAdded;

  /// No description provided for @newEpisode.
  ///
  /// In en, this message translates to:
  /// **'New episode'**
  String get newEpisode;

  /// No description provided for @statusEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get statusEnded;

  /// No description provided for @statusContinuing.
  ///
  /// In en, this message translates to:
  /// **'Continuing'**
  String get statusContinuing;

  /// No description provided for @statusUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get statusUpcoming;

  /// No description provided for @statusReleased.
  ///
  /// In en, this message translates to:
  /// **'Released'**
  String get statusReleased;

  /// No description provided for @statusAnnounced.
  ///
  /// In en, this message translates to:
  /// **'Announced'**
  String get statusAnnounced;

  /// No description provided for @statusInProduction.
  ///
  /// In en, this message translates to:
  /// **'In production'**
  String get statusInProduction;

  /// No description provided for @statusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get statusCancelled;

  /// No description provided for @genreAction.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get genreAction;

  /// No description provided for @genreAdventure.
  ///
  /// In en, this message translates to:
  /// **'Adventure'**
  String get genreAdventure;

  /// No description provided for @genreAnimation.
  ///
  /// In en, this message translates to:
  /// **'Animation'**
  String get genreAnimation;

  /// No description provided for @genreAnime.
  ///
  /// In en, this message translates to:
  /// **'Anime'**
  String get genreAnime;

  /// No description provided for @genreChildren.
  ///
  /// In en, this message translates to:
  /// **'Children'**
  String get genreChildren;

  /// No description provided for @genreComedy.
  ///
  /// In en, this message translates to:
  /// **'Comedy'**
  String get genreComedy;

  /// No description provided for @genreCrime.
  ///
  /// In en, this message translates to:
  /// **'Crime'**
  String get genreCrime;

  /// No description provided for @genreDocumentary.
  ///
  /// In en, this message translates to:
  /// **'Documentary'**
  String get genreDocumentary;

  /// No description provided for @genreDrama.
  ///
  /// In en, this message translates to:
  /// **'Drama'**
  String get genreDrama;

  /// No description provided for @genreFamily.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get genreFamily;

  /// No description provided for @genreFantasy.
  ///
  /// In en, this message translates to:
  /// **'Fantasy'**
  String get genreFantasy;

  /// No description provided for @genreFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get genreFood;

  /// No description provided for @genreGameShow.
  ///
  /// In en, this message translates to:
  /// **'Game show'**
  String get genreGameShow;

  /// No description provided for @genreHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get genreHistory;

  /// No description provided for @genreHorror.
  ///
  /// In en, this message translates to:
  /// **'Horror'**
  String get genreHorror;

  /// No description provided for @genreMartialArts.
  ///
  /// In en, this message translates to:
  /// **'Martial arts'**
  String get genreMartialArts;

  /// No description provided for @genreMiniSeries.
  ///
  /// In en, this message translates to:
  /// **'Mini-series'**
  String get genreMiniSeries;

  /// No description provided for @genreMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get genreMusic;

  /// No description provided for @genreMusical.
  ///
  /// In en, this message translates to:
  /// **'Musical'**
  String get genreMusical;

  /// No description provided for @genreMystery.
  ///
  /// In en, this message translates to:
  /// **'Mystery'**
  String get genreMystery;

  /// No description provided for @genreNews.
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get genreNews;

  /// No description provided for @genrePsychological.
  ///
  /// In en, this message translates to:
  /// **'Psychological'**
  String get genrePsychological;

  /// No description provided for @genreReality.
  ///
  /// In en, this message translates to:
  /// **'Reality'**
  String get genreReality;

  /// No description provided for @genreRomance.
  ///
  /// In en, this message translates to:
  /// **'Romance'**
  String get genreRomance;

  /// No description provided for @genreSciFi.
  ///
  /// In en, this message translates to:
  /// **'Sci-Fi'**
  String get genreSciFi;

  /// No description provided for @genreSliceOfLife.
  ///
  /// In en, this message translates to:
  /// **'Slice of life'**
  String get genreSliceOfLife;

  /// No description provided for @genreSoap.
  ///
  /// In en, this message translates to:
  /// **'Soap'**
  String get genreSoap;

  /// No description provided for @genreSport.
  ///
  /// In en, this message translates to:
  /// **'Sport'**
  String get genreSport;

  /// No description provided for @genreSupernatural.
  ///
  /// In en, this message translates to:
  /// **'Supernatural'**
  String get genreSupernatural;

  /// No description provided for @genreSuspense.
  ///
  /// In en, this message translates to:
  /// **'Suspense'**
  String get genreSuspense;

  /// No description provided for @genreTalkShow.
  ///
  /// In en, this message translates to:
  /// **'Talk show'**
  String get genreTalkShow;

  /// No description provided for @genreThriller.
  ///
  /// In en, this message translates to:
  /// **'Thriller'**
  String get genreThriller;

  /// No description provided for @genreTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get genreTravel;

  /// No description provided for @genreWar.
  ///
  /// In en, this message translates to:
  /// **'War'**
  String get genreWar;

  /// No description provided for @genreWestern.
  ///
  /// In en, this message translates to:
  /// **'Western'**
  String get genreWestern;

  /// No description provided for @introTitle1a.
  ///
  /// In en, this message translates to:
  /// **'Track Smarter.'**
  String get introTitle1a;

  /// No description provided for @introTitle1b.
  ///
  /// In en, this message translates to:
  /// **'Cue What’s Next.'**
  String get introTitle1b;

  /// No description provided for @introBody1.
  ///
  /// In en, this message translates to:
  /// **'NextCue is your home base for TV shows and movies. Always know exactly which episode is up next.'**
  String get introBody1;

  /// No description provided for @introTitle2a.
  ///
  /// In en, this message translates to:
  /// **'Swipe. Watched.'**
  String get introTitle2a;

  /// No description provided for @introTitle2b.
  ///
  /// In en, this message translates to:
  /// **'Done.'**
  String get introTitle2b;

  /// No description provided for @introBody2.
  ///
  /// In en, this message translates to:
  /// **'One swipe marks an episode watched, one swipe back undoes it. Keeping up has never been this fast.'**
  String get introBody2;

  /// No description provided for @introTitle3a.
  ///
  /// In en, this message translates to:
  /// **'Can’t Pick?'**
  String get introTitle3a;

  /// No description provided for @introTitle3b.
  ///
  /// In en, this message translates to:
  /// **'Spin for It.'**
  String get introTitle3b;

  /// No description provided for @introBody3.
  ///
  /// In en, this message translates to:
  /// **'Let the Decide wheel — or a coin flip — choose tonight’s watch from your list, so you spend the evening watching, not browsing.'**
  String get introBody3;

  /// No description provided for @introTitle4a.
  ///
  /// In en, this message translates to:
  /// **'Your Shelf.'**
  String get introTitle4a;

  /// No description provided for @introTitle4b.
  ///
  /// In en, this message translates to:
  /// **'Your Stats.'**
  String get introTitle4b;

  /// No description provided for @introBody4.
  ///
  /// In en, this message translates to:
  /// **'Finished titles line up on a collector’s DVD shelf, and every episode you watch builds your personal stats and charts.'**
  String get introBody4;

  /// No description provided for @introContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get introContinue;

  /// No description provided for @introJoin.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get introJoin;

  /// No description provided for @introLegal.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you agree to our {terms} and {privacy}.'**
  String introLegal(Object terms, Object privacy);

  /// No description provided for @introTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms'**
  String get introTerms;

  /// No description provided for @introPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get introPrivacy;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'Track every show. Miss nothing.'**
  String get tagline;

  /// No description provided for @displayName.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get displayName;

  /// No description provided for @logIn.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get logIn;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @continueWithApple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get continueWithApple;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @enterEmailFirst.
  ///
  /// In en, this message translates to:
  /// **'Enter your email above, then tap again.'**
  String get enterEmailFirst;

  /// No description provided for @resetLinkSent.
  ///
  /// In en, this message translates to:
  /// **'If an account exists for {email}, a reset link is on its way.'**
  String resetLinkSent(Object email);

  /// No description provided for @haveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get haveAccount;

  /// No description provided for @noAccount.
  ///
  /// In en, this message translates to:
  /// **'Don’t have an account?'**
  String get noAccount;

  /// No description provided for @tryDemo.
  ///
  /// In en, this message translates to:
  /// **'Try the demo'**
  String get tryDemo;

  /// No description provided for @tryDemoHint.
  ///
  /// In en, this message translates to:
  /// **'Preloaded account with shows to explore'**
  String get tryDemoHint;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @ruleLength.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get ruleLength;

  /// No description provided for @ruleUpper.
  ///
  /// In en, this message translates to:
  /// **'An uppercase letter'**
  String get ruleUpper;

  /// No description provided for @ruleLower.
  ///
  /// In en, this message translates to:
  /// **'A lowercase letter'**
  String get ruleLower;

  /// No description provided for @ruleNumber.
  ///
  /// In en, this message translates to:
  /// **'A number'**
  String get ruleNumber;

  /// No description provided for @ruleNoName.
  ///
  /// In en, this message translates to:
  /// **'No part of your name or email'**
  String get ruleNoName;

  /// No description provided for @passwordNeeds.
  ///
  /// In en, this message translates to:
  /// **'Password needs: {rules}.'**
  String passwordNeeds(Object rules);

  /// No description provided for @authNeedsOnline.
  ///
  /// In en, this message translates to:
  /// **'This needs an online account.'**
  String get authNeedsOnline;

  /// No description provided for @authCancelled.
  ///
  /// In en, this message translates to:
  /// **'Sign-in cancelled.'**
  String get authCancelled;

  /// No description provided for @authInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get authInvalidEmail;

  /// No description provided for @authShortPassword.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters.'**
  String get authShortPassword;

  /// No description provided for @authEmailTaken.
  ///
  /// In en, this message translates to:
  /// **'An account with this email already exists.'**
  String get authEmailTaken;

  /// No description provided for @authNoAccount.
  ///
  /// In en, this message translates to:
  /// **'No account found for this email — register first.'**
  String get authNoAccount;

  /// No description provided for @authWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password.'**
  String get authWrongPassword;

  /// No description provided for @authNotSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Not signed in.'**
  String get authNotSignedIn;

  /// No description provided for @authGoogleFailed.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in failed. Try again.'**
  String get authGoogleFailed;

  /// No description provided for @authNotAllowedHere.
  ///
  /// In en, this message translates to:
  /// **'Sign-in is not allowed from this address.'**
  String get authNotAllowedHere;

  /// No description provided for @authWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'That password is too weak.'**
  String get authWeakPassword;

  /// No description provided for @authLinkUsed.
  ///
  /// In en, this message translates to:
  /// **'That link has expired or was already used. Ask for a new email.'**
  String get authLinkUsed;

  /// No description provided for @authLoginAgain.
  ///
  /// In en, this message translates to:
  /// **'For security, log out and log in again, then retry.'**
  String get authLoginAgain;

  /// No description provided for @authEmailSentRecently.
  ///
  /// In en, this message translates to:
  /// **'An email was sent recently. Check your inbox, or wait a minute.'**
  String get authEmailSentRecently;

  /// No description provided for @authWrongLogin.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password.'**
  String get authWrongLogin;

  /// No description provided for @authDisabled.
  ///
  /// In en, this message translates to:
  /// **'This account has been disabled.'**
  String get authDisabled;

  /// No description provided for @authTooManyTries.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Wait a moment and try again.'**
  String get authTooManyTries;

  /// No description provided for @authNoConnection.
  ///
  /// In en, this message translates to:
  /// **'No connection. Check your network and try again.'**
  String get authNoConnection;

  /// No description provided for @authMethodOff.
  ///
  /// In en, this message translates to:
  /// **'This sign-in method is not enabled for this app yet.'**
  String get authMethodOff;

  /// No description provided for @authUsePassword.
  ///
  /// In en, this message translates to:
  /// **'This email already has an account. Log in with your password.'**
  String get authUsePassword;

  /// No description provided for @authAllowPopups.
  ///
  /// In en, this message translates to:
  /// **'Allow pop-ups for this site, then try again.'**
  String get authAllowPopups;

  /// No description provided for @authEmailConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Email confirmed. Log in to continue.'**
  String get authEmailConfirmed;

  /// No description provided for @authNameLength.
  ///
  /// In en, this message translates to:
  /// **'Names are 1 to 40 characters.'**
  String get authNameLength;

  /// No description provided for @authSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Sign in again.'**
  String get authSessionExpired;

  /// No description provided for @emailNotSent.
  ///
  /// In en, this message translates to:
  /// **'Could not send the email. Try again.'**
  String get emailNotSent;

  /// No description provided for @codeNotSent.
  ///
  /// In en, this message translates to:
  /// **'Could not send the code.'**
  String get codeNotSent;

  /// No description provided for @codeNotChecked.
  ///
  /// In en, this message translates to:
  /// **'Could not check the code. Try again.'**
  String get codeNotChecked;

  /// No description provided for @codeWait.
  ///
  /// In en, this message translates to:
  /// **'Wait {seconds} seconds before asking for another code.'**
  String codeWait(Object seconds);

  /// No description provided for @codeTooManyToday.
  ///
  /// In en, this message translates to:
  /// **'Too many codes requested today. Try again tomorrow.'**
  String get codeTooManyToday;

  /// No description provided for @codeAskFirst.
  ///
  /// In en, this message translates to:
  /// **'Ask for a new code first.'**
  String get codeAskFirst;

  /// No description provided for @codeExpiredAsk.
  ///
  /// In en, this message translates to:
  /// **'That code has expired. Ask for a new one.'**
  String get codeExpiredAsk;

  /// No description provided for @codeTooManyTries.
  ///
  /// In en, this message translates to:
  /// **'Too many wrong tries. Ask for a new code.'**
  String get codeTooManyTries;

  /// No description provided for @codeWrong.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{That code isn’t right. {n} try left.} other{That code isn’t right. {n} tries left.}}'**
  String codeWrong(int n);

  /// No description provided for @verifyTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm your email'**
  String get verifyTitle;

  /// No description provided for @verifySixDigits.
  ///
  /// In en, this message translates to:
  /// **'Enter all 6 digits of the code.'**
  String get verifySixDigits;

  /// No description provided for @verifyYourAddress.
  ///
  /// In en, this message translates to:
  /// **'your address'**
  String get verifyYourAddress;

  /// No description provided for @verifyCodeResent.
  ///
  /// In en, this message translates to:
  /// **'Sent a new code to {email}.'**
  String verifyCodeResent(Object email);

  /// No description provided for @verifyLinkResent.
  ///
  /// In en, this message translates to:
  /// **'Sent a confirmation link to {email}. Open it, then tap “{button}”.'**
  String verifyLinkResent(Object email, Object button);

  /// No description provided for @verifyLinkIntro.
  ///
  /// In en, this message translates to:
  /// **'We emailed a confirmation link to {email}. Open it on this device, then come back. Check your spam folder if it isn’t there.'**
  String verifyLinkIntro(Object email);

  /// No description provided for @verifyCodeIntro.
  ///
  /// In en, this message translates to:
  /// **'We emailed a 6-digit code to {email}. Enter it below. Check your spam folder if it isn’t there.'**
  String verifyCodeIntro(Object email);

  /// No description provided for @verifyOpenedLink.
  ///
  /// In en, this message translates to:
  /// **'I’ve opened the link'**
  String get verifyOpenedLink;

  /// No description provided for @verifyNotYet.
  ///
  /// In en, this message translates to:
  /// **'Not confirmed yet. Open the link in the email first.'**
  String get verifyNotYet;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @verifySendAgainIn.
  ///
  /// In en, this message translates to:
  /// **'Send again in {seconds}s'**
  String verifySendAgainIn(Object seconds);

  /// No description provided for @verifySendAgain.
  ///
  /// In en, this message translates to:
  /// **'Send the email again'**
  String get verifySendAgain;

  /// No description provided for @verifyOtherAccount.
  ///
  /// In en, this message translates to:
  /// **'Use a different account'**
  String get verifyOtherAccount;

  /// No description provided for @watchList.
  ///
  /// In en, this message translates to:
  /// **'Watch list'**
  String get watchList;

  /// No description provided for @upcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get upcoming;

  /// No description provided for @watchlistEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your watchlist is empty!'**
  String get watchlistEmpty;

  /// No description provided for @watchlistEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Add shows you want to watch.'**
  String get watchlistEmptyHint;

  /// No description provided for @browseAllShows.
  ///
  /// In en, this message translates to:
  /// **'Browse all shows'**
  String get browseAllShows;

  /// No description provided for @browseAllMovies.
  ///
  /// In en, this message translates to:
  /// **'Browse all movies'**
  String get browseAllMovies;

  /// No description provided for @continueWatching.
  ///
  /// In en, this message translates to:
  /// **'Continue watching'**
  String get continueWatching;

  /// No description provided for @staleShows.
  ///
  /// In en, this message translates to:
  /// **'Haven’t watched for a while'**
  String get staleShows;

  /// No description provided for @allFiltered.
  ///
  /// In en, this message translates to:
  /// **'Everything is filtered out'**
  String get allFiltered;

  /// No description provided for @allFilteredHint.
  ///
  /// In en, this message translates to:
  /// **'Change the network filter in Settings > Upcoming.'**
  String get allFilteredHint;

  /// No description provided for @filterNetworks.
  ///
  /// In en, this message translates to:
  /// **'Filter networks'**
  String get filterNetworks;

  /// No description provided for @nothingUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Nothing upcoming yet!'**
  String get nothingUpcoming;

  /// No description provided for @nothingUpcomingHint.
  ///
  /// In en, this message translates to:
  /// **'Episodes of shows you track will show up here.'**
  String get nothingUpcomingHint;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get thisWeek;

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// No description provided for @scrollUpForHistory.
  ///
  /// In en, this message translates to:
  /// **'Scroll up for recently watched'**
  String get scrollUpForHistory;

  /// No description provided for @nothingAiring.
  ///
  /// In en, this message translates to:
  /// **'Nothing airing this day.'**
  String get nothingAiring;

  /// No description provided for @caughtUpCount.
  ///
  /// In en, this message translates to:
  /// **'Caught up ({n})'**
  String caughtUpCount(Object n);

  /// No description provided for @allCaughtUp.
  ///
  /// In en, this message translates to:
  /// **'All caught up'**
  String get allCaughtUp;

  /// No description provided for @unwatchedSnack.
  ///
  /// In en, this message translates to:
  /// **'{title} {episode} unwatched'**
  String unwatchedSnack(Object title, Object episode);

  /// No description provided for @watchedSnack.
  ///
  /// In en, this message translates to:
  /// **'{title} {episode} marked watched'**
  String watchedSnack(Object title, Object episode);

  /// No description provided for @latest.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get latest;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get days;

  /// No description provided for @unwatch.
  ///
  /// In en, this message translates to:
  /// **'Unwatch'**
  String get unwatch;

  /// No description provided for @upcomingMoviesEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your upcoming list is empty!'**
  String get upcomingMoviesEmpty;

  /// No description provided for @upcomingMoviesHint.
  ///
  /// In en, this message translates to:
  /// **'Add movies you want to watch.'**
  String get upcomingMoviesHint;

  /// No description provided for @watchNext.
  ///
  /// In en, this message translates to:
  /// **'Watch next'**
  String get watchNext;

  /// No description provided for @watchHistory.
  ///
  /// In en, this message translates to:
  /// **'Watch history'**
  String get watchHistory;

  /// No description provided for @historyEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing watched yet.\nEpisodes you tick off show up here so you can undo mistakes.'**
  String get historyEmpty;

  /// No description provided for @historyLast.
  ///
  /// In en, this message translates to:
  /// **'Your last {n} episodes'**
  String historyLast(Object n);

  /// No description provided for @historyAll.
  ///
  /// In en, this message translates to:
  /// **'That’s everything you’ve watched'**
  String get historyAll;

  /// No description provided for @historySeeAll.
  ///
  /// In en, this message translates to:
  /// **'See full history ({n})'**
  String historySeeAll(Object n);

  /// No description provided for @watchedAgo.
  ///
  /// In en, this message translates to:
  /// **'Watched {ago}'**
  String watchedAgo(Object ago);

  /// No description provided for @markNotWatched.
  ///
  /// In en, this message translates to:
  /// **'Mark as not watched'**
  String get markNotWatched;

  /// No description provided for @markedNotWatched.
  ///
  /// In en, this message translates to:
  /// **'Marked as not watched'**
  String get markedNotWatched;

  /// No description provided for @markEpisodeWatched.
  ///
  /// In en, this message translates to:
  /// **'Mark {episode} watched'**
  String markEpisodeWatched(Object episode);

  /// No description provided for @unwatchLast.
  ///
  /// In en, this message translates to:
  /// **'Unwatch last episode'**
  String get unwatchLast;

  /// No description provided for @markAllWatched.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Mark {n} episode watched} other{Mark all {n} episodes watched}}'**
  String markAllWatched(int n);

  /// No description provided for @clearHistoryOfTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear watched history for this title'**
  String get clearHistoryOfTitle;

  /// No description provided for @addFavourite.
  ///
  /// In en, this message translates to:
  /// **'Add to favourites'**
  String get addFavourite;

  /// No description provided for @removeFavourite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favourites'**
  String get removeFavourite;

  /// No description provided for @shelfFull.
  ///
  /// In en, this message translates to:
  /// **'Favourites shelf is full ({n}). Take one off first.'**
  String shelfFull(Object n);

  /// No description provided for @openDetails.
  ///
  /// In en, this message translates to:
  /// **'Open details'**
  String get openDetails;

  /// No description provided for @removeFromLists.
  ///
  /// In en, this message translates to:
  /// **'Remove from my lists'**
  String get removeFromLists;

  /// No description provided for @episodesOf.
  ///
  /// In en, this message translates to:
  /// **'{watched} of {total} episodes'**
  String episodesOf(Object watched, Object total);

  /// No description provided for @episodesWatchedOf.
  ///
  /// In en, this message translates to:
  /// **'{watched} of {total} episodes watched'**
  String episodesWatchedOf(Object watched, Object total);

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @removedFromLists.
  ///
  /// In en, this message translates to:
  /// **'Removed {title} from your lists'**
  String removedFromLists(Object title);

  /// No description provided for @addedToPlan.
  ///
  /// In en, this message translates to:
  /// **'Added {title} to Plan to watch'**
  String addedToPlan(Object title);

  /// No description provided for @removeShowQ.
  ///
  /// In en, this message translates to:
  /// **'Remove this show?'**
  String get removeShowQ;

  /// No description provided for @removeMovieQ.
  ///
  /// In en, this message translates to:
  /// **'Remove this movie?'**
  String get removeMovieQ;

  /// No description provided for @removeManyQ.
  ///
  /// In en, this message translates to:
  /// **'Remove {titles}?'**
  String removeManyQ(Object titles);

  /// No description provided for @removeSure.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove {titles} from your library?'**
  String removeSure(Object titles);

  /// No description provided for @removeKeepQ.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{You’ve watched {n} episode.} other{You’ve watched {n} episodes.}} Keep them in your watch history and stats, or delete them too?'**
  String removeKeepQ(int n);

  /// No description provided for @keepHistory.
  ///
  /// In en, this message translates to:
  /// **'Keep history'**
  String get keepHistory;

  /// No description provided for @deleteEpisodes.
  ///
  /// In en, this message translates to:
  /// **'Delete episodes'**
  String get deleteEpisodes;

  /// No description provided for @removedTitles.
  ///
  /// In en, this message translates to:
  /// **'Removed {titles}'**
  String removedTitles(Object titles);

  /// No description provided for @removedTitlesHistory.
  ///
  /// In en, this message translates to:
  /// **'Removed {titles} and their watched episodes'**
  String removedTitlesHistory(Object titles);

  /// No description provided for @upNext.
  ///
  /// In en, this message translates to:
  /// **'Up next'**
  String get upNext;

  /// No description provided for @episodeMarkedWatched.
  ///
  /// In en, this message translates to:
  /// **'{episode} marked watched'**
  String episodeMarkedWatched(Object episode);

  /// No description provided for @markWatched.
  ///
  /// In en, this message translates to:
  /// **'Mark watched'**
  String get markWatched;

  /// No description provided for @markedWatched.
  ///
  /// In en, this message translates to:
  /// **'Marked watched'**
  String get markedWatched;

  /// No description provided for @watchedRewind.
  ///
  /// In en, this message translates to:
  /// **'Watched. Be kind, rewind.'**
  String get watchedRewind;

  /// No description provided for @tape.
  ///
  /// In en, this message translates to:
  /// **'Tape'**
  String get tape;

  /// No description provided for @tapeHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to inspect'**
  String get tapeHint;

  /// No description provided for @tapeTurnHint.
  ///
  /// In en, this message translates to:
  /// **'Tape. Drag sideways to turn it.'**
  String get tapeTurnHint;

  /// No description provided for @tapeTurned.
  ///
  /// In en, this message translates to:
  /// **'Turned'**
  String get tapeTurned;

  /// No description provided for @tapeFront.
  ///
  /// In en, this message translates to:
  /// **'Front cover'**
  String get tapeFront;

  /// No description provided for @tapeSpine.
  ///
  /// In en, this message translates to:
  /// **'Spine'**
  String get tapeSpine;

  /// No description provided for @tapeOpenSide.
  ///
  /// In en, this message translates to:
  /// **'Open side, cassette label'**
  String get tapeOpenSide;

  /// No description provided for @tapeBack.
  ///
  /// In en, this message translates to:
  /// **'Back cover'**
  String get tapeBack;

  /// No description provided for @tapeDegrees.
  ///
  /// In en, this message translates to:
  /// **'{n} degrees'**
  String tapeDegrees(Object n);

  /// No description provided for @tapeNext.
  ///
  /// In en, this message translates to:
  /// **'next {episode}'**
  String tapeNext(Object episode);

  /// No description provided for @favourites.
  ///
  /// In en, this message translates to:
  /// **'Favourites'**
  String get favourites;

  /// No description provided for @favouritesEmpty.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on a show or movie to shelve its tape.'**
  String get favouritesEmpty;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @episodes.
  ///
  /// In en, this message translates to:
  /// **'Episodes'**
  String get episodes;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @startWatching.
  ///
  /// In en, this message translates to:
  /// **'Start watching'**
  String get startWatching;

  /// No description provided for @customize.
  ///
  /// In en, this message translates to:
  /// **'Customize'**
  String get customize;

  /// No description provided for @takeOffShelf.
  ///
  /// In en, this message translates to:
  /// **'Take off the shelf'**
  String get takeOffShelf;

  /// No description provided for @addToShelf.
  ///
  /// In en, this message translates to:
  /// **'Add to favourites shelf'**
  String get addToShelf;

  /// No description provided for @stopWatching.
  ///
  /// In en, this message translates to:
  /// **'Stop watching'**
  String get stopWatching;

  /// No description provided for @removeShow.
  ///
  /// In en, this message translates to:
  /// **'Remove show'**
  String get removeShow;

  /// No description provided for @removeMovie.
  ///
  /// In en, this message translates to:
  /// **'Remove movie'**
  String get removeMovie;

  /// No description provided for @shareTitle.
  ///
  /// In en, this message translates to:
  /// **'{title} — tracking it on NextCue'**
  String shareTitle(Object title);

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copied;

  /// No description provided for @changePoster.
  ///
  /// In en, this message translates to:
  /// **'Change poster'**
  String get changePoster;

  /// No description provided for @changeBanner.
  ///
  /// In en, this message translates to:
  /// **'Change banner'**
  String get changeBanner;

  /// No description provided for @cast.
  ///
  /// In en, this message translates to:
  /// **'Cast'**
  String get cast;

  /// No description provided for @peopleAlsoWatched.
  ///
  /// In en, this message translates to:
  /// **'People also watched'**
  String get peopleAlsoWatched;

  /// No description provided for @whereToWatch.
  ///
  /// In en, this message translates to:
  /// **'Where to watch'**
  String get whereToWatch;

  /// No description provided for @lookingUp.
  ///
  /// In en, this message translates to:
  /// **'Looking it up…'**
  String get lookingUp;

  /// No description provided for @offersFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t check right now. Try again later.'**
  String get offersFailed;

  /// No description provided for @notOnJustWatch.
  ///
  /// In en, this message translates to:
  /// **'Not listed on JustWatch for {country}'**
  String notOnJustWatch(Object country);

  /// No description provided for @dataFromJustWatch.
  ///
  /// In en, this message translates to:
  /// **'Data from JustWatch'**
  String get dataFromJustWatch;

  /// No description provided for @offerStream.
  ///
  /// In en, this message translates to:
  /// **'Stream'**
  String get offerStream;

  /// No description provided for @offerFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get offerFree;

  /// No description provided for @offerRent.
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get offerRent;

  /// No description provided for @offerBuy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get offerBuy;

  /// No description provided for @offerYours.
  ///
  /// In en, this message translates to:
  /// **'Yours'**
  String get offerYours;

  /// No description provided for @offerYourService.
  ///
  /// In en, this message translates to:
  /// **'your service'**
  String get offerYourService;

  /// No description provided for @askInterestShow.
  ///
  /// In en, this message translates to:
  /// **'What interests you most about this show?'**
  String get askInterestShow;

  /// No description provided for @askInterestMovie.
  ///
  /// In en, this message translates to:
  /// **'What interests you most about this movie?'**
  String get askInterestMovie;

  /// No description provided for @pickAny.
  ///
  /// In en, this message translates to:
  /// **'Pick any'**
  String get pickAny;

  /// No description provided for @interestCast.
  ///
  /// In en, this message translates to:
  /// **'The cast'**
  String get interestCast;

  /// No description provided for @interestPremise.
  ///
  /// In en, this message translates to:
  /// **'The premise'**
  String get interestPremise;

  /// No description provided for @interestCreators.
  ///
  /// In en, this message translates to:
  /// **'The creators'**
  String get interestCreators;

  /// No description provided for @interestNetwork.
  ///
  /// In en, this message translates to:
  /// **'The network/platform'**
  String get interestNetwork;

  /// No description provided for @interestStudio.
  ///
  /// In en, this message translates to:
  /// **'The studio'**
  String get interestStudio;

  /// No description provided for @interestFranchise.
  ///
  /// In en, this message translates to:
  /// **'The franchise or universe'**
  String get interestFranchise;

  /// No description provided for @interestReviews.
  ///
  /// In en, this message translates to:
  /// **'The reviews'**
  String get interestReviews;

  /// No description provided for @interestFriend.
  ///
  /// In en, this message translates to:
  /// **'A friend recommended it'**
  String get interestFriend;

  /// No description provided for @askRecommend.
  ///
  /// In en, this message translates to:
  /// **'Would you recommend it?'**
  String get askRecommend;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @maybe.
  ///
  /// In en, this message translates to:
  /// **'Maybe'**
  String get maybe;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @showInfo.
  ///
  /// In en, this message translates to:
  /// **'Show info'**
  String get showInfo;

  /// No description provided for @movieInfo.
  ///
  /// In en, this message translates to:
  /// **'Movie info'**
  String get movieInfo;

  /// No description provided for @addedByShow.
  ///
  /// In en, this message translates to:
  /// **'{n} people added this show'**
  String addedByShow(Object n);

  /// No description provided for @addedByMovie.
  ///
  /// In en, this message translates to:
  /// **'{n} people added this movie'**
  String addedByMovie(Object n);

  /// No description provided for @traktRating.
  ///
  /// In en, this message translates to:
  /// **'Trakt rating {rating} out of 10 from {votes} votes'**
  String traktRating(Object rating, Object votes);

  /// No description provided for @continueTracking.
  ///
  /// In en, this message translates to:
  /// **'Continue tracking'**
  String get continueTracking;

  /// No description provided for @allEpisodes.
  ///
  /// In en, this message translates to:
  /// **'All episodes'**
  String get allEpisodes;

  /// No description provided for @markedUnwatchedX.
  ///
  /// In en, this message translates to:
  /// **'{what} marked unwatched'**
  String markedUnwatchedX(Object what);

  /// No description provided for @markedWatchedX.
  ///
  /// In en, this message translates to:
  /// **'{what} marked watched'**
  String markedWatchedX(Object what);

  /// No description provided for @whereWatched.
  ///
  /// In en, this message translates to:
  /// **'Where did you watch?'**
  String get whereWatched;

  /// No description provided for @whereTheater.
  ///
  /// In en, this message translates to:
  /// **'Theater'**
  String get whereTheater;

  /// No description provided for @whereOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get whereOther;

  /// No description provided for @whereUnofficial.
  ///
  /// In en, this message translates to:
  /// **'Unofficial'**
  String get whereUnofficial;

  /// No description provided for @rateShow.
  ///
  /// In en, this message translates to:
  /// **'Rate this show'**
  String get rateShow;

  /// No description provided for @rateMovie.
  ///
  /// In en, this message translates to:
  /// **'Rate this movie'**
  String get rateMovie;

  /// No description provided for @showRating.
  ///
  /// In en, this message translates to:
  /// **'Show rating'**
  String get showRating;

  /// No description provided for @movieRating.
  ///
  /// In en, this message translates to:
  /// **'Movie rating'**
  String get movieRating;

  /// No description provided for @noArtwork.
  ///
  /// In en, this message translates to:
  /// **'No alternate artwork available.'**
  String get noArtwork;

  /// No description provided for @posterUpdated.
  ///
  /// In en, this message translates to:
  /// **'Poster updated'**
  String get posterUpdated;

  /// No description provided for @bannerUpdated.
  ///
  /// In en, this message translates to:
  /// **'Banner updated'**
  String get bannerUpdated;

  /// No description provided for @selected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get selected;

  /// No description provided for @spoilersAhead.
  ///
  /// In en, this message translates to:
  /// **'Spoilers ahead'**
  String get spoilersAhead;

  /// No description provided for @spoilersBody.
  ///
  /// In en, this message translates to:
  /// **'You haven’t marked this episode as watched yet, and the discussion talks about everything that happens in it.\n\nMark it watched first — or peek at your own risk.'**
  String get spoilersBody;

  /// No description provided for @notYet.
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get notYet;

  /// No description provided for @peekAnyway.
  ///
  /// In en, this message translates to:
  /// **'Peek anyway'**
  String get peekAnyway;

  /// No description provided for @markAsWatched.
  ///
  /// In en, this message translates to:
  /// **'Mark as watched'**
  String get markAsWatched;

  /// No description provided for @watched.
  ///
  /// In en, this message translates to:
  /// **'Watched'**
  String get watched;

  /// No description provided for @notWatched.
  ///
  /// In en, this message translates to:
  /// **'Not watched'**
  String get notWatched;

  /// No description provided for @markToRate.
  ///
  /// In en, this message translates to:
  /// **'Mark the episode as watched to rate it, react and pick your favorite.'**
  String get markToRate;

  /// No description provided for @watchedOn.
  ///
  /// In en, this message translates to:
  /// **'Watched on'**
  String get watchedOn;

  /// No description provided for @devicePhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get devicePhone;

  /// No description provided for @deviceTablet.
  ///
  /// In en, this message translates to:
  /// **'Tablet'**
  String get deviceTablet;

  /// No description provided for @deviceLaptop.
  ///
  /// In en, this message translates to:
  /// **'Laptop'**
  String get deviceLaptop;

  /// No description provided for @rateBad.
  ///
  /// In en, this message translates to:
  /// **'Bad'**
  String get rateBad;

  /// No description provided for @rateOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get rateOk;

  /// No description provided for @rateGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get rateGood;

  /// No description provided for @rateGreat.
  ///
  /// In en, this message translates to:
  /// **'Great'**
  String get rateGreat;

  /// No description provided for @rateWow.
  ///
  /// In en, this message translates to:
  /// **'Wow'**
  String get rateWow;

  /// No description provided for @rateEpisode.
  ///
  /// In en, this message translates to:
  /// **'Rate this episode'**
  String get rateEpisode;

  /// No description provided for @episodeRating.
  ///
  /// In en, this message translates to:
  /// **'Episode rating'**
  String get episodeRating;

  /// No description provided for @rating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get rating;

  /// No description provided for @notRated.
  ///
  /// In en, this message translates to:
  /// **'not rated'**
  String get notRated;

  /// No description provided for @starsOf.
  ///
  /// In en, this message translates to:
  /// **'{n} of 5 stars'**
  String starsOf(Object n);

  /// No description provided for @howFeel.
  ///
  /// In en, this message translates to:
  /// **'How did you feel?'**
  String get howFeel;

  /// No description provided for @feelShocked.
  ///
  /// In en, this message translates to:
  /// **'Shocked'**
  String get feelShocked;

  /// No description provided for @feelFrustrated.
  ///
  /// In en, this message translates to:
  /// **'Frustrated'**
  String get feelFrustrated;

  /// No description provided for @feelSad.
  ///
  /// In en, this message translates to:
  /// **'Sad'**
  String get feelSad;

  /// No description provided for @feelReflective.
  ///
  /// In en, this message translates to:
  /// **'Reflective'**
  String get feelReflective;

  /// No description provided for @feelTouched.
  ///
  /// In en, this message translates to:
  /// **'Touched'**
  String get feelTouched;

  /// No description provided for @feelAmused.
  ///
  /// In en, this message translates to:
  /// **'Amused'**
  String get feelAmused;

  /// No description provided for @feelScared.
  ///
  /// In en, this message translates to:
  /// **'Scared'**
  String get feelScared;

  /// No description provided for @feelBored.
  ///
  /// In en, this message translates to:
  /// **'Bored'**
  String get feelBored;

  /// No description provided for @feelUnderstood.
  ///
  /// In en, this message translates to:
  /// **'Understood'**
  String get feelUnderstood;

  /// No description provided for @feelThrilled.
  ///
  /// In en, this message translates to:
  /// **'Thrilled'**
  String get feelThrilled;

  /// No description provided for @feelConfused.
  ///
  /// In en, this message translates to:
  /// **'Confused'**
  String get feelConfused;

  /// No description provided for @feelTense.
  ///
  /// In en, this message translates to:
  /// **'Tense'**
  String get feelTense;

  /// No description provided for @favoriteQ.
  ///
  /// In en, this message translates to:
  /// **'Who was your favorite?'**
  String get favoriteQ;

  /// No description provided for @episodeInfo.
  ///
  /// In en, this message translates to:
  /// **'Episode info'**
  String get episodeInfo;

  /// No description provided for @noSynopsis.
  ///
  /// In en, this message translates to:
  /// **'No description yet.'**
  String get noSynopsis;

  /// No description provided for @pullForDiscussion.
  ///
  /// In en, this message translates to:
  /// **'Pull up for the discussion'**
  String get pullForDiscussion;

  /// No description provided for @discussionLocked.
  ///
  /// In en, this message translates to:
  /// **'Discussion locked'**
  String get discussionLocked;

  /// No description provided for @discussionLockedHint.
  ///
  /// In en, this message translates to:
  /// **'Finish the episode first — spoilers live here.'**
  String get discussionLockedHint;

  /// No description provided for @unlockDiscussion.
  ///
  /// In en, this message translates to:
  /// **'Unlock discussion'**
  String get unlockDiscussion;

  /// No description provided for @discussion.
  ///
  /// In en, this message translates to:
  /// **'Discussion'**
  String get discussion;

  /// No description provided for @write.
  ///
  /// In en, this message translates to:
  /// **'Write'**
  String get write;

  /// No description provided for @commentsFailed.
  ///
  /// In en, this message translates to:
  /// **'Comments couldn’t load. Try again later.'**
  String get commentsFailed;

  /// No description provided for @noEpisodeComments.
  ///
  /// In en, this message translates to:
  /// **'No comments on this episode yet.'**
  String get noEpisodeComments;

  /// No description provided for @commentMinWords.
  ///
  /// In en, this message translates to:
  /// **'Write at least 5 words.'**
  String get commentMinWords;

  /// No description provided for @commentDemo.
  ///
  /// In en, this message translates to:
  /// **'Commenting needs your own account. The demo account is for looking around.'**
  String get commentDemo;

  /// No description provided for @commentConnectTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect Trakt to join'**
  String get commentConnectTitle;

  /// No description provided for @commentConnectBody.
  ///
  /// In en, this message translates to:
  /// **'Comments, replies and likes are posted with your Trakt account. Connect it once in Settings.'**
  String get commentConnectBody;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get openSettings;

  /// No description provided for @postFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not post. Try again.'**
  String get postFailed;

  /// No description provided for @addComment.
  ///
  /// In en, this message translates to:
  /// **'Add a comment'**
  String get addComment;

  /// No description provided for @replyTo.
  ///
  /// In en, this message translates to:
  /// **'Reply to {user}'**
  String replyTo(Object user);

  /// No description provided for @commentRules.
  ///
  /// In en, this message translates to:
  /// **'Posted on Trakt in English. At least 5 words.'**
  String get commentRules;

  /// No description provided for @commentHint.
  ///
  /// In en, this message translates to:
  /// **'What did you think?'**
  String get commentHint;

  /// No description provided for @commentReview.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} word} other{{n} words}}: Trakt will post this as a review.'**
  String commentReview(int n);

  /// No description provided for @containsSpoilers.
  ///
  /// In en, this message translates to:
  /// **'Contains spoilers'**
  String get containsSpoilers;

  /// No description provided for @containsSpoilersHint.
  ///
  /// In en, this message translates to:
  /// **'Others see it hidden until they tap it.'**
  String get containsSpoilersHint;

  /// No description provided for @posting.
  ///
  /// In en, this message translates to:
  /// **'Posting…'**
  String get posting;

  /// No description provided for @post.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get post;

  /// No description provided for @fromTrakt.
  ///
  /// In en, this message translates to:
  /// **'from Trakt'**
  String get fromTrakt;

  /// No description provided for @writeComment.
  ///
  /// In en, this message translates to:
  /// **'Write a comment'**
  String get writeComment;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortBy;

  /// No description provided for @popular.
  ///
  /// In en, this message translates to:
  /// **'Popular'**
  String get popular;

  /// No description provided for @newest.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get newest;

  /// No description provided for @noComments.
  ///
  /// In en, this message translates to:
  /// **'No comments yet.'**
  String get noComments;

  /// No description provided for @spoilerTap.
  ///
  /// In en, this message translates to:
  /// **'Spoiler · tap to show'**
  String get spoilerTap;

  /// No description provided for @review.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get review;

  /// No description provided for @ratedOf.
  ///
  /// In en, this message translates to:
  /// **'rated {n}/10'**
  String ratedOf(Object n);

  /// No description provided for @like.
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get like;

  /// No description provided for @unlike.
  ///
  /// In en, this message translates to:
  /// **'Unlike'**
  String get unlike;

  /// No description provided for @reply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get reply;

  /// No description provided for @repliesFailed.
  ///
  /// In en, this message translates to:
  /// **'Replies couldn’t load.'**
  String get repliesFailed;

  /// No description provided for @repliesCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} reply} other{{n} replies}}'**
  String repliesCount(int n);

  /// No description provided for @traktUser.
  ///
  /// In en, this message translates to:
  /// **'Trakt user'**
  String get traktUser;

  /// No description provided for @feed.
  ///
  /// In en, this message translates to:
  /// **'Feed'**
  String get feed;

  /// No description provided for @discover.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get discover;

  /// No description provided for @activity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get activity;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @searchShowsMovies.
  ///
  /// In en, this message translates to:
  /// **'Search shows and movies'**
  String get searchShowsMovies;

  /// No description provided for @showsAndMovies.
  ///
  /// In en, this message translates to:
  /// **'Shows & movies'**
  String get showsAndMovies;

  /// No description provided for @users.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get users;

  /// No description provided for @groups.
  ///
  /// In en, this message translates to:
  /// **'Groups'**
  String get groups;

  /// No description provided for @keepTyping.
  ///
  /// In en, this message translates to:
  /// **'Keep typing…'**
  String get keepTyping;

  /// No description provided for @sorry.
  ///
  /// In en, this message translates to:
  /// **'We’re sorry!'**
  String get sorry;

  /// No description provided for @noMatchesFor.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t find any matches for “{query}”'**
  String noMatchesFor(Object query);

  /// No description provided for @noMatches.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get noMatches;

  /// No description provided for @trendingFallback.
  ///
  /// In en, this message translates to:
  /// **'A trending title on NextCue this week.'**
  String get trendingFallback;

  /// No description provided for @tasteProfile.
  ///
  /// In en, this message translates to:
  /// **'Your taste profile'**
  String get tasteProfile;

  /// No description provided for @tastePersonalise.
  ///
  /// In en, this message translates to:
  /// **'Personalise your picks'**
  String get tastePersonalise;

  /// No description provided for @tasteIn30s.
  ///
  /// In en, this message translates to:
  /// **'Tell us what you like in 30 seconds'**
  String get tasteIn30s;

  /// No description provided for @favouritesCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} favourite} other{{n} favourites}}'**
  String favouritesCount(int n);

  /// No description provided for @topShowsForYou.
  ///
  /// In en, this message translates to:
  /// **'Top shows for you'**
  String get topShowsForYou;

  /// No description provided for @moviesForYou.
  ///
  /// In en, this message translates to:
  /// **'Movies for you'**
  String get moviesForYou;

  /// No description provided for @mostAnticipated.
  ///
  /// In en, this message translates to:
  /// **'Most anticipated shows'**
  String get mostAnticipated;

  /// No description provided for @trendingMovies.
  ///
  /// In en, this message translates to:
  /// **'Trending movies'**
  String get trendingMovies;

  /// No description provided for @decideForMe.
  ///
  /// In en, this message translates to:
  /// **'Can’t pick? Decide for me'**
  String get decideForMe;

  /// No description provided for @decideCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Spin for your {n} show} other{Spin for one of your {n} shows}}'**
  String decideCount(int n);

  /// No description provided for @decideNeedsTwo.
  ///
  /// In en, this message translates to:
  /// **'Add at least 2 shows to your watch list'**
  String get decideNeedsTwo;

  /// No description provided for @watchedByCount.
  ///
  /// In en, this message translates to:
  /// **'Watched by {n} people'**
  String watchedByCount(Object n);

  /// No description provided for @browse.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get browse;

  /// No description provided for @tvShows.
  ///
  /// In en, this message translates to:
  /// **'TV Shows'**
  String get tvShows;

  /// No description provided for @browseFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load titles.'**
  String get browseFailed;

  /// No description provided for @browseEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing to browse right now.'**
  String get browseEmpty;

  /// No description provided for @decide.
  ///
  /// In en, this message translates to:
  /// **'Decide'**
  String get decide;

  /// No description provided for @decideEmpty.
  ///
  /// In en, this message translates to:
  /// **'Add at least 2 shows to your\nwatch list to decide.'**
  String get decideEmpty;

  /// No description provided for @flipAgain.
  ///
  /// In en, this message translates to:
  /// **'Flip again'**
  String get flipAgain;

  /// No description provided for @spinAgain.
  ///
  /// In en, this message translates to:
  /// **'Spin again'**
  String get spinAgain;

  /// No description provided for @rollAgain.
  ///
  /// In en, this message translates to:
  /// **'Roll again'**
  String get rollAgain;

  /// No description provided for @pickIs.
  ///
  /// In en, this message translates to:
  /// **'And the pick is…'**
  String get pickIs;

  /// No description provided for @spinning.
  ///
  /// In en, this message translates to:
  /// **'Spinning…'**
  String get spinning;

  /// No description provided for @flickWheel.
  ///
  /// In en, this message translates to:
  /// **'Flick the wheel or tap Spin'**
  String get flickWheel;

  /// No description provided for @spin.
  ///
  /// In en, this message translates to:
  /// **'Spin'**
  String get spin;

  /// No description provided for @showsInDrum.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} show in the drum} other{{n} shows in the drum}}'**
  String showsInDrum(int n);

  /// No description provided for @rolling.
  ///
  /// In en, this message translates to:
  /// **'Rolling…'**
  String get rolling;

  /// No description provided for @roll.
  ///
  /// In en, this message translates to:
  /// **'Roll'**
  String get roll;

  /// No description provided for @flipping.
  ///
  /// In en, this message translates to:
  /// **'Flipping…'**
  String get flipping;

  /// No description provided for @flip.
  ///
  /// In en, this message translates to:
  /// **'Flip'**
  String get flip;

  /// No description provided for @tonightWatching.
  ///
  /// In en, this message translates to:
  /// **'Tonight you’re watching'**
  String get tonightWatching;

  /// No description provided for @collection.
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get collection;

  /// No description provided for @noTapes.
  ///
  /// In en, this message translates to:
  /// **'No tapes yet'**
  String get noTapes;

  /// No description provided for @noTapesHint.
  ///
  /// In en, this message translates to:
  /// **'Track shows and movies to fill your shelves.'**
  String get noTapesHint;

  /// No description provided for @tapesCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} tape} other{{n} tapes}}'**
  String tapesCount(int n);

  /// No description provided for @shelfRange.
  ///
  /// In en, this message translates to:
  /// **'{from}–{to} of {total}'**
  String shelfRange(Object from, Object to, Object total);

  /// No description provided for @selectedCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} selected} other{{n} selected}}'**
  String selectedCount(int n);

  /// No description provided for @clearSelection.
  ///
  /// In en, this message translates to:
  /// **'Clear selection'**
  String get clearSelection;

  /// No description provided for @listView.
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get listView;

  /// No description provided for @tileView.
  ///
  /// In en, this message translates to:
  /// **'Tile view'**
  String get tileView;

  /// No description provided for @noShowsYet.
  ///
  /// In en, this message translates to:
  /// **'No shows yet'**
  String get noShowsYet;

  /// No description provided for @noMoviesYet.
  ///
  /// In en, this message translates to:
  /// **'No movies yet'**
  String get noMoviesYet;

  /// No description provided for @addShowsHint.
  ///
  /// In en, this message translates to:
  /// **'Add shows from Explore and they show up here.'**
  String get addShowsHint;

  /// No description provided for @addMoviesHint.
  ///
  /// In en, this message translates to:
  /// **'Add movies from Explore and they show up here.'**
  String get addMoviesHint;

  /// No description provided for @removeTitles.
  ///
  /// In en, this message translates to:
  /// **'Remove {titles}'**
  String removeTitles(Object titles);

  /// No description provided for @selectForRemoval.
  ///
  /// In en, this message translates to:
  /// **'Select for removal'**
  String get selectForRemoval;

  /// No description provided for @watchedCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} watched} other{{n} watched}}'**
  String watchedCount(int n);

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @showMyPicks.
  ///
  /// In en, this message translates to:
  /// **'Show my picks'**
  String get showMyPicks;

  /// No description provided for @quizGenresTitle.
  ///
  /// In en, this message translates to:
  /// **'What do you like to watch?'**
  String get quizGenresTitle;

  /// No description provided for @quizGenresHint.
  ///
  /// In en, this message translates to:
  /// **'Pick as many as you like. It shapes what NextCue recommends.'**
  String get quizGenresHint;

  /// No description provided for @quizPlenty.
  ///
  /// In en, this message translates to:
  /// **'That’s plenty. We’ve got a feel for your taste.'**
  String get quizPlenty;

  /// No description provided for @quizTap.
  ///
  /// In en, this message translates to:
  /// **'Tap a title and we’ll suggest a few like it.'**
  String get quizTap;

  /// No description provided for @quizProgress.
  ///
  /// In en, this message translates to:
  /// **'Taste profile {percent}%. Keep going or finish any time.'**
  String quizProgress(Object percent);

  /// No description provided for @quizTitlesTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a few you love'**
  String get quizTitlesTitle;

  /// No description provided for @quizTitlesHint.
  ///
  /// In en, this message translates to:
  /// **'Tap shows and movies you enjoyed.'**
  String get quizTitlesHint;

  /// No description provided for @quizThreeBest.
  ///
  /// In en, this message translates to:
  /// **'Three or more works best.'**
  String get quizThreeBest;

  /// No description provided for @quizPicked.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} picked.} other{{n} picked.}}'**
  String quizPicked(int n);

  /// No description provided for @likeTitle.
  ///
  /// In en, this message translates to:
  /// **'Like {title}'**
  String likeTitle(Object title);

  /// No description provided for @tasteIntro.
  ///
  /// In en, this message translates to:
  /// **'NextCue learns from what you love, rate and watch. Fine-tune it here; Explore’s “for you” rails update right away.'**
  String get tasteIntro;

  /// No description provided for @tasteWeThink.
  ///
  /// In en, this message translates to:
  /// **'What we think you like'**
  String get tasteWeThink;

  /// No description provided for @tasteGenres.
  ///
  /// In en, this message translates to:
  /// **'Your genres'**
  String get tasteGenres;

  /// No description provided for @tasteLoved.
  ///
  /// In en, this message translates to:
  /// **'Titles you love'**
  String get tasteLoved;

  /// No description provided for @tasteLovedEmpty.
  ///
  /// In en, this message translates to:
  /// **'Add titles you love and we’ll find more like them.'**
  String get tasteLovedEmpty;

  /// No description provided for @tasteNotForYou.
  ///
  /// In en, this message translates to:
  /// **'Not for you'**
  String get tasteNotForYou;

  /// No description provided for @tasteNotForYouEmpty.
  ///
  /// In en, this message translates to:
  /// **'Titles here, and ones like them, are shown less.'**
  String get tasteNotForYouEmpty;

  /// No description provided for @tasteAlso.
  ///
  /// In en, this message translates to:
  /// **'Also learning from'**
  String get tasteAlso;

  /// No description provided for @tasteSourceRated.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} title you rated 8 or more} other{{n} titles you rated 8 or more}}'**
  String tasteSourceRated(int n);

  /// No description provided for @tasteSourceWatched.
  ///
  /// In en, this message translates to:
  /// **'The shows you watch most'**
  String get tasteSourceWatched;

  /// No description provided for @tasteSourceTrakt.
  ///
  /// In en, this message translates to:
  /// **'Trakt’s personal suggestions, when Trakt is connected'**
  String get tasteSourceTrakt;

  /// No description provided for @tasteStart.
  ///
  /// In en, this message translates to:
  /// **'Pick some genres or titles below to get started.'**
  String get tasteStart;

  /// No description provided for @tasteLess.
  ///
  /// In en, this message translates to:
  /// **'Less into: {genres}'**
  String tasteLess(Object genres);

  /// No description provided for @removeTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove {title}'**
  String removeTitle(Object title);

  /// No description provided for @tasteAddLoved.
  ///
  /// In en, this message translates to:
  /// **'A show or movie you love'**
  String get tasteAddLoved;

  /// No description provided for @tasteAddNot.
  ///
  /// In en, this message translates to:
  /// **'A show or movie that’s not for you'**
  String get tasteAddNot;

  /// No description provided for @guest.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get guest;

  /// No description provided for @tvTime.
  ///
  /// In en, this message translates to:
  /// **'TV time'**
  String get tvTime;

  /// No description provided for @episodesWatched.
  ///
  /// In en, this message translates to:
  /// **'Episodes watched'**
  String get episodesWatched;

  /// No description provided for @movieTime.
  ///
  /// In en, this message translates to:
  /// **'Movie time'**
  String get movieTime;

  /// No description provided for @moviesWatched.
  ///
  /// In en, this message translates to:
  /// **'Movies watched'**
  String get moviesWatched;

  /// No description provided for @favouritesShelf.
  ///
  /// In en, this message translates to:
  /// **'Favourites shelf'**
  String get favouritesShelf;

  /// No description provided for @stats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get stats;

  /// No description provided for @trackShowsHint.
  ///
  /// In en, this message translates to:
  /// **'Track shows to see them here'**
  String get trackShowsHint;

  /// No description provided for @trackMoviesHint.
  ///
  /// In en, this message translates to:
  /// **'Track movies to see them here'**
  String get trackMoviesHint;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @inviteText.
  ///
  /// In en, this message translates to:
  /// **'Track shows with me on NextCue!'**
  String get inviteText;

  /// No description provided for @inviteCopied.
  ///
  /// In en, this message translates to:
  /// **'Invite copied to clipboard'**
  String get inviteCopied;

  /// No description provided for @helpCenter.
  ///
  /// In en, this message translates to:
  /// **'Help center'**
  String get helpCenter;

  /// No description provided for @helpText.
  ///
  /// In en, this message translates to:
  /// **'• Tap the check next to an episode to mark it watched.\n• Long-press any show or movie for quick actions.\n• Pull down on your watch list to see (and undo) your watch history.\n• Use the + button anywhere in Explore to add a title to Plan to watch.'**
  String get helpText;

  /// No description provided for @helpCredit.
  ///
  /// In en, this message translates to:
  /// **'Metadata provided by TheTVDB.'**
  String get helpCredit;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get gotIt;

  /// No description provided for @following.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get following;

  /// No description provided for @followers.
  ///
  /// In en, this message translates to:
  /// **'Followers'**
  String get followers;

  /// No description provided for @months.
  ///
  /// In en, this message translates to:
  /// **'Months'**
  String get months;

  /// No description provided for @daysAmount.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get daysAmount;

  /// No description provided for @hours.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get hours;

  /// No description provided for @searchFollowing.
  ///
  /// In en, this message translates to:
  /// **'Search following'**
  String get searchFollowing;

  /// No description provided for @peopleYouFollow.
  ///
  /// In en, this message translates to:
  /// **'People you follow'**
  String get peopleYouFollow;

  /// No description provided for @followsYou.
  ///
  /// In en, this message translates to:
  /// **'Follows you'**
  String get followsYou;

  /// No description provided for @follow.
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get follow;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @nonBinary.
  ///
  /// In en, this message translates to:
  /// **'Non-binary'**
  String get nonBinary;

  /// No description provided for @otherGender.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get otherGender;

  /// No description provided for @preferNotToSay.
  ///
  /// In en, this message translates to:
  /// **'Prefer not to say'**
  String get preferNotToSay;

  /// No description provided for @birthYear.
  ///
  /// In en, this message translates to:
  /// **'Birth year'**
  String get birthYear;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @personalInfo.
  ///
  /// In en, this message translates to:
  /// **'Personal information'**
  String get personalInfo;

  /// No description provided for @onlyYouSee.
  ///
  /// In en, this message translates to:
  /// **'Only you see these.'**
  String get onlyYouSee;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get saving;

  /// No description provided for @removing.
  ///
  /// In en, this message translates to:
  /// **'Removing…'**
  String get removing;

  /// No description provided for @coverUpdated.
  ///
  /// In en, this message translates to:
  /// **'Cover updated'**
  String get coverUpdated;

  /// No description provided for @demoReadOnly.
  ///
  /// In en, this message translates to:
  /// **'The demo profile can’t be edited.'**
  String get demoReadOnly;

  /// No description provided for @demoReadOnlyHint.
  ///
  /// In en, this message translates to:
  /// **'Create a free account to set your own picture and cover.'**
  String get demoReadOnlyHint;

  /// No description provided for @coverPhoto.
  ///
  /// In en, this message translates to:
  /// **'Cover photo'**
  String get coverPhoto;

  /// No description provided for @coverSet.
  ///
  /// In en, this message translates to:
  /// **'Artwork from one of your titles'**
  String get coverSet;

  /// No description provided for @coverHint.
  ///
  /// In en, this message translates to:
  /// **'Pick artwork from your shows and movies'**
  String get coverHint;

  /// No description provided for @searchCountries.
  ///
  /// In en, this message translates to:
  /// **'Search countries'**
  String get searchCountries;

  /// No description provided for @chooseTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a title'**
  String get chooseTitle;

  /// No description provided for @coverNeedsTitles.
  ///
  /// In en, this message translates to:
  /// **'Add shows or movies first: covers come from their artwork.'**
  String get coverNeedsTitles;

  /// No description provided for @noTvdbArtwork.
  ///
  /// In en, this message translates to:
  /// **'TVDB has no artwork for this title yet.'**
  String get noTvdbArtwork;

  /// No description provided for @artworkN.
  ///
  /// In en, this message translates to:
  /// **'Artwork {n}'**
  String artworkN(Object n);

  /// No description provided for @profilePhoto.
  ///
  /// In en, this message translates to:
  /// **'Profile photo'**
  String get profilePhoto;

  /// No description provided for @yourPhoto.
  ///
  /// In en, this message translates to:
  /// **'Your photo'**
  String get yourPhoto;

  /// No description provided for @changePicture.
  ///
  /// In en, this message translates to:
  /// **'Change profile picture'**
  String get changePicture;

  /// No description provided for @photoHintWeb.
  ///
  /// In en, this message translates to:
  /// **'Choose a file, drag one in or paste it (Ctrl+V)'**
  String get photoHintWeb;

  /// No description provided for @photoHintPhone.
  ///
  /// In en, this message translates to:
  /// **'Choose from your photos'**
  String get photoHintPhone;

  /// No description provided for @pictureUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile picture updated'**
  String get pictureUpdated;

  /// No description provided for @photosFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open your photos.'**
  String get photosFailed;

  /// No description provided for @checkingPicture.
  ///
  /// In en, this message translates to:
  /// **'Checking your picture…'**
  String get checkingPicture;

  /// No description provided for @pictureRules.
  ///
  /// In en, this message translates to:
  /// **'Any picture of your choice works: you, your pet, a character, a poster. Not allowed: nudity, sexual or graphic content, self-harm, hate and extremist symbols.'**
  String get pictureRules;

  /// No description provided for @pictureChecked.
  ///
  /// In en, this message translates to:
  /// **'Every picture is checked automatically by Cloudflare before it appears. Cloudflare doesn’t keep it.'**
  String get pictureChecked;

  /// No description provided for @pictureRefused.
  ///
  /// In en, this message translates to:
  /// **'Picture not accepted'**
  String get pictureRefused;

  /// No description provided for @pictureRefusedNotice.
  ///
  /// In en, this message translates to:
  /// **'The automatic check isn’t perfect. If you think it got this wrong, a person can take a look.'**
  String get pictureRefusedNotice;

  /// No description provided for @askForReview.
  ///
  /// In en, this message translates to:
  /// **'Ask for a manual review'**
  String get askForReview;

  /// No description provided for @sendingForReview.
  ///
  /// In en, this message translates to:
  /// **'Sending for review…'**
  String get sendingForReview;

  /// No description provided for @sentForReview.
  ///
  /// In en, this message translates to:
  /// **'Sent for review'**
  String get sentForReview;

  /// No description provided for @sentForReviewBody.
  ///
  /// In en, this message translates to:
  /// **'Sent for review. If it’s approved, it becomes your profile picture; you’ll see the outcome under Profile photo.'**
  String get sentForReviewBody;

  /// No description provided for @reviewPending.
  ///
  /// In en, this message translates to:
  /// **'Your last picture is waiting for a manual review.'**
  String get reviewPending;

  /// No description provided for @reviewRejected.
  ///
  /// In en, this message translates to:
  /// **'Your picture was reviewed by a person and not approved.'**
  String get reviewRejected;

  /// No description provided for @dropPicture.
  ///
  /// In en, this message translates to:
  /// **'Drop a picture here\nor paste it with Ctrl+V'**
  String get dropPicture;

  /// No description provided for @noFilePicker.
  ///
  /// In en, this message translates to:
  /// **'This browser can’t open a file picker. Drag a picture here or paste one with Ctrl+V.'**
  String get noFilePicker;

  /// No description provided for @chooseAnother.
  ///
  /// In en, this message translates to:
  /// **'Choose another'**
  String get chooseAnother;

  /// No description provided for @chooseFile.
  ///
  /// In en, this message translates to:
  /// **'Choose a file'**
  String get chooseFile;

  /// No description provided for @refusedSexual.
  ///
  /// In en, this message translates to:
  /// **'This picture looks too revealing or sexual.'**
  String get refusedSexual;

  /// No description provided for @refusedGore.
  ///
  /// In en, this message translates to:
  /// **'This picture looks graphic or gory.'**
  String get refusedGore;

  /// No description provided for @refusedHate.
  ///
  /// In en, this message translates to:
  /// **'This picture looks like it shows an extremist symbol.'**
  String get refusedHate;

  /// No description provided for @refusedOther.
  ///
  /// In en, this message translates to:
  /// **'This picture can’t be used as a profile photo.'**
  String get refusedOther;

  /// No description provided for @pictureUnreadable.
  ///
  /// In en, this message translates to:
  /// **'That file isn’t a picture we can read.'**
  String get pictureUnreadable;

  /// No description provided for @pictureTooLarge.
  ///
  /// In en, this message translates to:
  /// **'That picture is too large.'**
  String get pictureTooLarge;

  /// No description provided for @pictureTooMany.
  ///
  /// In en, this message translates to:
  /// **'Too many new pictures. Try again tomorrow.'**
  String get pictureTooMany;

  /// No description provided for @pictureCheckDown.
  ///
  /// In en, this message translates to:
  /// **'Pictures can’t be checked right now. Try again later.'**
  String get pictureCheckDown;

  /// No description provided for @pictureGone.
  ///
  /// In en, this message translates to:
  /// **'That picture is no longer available. Upload it again.'**
  String get pictureGone;

  /// No description provided for @profileNeedsOnline.
  ///
  /// In en, this message translates to:
  /// **'Profile editing needs an online account.'**
  String get profileNeedsOnline;

  /// No description provided for @nextCueUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Could not reach NextCue. Check your connection.'**
  String get nextCueUnreachable;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @app.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get app;

  /// No description provided for @identification.
  ///
  /// In en, this message translates to:
  /// **'Identification'**
  String get identification;

  /// No description provided for @userId.
  ///
  /// In en, this message translates to:
  /// **'User ID'**
  String get userId;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePassword;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get currentPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @passwordChanged.
  ///
  /// In en, this message translates to:
  /// **'Password changed'**
  String get passwordChanged;

  /// No description provided for @connectedApps.
  ///
  /// In en, this message translates to:
  /// **'Connected apps'**
  String get connectedApps;

  /// No description provided for @traktDemo.
  ///
  /// In en, this message translates to:
  /// **'Trakt isn’t available on the demo account. Create your own account to connect it.'**
  String get traktDemo;

  /// No description provided for @importFromApps.
  ///
  /// In en, this message translates to:
  /// **'Import from other apps'**
  String get importFromApps;

  /// No description provided for @importFromAppsHint.
  ///
  /// In en, this message translates to:
  /// **'Bring your history from TV Time, Letterboxd, IMDb and more, through Trakt'**
  String get importFromAppsHint;

  /// No description provided for @traktOff.
  ///
  /// In en, this message translates to:
  /// **'Trakt is not set up in this build.'**
  String get traktOff;

  /// No description provided for @streamingServices.
  ///
  /// In en, this message translates to:
  /// **'Streaming services'**
  String get streamingServices;

  /// No description provided for @myServices.
  ///
  /// In en, this message translates to:
  /// **'My services'**
  String get myServices;

  /// No description provided for @pickServices.
  ///
  /// In en, this message translates to:
  /// **'Pick the services you have'**
  String get pickServices;

  /// No description provided for @readPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Read Privacy & Legal'**
  String get readPrivacy;

  /// No description provided for @privateProfile.
  ///
  /// In en, this message translates to:
  /// **'Set profile to private'**
  String get privateProfile;

  /// No description provided for @privateProfileHint.
  ///
  /// In en, this message translates to:
  /// **'If your profile is private, you must approve follow requests. Only followers can see your activity.'**
  String get privateProfileHint;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountQ.
  ///
  /// In en, this message translates to:
  /// **'Delete account?'**
  String get deleteAccountQ;

  /// No description provided for @deleteAccountBody.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your account, watch history, lists and ratings, on every device. It cannot be undone.'**
  String get deleteAccountBody;

  /// No description provided for @passwordToConfirm.
  ///
  /// In en, this message translates to:
  /// **'Password to confirm'**
  String get passwordToConfirm;

  /// No description provided for @deleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the account. Try again.'**
  String get deleteFailed;

  /// No description provided for @deleteForever.
  ///
  /// In en, this message translates to:
  /// **'Delete forever'**
  String get deleteForever;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageDevice.
  ///
  /// In en, this message translates to:
  /// **'Same as this device'**
  String get languageDevice;

  /// No description provided for @languageHint.
  ///
  /// In en, this message translates to:
  /// **'Titles stay in English. Descriptions use your language when TheTVDB has them.'**
  String get languageHint;

  /// No description provided for @commentLanguages.
  ///
  /// In en, this message translates to:
  /// **'Select comment languages'**
  String get commentLanguages;

  /// No description provided for @commentLanguagesHint.
  ///
  /// In en, this message translates to:
  /// **'By default, comments are displayed in English and your device language'**
  String get commentLanguagesHint;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'Automatically sync app with device setting'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light mode'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get themeDark;

  /// No description provided for @accentColour.
  ///
  /// In en, this message translates to:
  /// **'Accent colour'**
  String get accentColour;

  /// No description provided for @purple.
  ///
  /// In en, this message translates to:
  /// **'Purple'**
  String get purple;

  /// No description provided for @red.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get red;

  /// No description provided for @blue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get blue;

  /// No description provided for @green.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get green;

  /// No description provided for @yellow.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get yellow;

  /// No description provided for @orange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get orange;

  /// No description provided for @pink.
  ///
  /// In en, this message translates to:
  /// **'Pink'**
  String get pink;

  /// No description provided for @teal.
  ///
  /// In en, this message translates to:
  /// **'Teal'**
  String get teal;

  /// No description provided for @recommendations.
  ///
  /// In en, this message translates to:
  /// **'Recommendations'**
  String get recommendations;

  /// No description provided for @manageDisliked.
  ///
  /// In en, this message translates to:
  /// **'Manage disliked shows and movies'**
  String get manageDisliked;

  /// No description provided for @clearCache.
  ///
  /// In en, this message translates to:
  /// **'Clear cache'**
  String get clearCache;

  /// No description provided for @cacheCleared.
  ///
  /// In en, this message translates to:
  /// **'Cache cleared'**
  String get cacheCleared;

  /// No description provided for @tvDataCredit.
  ///
  /// In en, this message translates to:
  /// **'TV data from TheTVDB'**
  String get tvDataCredit;

  /// No description provided for @episodesToDisplay.
  ///
  /// In en, this message translates to:
  /// **'Episodes to display'**
  String get episodesToDisplay;

  /// No description provided for @showingAllNetworks.
  ///
  /// In en, this message translates to:
  /// **'Showing every network'**
  String get showingAllNetworks;

  /// No description provided for @hidingNetworks.
  ///
  /// In en, this message translates to:
  /// **'Hiding {networks}'**
  String hidingNetworks(Object networks);

  /// No description provided for @hideWatched.
  ///
  /// In en, this message translates to:
  /// **'Hide watched episodes'**
  String get hideWatched;

  /// No description provided for @hideWatchedHint.
  ///
  /// In en, this message translates to:
  /// **'Episodes you already marked as watched leave Upcoming'**
  String get hideWatchedHint;

  /// No description provided for @notAvailableYet.
  ///
  /// In en, this message translates to:
  /// **'Not available yet — coming in an update'**
  String get notAvailableYet;

  /// No description provided for @showAll.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get showAll;

  /// No description provided for @noNetworks.
  ///
  /// In en, this message translates to:
  /// **'No networks yet. Track some shows and their networks appear here.'**
  String get noNetworks;

  /// No description provided for @networksHint.
  ///
  /// In en, this message translates to:
  /// **'Switch off a network to hide its episodes from Upcoming.'**
  String get networksHint;

  /// No description provided for @networkNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing upcoming'**
  String get networkNothing;

  /// No description provided for @upcomingEpisodes.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} upcoming episode} other{{n} upcoming episodes}}'**
  String upcomingEpisodes(int n);

  /// No description provided for @servicesFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load services. Tap to retry.'**
  String get servicesFailed;

  /// No description provided for @servicesIntro.
  ///
  /// In en, this message translates to:
  /// **'Pick the services you pay for or use. Where to watch shows them first. Services in {country}.'**
  String servicesIntro(Object country);

  /// No description provided for @notConnected.
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get notConnected;

  /// No description provided for @traktPerkSync.
  ///
  /// In en, this message translates to:
  /// **'Two-way sync of history, ratings and watchlist'**
  String get traktPerkSync;

  /// No description provided for @traktPerkDevices.
  ///
  /// In en, this message translates to:
  /// **'Connect once, works on all your devices'**
  String get traktPerkDevices;

  /// No description provided for @traktPerkComments.
  ///
  /// In en, this message translates to:
  /// **'Read and write comments on every title'**
  String get traktPerkComments;

  /// No description provided for @traktPerkTaste.
  ///
  /// In en, this message translates to:
  /// **'Better recommendations from your taste'**
  String get traktPerkTaste;

  /// No description provided for @connectTrakt.
  ///
  /// In en, this message translates to:
  /// **'Connect with Trakt'**
  String get connectTrakt;

  /// No description provided for @traktConnected.
  ///
  /// In en, this message translates to:
  /// **'Trakt connected.'**
  String get traktConnected;

  /// No description provided for @traktConnectedAs.
  ///
  /// In en, this message translates to:
  /// **'Connected as {name}'**
  String traktConnectedAs(Object name);

  /// No description provided for @traktYourAccount.
  ///
  /// In en, this message translates to:
  /// **'your Trakt account'**
  String get traktYourAccount;

  /// No description provided for @syncingNow.
  ///
  /// In en, this message translates to:
  /// **'Syncing now…'**
  String get syncingNow;

  /// No description provided for @notSyncedYet.
  ///
  /// In en, this message translates to:
  /// **'Not synced yet'**
  String get notSyncedYet;

  /// No description provided for @syncedAgo.
  ///
  /// In en, this message translates to:
  /// **'Synced {ago}'**
  String syncedAgo(Object ago);

  /// No description provided for @syncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get syncNow;

  /// No description provided for @changesWaiting.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} change waiting to send} other{{n} changes waiting to send}}'**
  String changesWaiting(int n);

  /// No description provided for @autoSync.
  ///
  /// In en, this message translates to:
  /// **'Auto-sync'**
  String get autoSync;

  /// No description provided for @autoSyncOn.
  ///
  /// In en, this message translates to:
  /// **'Changes sync within seconds and Trakt is checked when you open the app and every 15 minutes'**
  String get autoSyncOn;

  /// No description provided for @autoSyncOff.
  ///
  /// In en, this message translates to:
  /// **'Nothing syncs until you tap Sync now'**
  String get autoSyncOff;

  /// No description provided for @whatToSync.
  ///
  /// In en, this message translates to:
  /// **'What to sync'**
  String get whatToSync;

  /// No description provided for @syncHistory.
  ///
  /// In en, this message translates to:
  /// **'Episodes and movies you watched'**
  String get syncHistory;

  /// No description provided for @ratings.
  ///
  /// In en, this message translates to:
  /// **'Ratings'**
  String get ratings;

  /// No description provided for @syncRatings.
  ///
  /// In en, this message translates to:
  /// **'Your star ratings (1-10 on Trakt)'**
  String get syncRatings;

  /// No description provided for @watchlist.
  ///
  /// In en, this message translates to:
  /// **'Watchlist'**
  String get watchlist;

  /// No description provided for @syncWatchlist.
  ///
  /// In en, this message translates to:
  /// **'Shows and movies to watch later'**
  String get syncWatchlist;

  /// No description provided for @stoppedShows.
  ///
  /// In en, this message translates to:
  /// **'Stopped shows'**
  String get stoppedShows;

  /// No description provided for @syncStopped.
  ///
  /// In en, this message translates to:
  /// **'Shown as “dropped” on Trakt'**
  String get syncStopped;

  /// No description provided for @syncFavourites.
  ///
  /// In en, this message translates to:
  /// **'Your favorites on Trakt'**
  String get syncFavourites;

  /// No description provided for @disconnectTrakt.
  ///
  /// In en, this message translates to:
  /// **'Disconnect Trakt'**
  String get disconnectTrakt;

  /// No description provided for @disconnectTraktQ.
  ///
  /// In en, this message translates to:
  /// **'Disconnect Trakt?'**
  String get disconnectTraktQ;

  /// No description provided for @disconnectTraktBody.
  ///
  /// In en, this message translates to:
  /// **'NextCue stops using your Trakt account on all your devices. Your history on Trakt stays there.'**
  String get disconnectTraktBody;

  /// No description provided for @disconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get disconnect;

  /// No description provided for @traktDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Trakt disconnected.'**
  String get traktDisconnected;

  /// No description provided for @traktLimitTitle.
  ///
  /// In en, this message translates to:
  /// **'Trakt app limit reached'**
  String get traktLimitTitle;

  /// No description provided for @traktLimitBody.
  ///
  /// In en, this message translates to:
  /// **'Your Trakt account already has the most connected apps a free account allows, so Trakt didn’t let NextCue connect.'**
  String get traktLimitBody;

  /// No description provided for @traktLimitYouCan.
  ///
  /// In en, this message translates to:
  /// **'To connect NextCue, you can:'**
  String get traktLimitYouCan;

  /// No description provided for @traktLimitDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect an app you no longer use on trakt.tv, then tap Connect with Trakt again.'**
  String get traktLimitDisconnect;

  /// No description provided for @traktLimitVip.
  ///
  /// In en, this message translates to:
  /// **'Or get Trakt VIP, which lets you connect more apps.'**
  String get traktLimitVip;

  /// No description provided for @manageApps.
  ///
  /// In en, this message translates to:
  /// **'Manage connected apps'**
  String get manageApps;

  /// No description provided for @learnVip.
  ///
  /// In en, this message translates to:
  /// **'Learn about Trakt VIP'**
  String get learnVip;

  /// No description provided for @traktSupport.
  ///
  /// In en, this message translates to:
  /// **'Want NextCue to work without this limit? Supporting NextCue helps us pay for Trakt’s paid API, which lifts it for everyone. Thank you for your support and understanding!'**
  String get traktSupport;

  /// No description provided for @traktCodeExpired.
  ///
  /// In en, this message translates to:
  /// **'The code expired. Try again.'**
  String get traktCodeExpired;

  /// No description provided for @traktDenied.
  ///
  /// In en, this message translates to:
  /// **'Access was denied on Trakt.'**
  String get traktDenied;

  /// No description provided for @traktConnectTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect Trakt'**
  String get traktConnectTitle;

  /// No description provided for @traktOpenAndEnter.
  ///
  /// In en, this message translates to:
  /// **'Open {url} and enter this code:'**
  String traktOpenAndEnter(Object url);

  /// No description provided for @traktWindowCloses.
  ///
  /// In en, this message translates to:
  /// **'This window closes once you approve.'**
  String get traktWindowCloses;

  /// No description provided for @traktCopyAndOpen.
  ///
  /// In en, this message translates to:
  /// **'Copy code and open Trakt'**
  String get traktCopyAndOpen;

  /// No description provided for @traktFailed.
  ///
  /// In en, this message translates to:
  /// **'Trakt sign-in failed.'**
  String get traktFailed;

  /// No description provided for @traktCancelled.
  ///
  /// In en, this message translates to:
  /// **'Trakt sign-in was cancelled.'**
  String get traktCancelled;

  /// No description provided for @traktMismatch.
  ///
  /// In en, this message translates to:
  /// **'The Trakt sign-in did not match. Try again.'**
  String get traktMismatch;

  /// No description provided for @traktNotSetUp.
  ///
  /// In en, this message translates to:
  /// **'Trakt is not set up.'**
  String get traktNotSetUp;

  /// No description provided for @traktConnectFirst.
  ///
  /// In en, this message translates to:
  /// **'Connect Trakt first.'**
  String get traktConnectFirst;

  /// No description provided for @traktBusy.
  ///
  /// In en, this message translates to:
  /// **'Trakt is busy. Try again in a moment.'**
  String get traktBusy;

  /// No description provided for @traktExpired.
  ///
  /// In en, this message translates to:
  /// **'Trakt sign-in expired. Connect again.'**
  String get traktExpired;

  /// No description provided for @traktHttp.
  ///
  /// In en, this message translates to:
  /// **'Trakt answered with an error ({code}).'**
  String traktHttp(Object code);

  /// No description provided for @traktUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Trakt is not reachable right now. Try again in a moment.'**
  String get traktUnreachable;

  /// No description provided for @traktAccountLimit.
  ///
  /// In en, this message translates to:
  /// **'Your Trakt account has reached its limit for this. Trakt VIP raises it.'**
  String get traktAccountLimit;

  /// No description provided for @traktAppsLimit.
  ///
  /// In en, this message translates to:
  /// **'Your Trakt account has reached its limit of connected apps.'**
  String get traktAppsLimit;

  /// No description provided for @traktUnknownTitle.
  ///
  /// In en, this message translates to:
  /// **'Trakt doesn’t know this title yet.'**
  String get traktUnknownTitle;

  /// No description provided for @syncTooMany.
  ///
  /// In en, this message translates to:
  /// **'Too many requests right now. Sync will retry shortly.'**
  String get syncTooMany;

  /// No description provided for @syncProblem.
  ///
  /// In en, this message translates to:
  /// **'Sync hit a problem. It will retry automatically.'**
  String get syncProblem;

  /// No description provided for @importTitle.
  ///
  /// In en, this message translates to:
  /// **'Bring your watch history with you'**
  String get importTitle;

  /// No description provided for @importIntro.
  ///
  /// In en, this message translates to:
  /// **'Three steps, about five minutes. Trakt does the importing, NextCue picks it up from Trakt.'**
  String get importIntro;

  /// No description provided for @importStep1.
  ///
  /// In en, this message translates to:
  /// **'Export your data from your old app'**
  String get importStep1;

  /// No description provided for @importStep1Body.
  ///
  /// In en, this message translates to:
  /// **'Most trackers let you download your history as a file. Pick your app below to see where to find it.'**
  String get importStep1Body;

  /// No description provided for @importStep2.
  ///
  /// In en, this message translates to:
  /// **'Import the file on Trakt'**
  String get importStep2;

  /// No description provided for @importStep2Body.
  ///
  /// In en, this message translates to:
  /// **'Sign in at trakt.tv, open Settings, then Data, and choose your old app under Import. Trakt matches the shows and movies for you.'**
  String get importStep2Body;

  /// No description provided for @importOpenTrakt.
  ///
  /// In en, this message translates to:
  /// **'Open Trakt import'**
  String get importOpenTrakt;

  /// No description provided for @importStep3Sync.
  ///
  /// In en, this message translates to:
  /// **'Sync NextCue'**
  String get importStep3Sync;

  /// No description provided for @importStep3Connect.
  ///
  /// In en, this message translates to:
  /// **'Connect Trakt in NextCue'**
  String get importStep3Connect;

  /// No description provided for @importStep3SyncBody.
  ///
  /// In en, this message translates to:
  /// **'Come back and tap Sync now. NextCue merges your Trakt history, ratings and watchlist with what you already track here. Nothing is deleted.'**
  String get importStep3SyncBody;

  /// No description provided for @importStep3ConnectBody.
  ///
  /// In en, this message translates to:
  /// **'Connect Trakt in Settings. The first connect merges your Trakt history, ratings and watchlist with what you already track here. Nothing is deleted.'**
  String get importStep3ConnectBody;

  /// No description provided for @importNote.
  ///
  /// In en, this message translates to:
  /// **'Big imports can take Trakt a while to process. If something is missing, sync again a bit later.'**
  String get importNote;

  /// No description provided for @importSyncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing with Trakt…'**
  String get importSyncing;

  /// No description provided for @importGoConnect.
  ///
  /// In en, this message translates to:
  /// **'Go to Connect Trakt'**
  String get importGoConnect;

  /// No description provided for @importExportData.
  ///
  /// In en, this message translates to:
  /// **'Export my data'**
  String get importExportData;

  /// No description provided for @importSaved.
  ///
  /// In en, this message translates to:
  /// **'history.csv saved'**
  String get importSaved;

  /// No description provided for @importApps.
  ///
  /// In en, this message translates to:
  /// **'Apps'**
  String get importApps;

  /// No description provided for @importData.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get importData;

  /// No description provided for @importWord.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get importWord;

  /// No description provided for @connected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get connected;

  /// No description provided for @importTvTime.
  ///
  /// In en, this message translates to:
  /// **'Request a copy of your data from TV Time (Settings or their support page, “download my data”). They email you a file.'**
  String get importTvTime;

  /// No description provided for @importLetterboxd.
  ///
  /// In en, this message translates to:
  /// **'Settings, then Import & Export, then Export your data.'**
  String get importLetterboxd;

  /// No description provided for @importImdb.
  ///
  /// In en, this message translates to:
  /// **'Your Ratings or Watchlist, then the menu, then Export.'**
  String get importImdb;

  /// No description provided for @importNetflix.
  ///
  /// In en, this message translates to:
  /// **'Account, Profile, Viewing activity, then Download all (at the bottom of the page).'**
  String get importNetflix;

  /// No description provided for @statEpisodeTime.
  ///
  /// In en, this message translates to:
  /// **'Time spent watching episodes'**
  String get statEpisodeTime;

  /// No description provided for @statEpisodes.
  ///
  /// In en, this message translates to:
  /// **'Total episodes watched'**
  String get statEpisodes;

  /// No description provided for @statAcross.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Across {n} show} other{Across {n} shows}}'**
  String statAcross(int n);

  /// No description provided for @statMostWatched.
  ///
  /// In en, this message translates to:
  /// **'Most watched shows'**
  String get statMostWatched;

  /// No description provided for @statShowsByStatus.
  ///
  /// In en, this message translates to:
  /// **'Shows by status'**
  String get statShowsByStatus;

  /// No description provided for @statAddedShows.
  ///
  /// In en, this message translates to:
  /// **'Added shows'**
  String get statAddedShows;

  /// No description provided for @statInLibrary.
  ///
  /// In en, this message translates to:
  /// **'In your library'**
  String get statInLibrary;

  /// No description provided for @statMovieTime.
  ///
  /// In en, this message translates to:
  /// **'Time spent watching movies'**
  String get statMovieTime;

  /// No description provided for @statOfLibrary.
  ///
  /// In en, this message translates to:
  /// **'Of {n} in your library'**
  String statOfLibrary(Object n);

  /// No description provided for @statMoviesByStatus.
  ///
  /// In en, this message translates to:
  /// **'Movies by status'**
  String get statMoviesByStatus;

  /// No description provided for @statNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing tracked yet.'**
  String get statNothing;

  /// No description provided for @advertisement.
  ///
  /// In en, this message translates to:
  /// **'Advertisement'**
  String get advertisement;

  /// No description provided for @sponsored.
  ///
  /// In en, this message translates to:
  /// **'Sponsored'**
  String get sponsored;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'cs',
    'de',
    'en',
    'es',
    'fr',
    'hu',
    'it',
    'ja',
    'ko',
    'nl',
    'pl',
    'pt',
    'ro',
    'sk',
    'tr',
    'uk',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'cs':
      return AppLocalizationsCs();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hu':
      return AppLocalizationsHu();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'sk':
      return AppLocalizationsSk();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
