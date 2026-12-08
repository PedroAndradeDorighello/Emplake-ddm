import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fil.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_jv.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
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
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fil'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('jv'),
    Locale('ko'),
    Locale('ml'),
    Locale('pa'),
    Locale('pl'),
    Locale('pt'),
    Locale('ru'),
    Locale('ta'),
    Locale('tr'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Emplake'**
  String get appTitle;

  /// No description provided for @teamMembers.
  ///
  /// In en, this message translates to:
  /// **'Pedro & Partner'**
  String get teamMembers;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Make true equations from four digits'**
  String get loginSubtitle;

  /// No description provided for @signInEmail.
  ///
  /// In en, this message translates to:
  /// **'Sign in with email'**
  String get signInEmail;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @orSignInWith.
  ///
  /// In en, this message translates to:
  /// **'Or sign in with'**
  String get orSignInWith;

  /// No description provided for @signInGoogle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get signInGoogle;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @continueAsGuest.
  ///
  /// In en, this message translates to:
  /// **'Play without an account'**
  String get continueAsGuest;

  /// No description provided for @authFieldsRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter email and password.'**
  String get authFieldsRequired;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters.'**
  String get passwordTooShort;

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

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @navGame.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get navGame;

  /// No description provided for @navProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get navProgress;

  /// No description provided for @navHelp.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get navHelp;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @difficulty.
  ///
  /// In en, this message translates to:
  /// **'Difficulty'**
  String get difficulty;

  /// No description provided for @easy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get easy;

  /// No description provided for @intermediate.
  ///
  /// In en, this message translates to:
  /// **'Intermediate'**
  String get intermediate;

  /// No description provided for @advanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get advanced;

  /// No description provided for @hard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get hard;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @nextPuzzle.
  ///
  /// In en, this message translates to:
  /// **'Advance'**
  String get nextPuzzle;

  /// No description provided for @showSolutionSteps.
  ///
  /// In en, this message translates to:
  /// **'Show steps'**
  String get showSolutionSteps;

  /// No description provided for @hideSolutionSteps.
  ///
  /// In en, this message translates to:
  /// **'Hide steps'**
  String get hideSolutionSteps;

  /// No description provided for @correct.
  ///
  /// In en, this message translates to:
  /// **'Correct! Equation is true.'**
  String get correct;

  /// No description provided for @incorrect.
  ///
  /// In en, this message translates to:
  /// **'Not equal. Try again.'**
  String get incorrect;

  /// No description provided for @nonIntegerDivision.
  ///
  /// In en, this message translates to:
  /// **'Non-integer division is only allowed on Easy.'**
  String get nonIntegerDivision;

  /// No description provided for @invalidExpression.
  ///
  /// In en, this message translates to:
  /// **'Invalid expression.'**
  String get invalidExpression;

  /// No description provided for @missingEquals.
  ///
  /// In en, this message translates to:
  /// **'Place exactly one equals sign (=).'**
  String get missingEquals;

  /// No description provided for @selectSlot.
  ///
  /// In en, this message translates to:
  /// **'Tap a gap to select it, then tap a sign. You can also drag signs into the gaps. To remove a sign, double-tap it or drag it off the board.'**
  String get selectSlot;

  /// No description provided for @latexPreview.
  ///
  /// In en, this message translates to:
  /// **'LaTeX preview'**
  String get latexPreview;

  /// No description provided for @copyLatex.
  ///
  /// In en, this message translates to:
  /// **'Copy LaTeX'**
  String get copyLatex;

  /// No description provided for @latexCopied.
  ///
  /// In en, this message translates to:
  /// **'LaTeX copied'**
  String get latexCopied;

  /// No description provided for @score.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get score;

  /// No description provided for @solvedCount.
  ///
  /// In en, this message translates to:
  /// **'Solved'**
  String get solvedCount;

  /// No description provided for @skippedCount.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get skippedCount;

  /// No description provided for @noSolvedYet.
  ///
  /// In en, this message translates to:
  /// **'No puzzles solved yet.'**
  String get noSolvedYet;

  /// No description provided for @yourSolution.
  ///
  /// In en, this message translates to:
  /// **'Your solution'**
  String get yourSolution;

  /// No description provided for @noSolutionSaved.
  ///
  /// In en, this message translates to:
  /// **'No solution saved for this number.'**
  String get noSolutionSaved;

  /// No description provided for @tapSolvedHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a solved number to see your solution.'**
  String get tapSolvedHint;

  /// No description provided for @loadingProgress.
  ///
  /// In en, this message translates to:
  /// **'Loading your progress…'**
  String get loadingProgress;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @themeMode.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeMode;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @fontSize.
  ///
  /// In en, this message translates to:
  /// **'Font size'**
  String get fontSize;

  /// No description provided for @fontFamily.
  ///
  /// In en, this message translates to:
  /// **'Font'**
  String get fontFamily;

  /// No description provided for @seedColor.
  ///
  /// In en, this message translates to:
  /// **'Seed color'**
  String get seedColor;

  /// No description provided for @presetTheme.
  ///
  /// In en, this message translates to:
  /// **'Preset themes'**
  String get presetTheme;

  /// No description provided for @schemeStyle.
  ///
  /// In en, this message translates to:
  /// **'Color style'**
  String get schemeStyle;

  /// No description provided for @moreThemeOptions.
  ///
  /// In en, this message translates to:
  /// **'More theme options'**
  String get moreThemeOptions;

  /// No description provided for @schemeTonalSpot.
  ///
  /// In en, this message translates to:
  /// **'Tonal spot'**
  String get schemeTonalSpot;

  /// No description provided for @schemeFidelity.
  ///
  /// In en, this message translates to:
  /// **'Fidelity'**
  String get schemeFidelity;

  /// No description provided for @schemeMonochrome.
  ///
  /// In en, this message translates to:
  /// **'Monochrome'**
  String get schemeMonochrome;

  /// No description provided for @schemeNeutral.
  ///
  /// In en, this message translates to:
  /// **'Neutral'**
  String get schemeNeutral;

  /// No description provided for @schemeVibrant.
  ///
  /// In en, this message translates to:
  /// **'Vibrant'**
  String get schemeVibrant;

  /// No description provided for @schemeExpressive.
  ///
  /// In en, this message translates to:
  /// **'Expressive'**
  String get schemeExpressive;

  /// No description provided for @schemeContent.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get schemeContent;

  /// No description provided for @schemeRainbow.
  ///
  /// In en, this message translates to:
  /// **'Rainbow'**
  String get schemeRainbow;

  /// No description provided for @schemeFruitSalad.
  ///
  /// In en, this message translates to:
  /// **'Fruit salad'**
  String get schemeFruitSalad;

  /// No description provided for @sound.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get sound;

  /// No description provided for @soundOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get soundOn;

  /// No description provided for @soundOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get soundOff;

  /// No description provided for @soundVolume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get soundVolume;

  /// No description provided for @helpTitle.
  ///
  /// In en, this message translates to:
  /// **'How to play'**
  String get helpTitle;

  /// No description provided for @helpBody.
  ///
  /// In en, this message translates to:
  /// **'You get four digits in this order. Put signs in the gaps before the first digit, between them, and after the last one, until both sides of = are equal.\n\n• Tap a gap to select it (it lights up), then tap a sign to put it there. Or drag a sign straight into a gap.\n• The expression starts empty. = is not placed in the middle: put it where the equality makes sense.\n• An empty gap joins digits. 3 and 4 side by side make 34.\n• To remove a sign, drag it off the expression. Undo takes back your last change.\n• Easy adds square root, cube root, factorial, power, absolute value, floor, and ceiling. Only this level allows a non-integer division.\n• Intermediate drops floor and ceiling. Advanced keeps square root, factorial, and absolute value. Hard keeps +, −, ×, ÷, parentheses, and absolute value.\n• Skip replaces the number. Solved ones do not appear again.\n• You can play without an account. Sign in on the Account tab to save your progress in the cloud.\n• Stuck? The lightbulb gives up to 3 hints; each one costs 1 point on that number.\n• On a computer you can type the signs, use ← → to choose a gap, Backspace to erase, Ctrl+Z to undo and Enter to verify.\n• There are two levels: Tools (which signs you can use) and Number (how hard the number is, from the professor’s complexity list). Every number shows a badge with its difficulty, and harder numbers give bonus points.\n• Double-tap a sign in the equation to remove it.\n• Best solution mode: every sign has a cost (+ − 1; × ÷ 2; ** ! √ ∛ and parentheses 3). The lower the total, the closer you are to the simplest solution and the more points you get.'**
  String get helpBody;

  /// No description provided for @operatorsForLevel.
  ///
  /// In en, this message translates to:
  /// **'Operators for this level'**
  String get operatorsForLevel;

  /// No description provided for @puzzleNumber.
  ///
  /// In en, this message translates to:
  /// **'Number'**
  String get puzzleNumber;

  /// No description provided for @guestBanner.
  ///
  /// In en, this message translates to:
  /// **'Playing as a guest — progress is kept on this device and moves to your account when you sign in.'**
  String get guestBanner;

  /// No description provided for @firebaseMissing.
  ///
  /// In en, this message translates to:
  /// **'Firebase is not configured. Using offline guest mode.'**
  String get firebaseMissing;

  /// No description provided for @fontRoboto.
  ///
  /// In en, this message translates to:
  /// **'Roboto'**
  String get fontRoboto;

  /// No description provided for @fontGaramond.
  ///
  /// In en, this message translates to:
  /// **'Garamond'**
  String get fontGaramond;

  /// No description provided for @fontHelvetica.
  ///
  /// In en, this message translates to:
  /// **'Helvetica-like'**
  String get fontHelvetica;

  /// No description provided for @fontMono.
  ///
  /// In en, this message translates to:
  /// **'Courier'**
  String get fontMono;

  /// No description provided for @presetOcean.
  ///
  /// In en, this message translates to:
  /// **'Ocean forge'**
  String get presetOcean;

  /// No description provided for @presetEmber.
  ///
  /// In en, this message translates to:
  /// **'Ember'**
  String get presetEmber;

  /// No description provided for @presetForest.
  ///
  /// In en, this message translates to:
  /// **'Forest'**
  String get presetForest;

  /// No description provided for @presetSlate.
  ///
  /// In en, this message translates to:
  /// **'Slate'**
  String get presetSlate;

  /// No description provided for @presetCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom seed'**
  String get presetCustom;

  /// No description provided for @navAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get navAccount;

  /// No description provided for @accountTitle.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountTitle;

  /// No description provided for @signedInAs.
  ///
  /// In en, this message translates to:
  /// **'Signed in as'**
  String get signedInAs;

  /// No description provided for @guestAccount.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get guestAccount;

  /// No description provided for @guestAccountBody.
  ///
  /// In en, this message translates to:
  /// **'You are playing without an account. Sign in to save your progress in the cloud and continue on any device.'**
  String get guestAccountBody;

  /// No description provided for @signInOrRegister.
  ///
  /// In en, this message translates to:
  /// **'Sign in or create an account'**
  String get signInOrRegister;

  /// No description provided for @signOutConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get signOutConfirmTitle;

  /// No description provided for @signOutConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Your progress is saved in the cloud. After signing out you keep playing as a guest.'**
  String get signOutConfirmBody;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose language'**
  String get chooseLanguage;

  /// No description provided for @signInMethod.
  ///
  /// In en, this message translates to:
  /// **'Sign-in method'**
  String get signInMethod;

  /// No description provided for @methodGoogle.
  ///
  /// In en, this message translates to:
  /// **'Google'**
  String get methodGoogle;

  /// No description provided for @methodEmail.
  ///
  /// In en, this message translates to:
  /// **'Email and password'**
  String get methodEmail;

  /// No description provided for @loginOptional.
  ///
  /// In en, this message translates to:
  /// **'Signing in is optional. Create an account to keep your progress in the cloud.'**
  String get loginOptional;

  /// No description provided for @notEqualValues.
  ///
  /// In en, this message translates to:
  /// **'Not equal yet: the left side is {left} and the right side is {right}.'**
  String notEqualValues(String left, String right);

  /// No description provided for @errorDivByZero.
  ///
  /// In en, this message translates to:
  /// **'Division by zero is not allowed.'**
  String get errorDivByZero;

  /// No description provided for @errorNegativeRoot.
  ///
  /// In en, this message translates to:
  /// **'There is a square root of a negative number.'**
  String get errorNegativeRoot;

  /// No description provided for @errorFactorial.
  ///
  /// In en, this message translates to:
  /// **'Factorial (!) only works on whole numbers from 0 to 20.'**
  String get errorFactorial;

  /// No description provided for @errorUnbalanced.
  ///
  /// In en, this message translates to:
  /// **'Check the parentheses and | bars: every one that opens must close.'**
  String get errorUnbalanced;

  /// No description provided for @errorMissingNumber.
  ///
  /// In en, this message translates to:
  /// **'A sign is missing a number next to it.'**
  String get errorMissingNumber;

  /// No description provided for @hint.
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get hint;

  /// No description provided for @hintTitle.
  ///
  /// In en, this message translates to:
  /// **'Hint {level} of {total}'**
  String hintTitle(int level, int total);

  /// No description provided for @moreHint.
  ///
  /// In en, this message translates to:
  /// **'Another hint'**
  String get moreHint;

  /// No description provided for @hintCostNote.
  ///
  /// In en, this message translates to:
  /// **'Each hint costs 1 point on this number.'**
  String get hintCostNote;

  /// No description provided for @hintNoMore.
  ///
  /// In en, this message translates to:
  /// **'This is the full solution. Build it and tap Verify.'**
  String get hintNoMore;

  /// No description provided for @hintUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No hint available for this number.'**
  String get hintUnavailable;

  /// No description provided for @pointsGained.
  ///
  /// In en, this message translates to:
  /// **'+{points} points'**
  String pointsGained(int points);

  /// No description provided for @tutorialStep1Title.
  ///
  /// In en, this message translates to:
  /// **'Your four digits'**
  String get tutorialStep1Title;

  /// No description provided for @tutorialStep1Body.
  ///
  /// In en, this message translates to:
  /// **'These digits always stay in this order. You only add signs in the gaps between them.'**
  String get tutorialStep1Body;

  /// No description provided for @tutorialStep2Title.
  ///
  /// In en, this message translates to:
  /// **'Pick a gap, then a sign'**
  String get tutorialStep2Title;

  /// No description provided for @tutorialStep2Body.
  ///
  /// In en, this message translates to:
  /// **'Tap a gap (it lights up) and tap a sign below. You can also drag a sign straight into a gap.'**
  String get tutorialStep2Body;

  /// No description provided for @tutorialStep3Title.
  ///
  /// In en, this message translates to:
  /// **'Make it true'**
  String get tutorialStep3Title;

  /// No description provided for @tutorialStep3Body.
  ///
  /// In en, this message translates to:
  /// **'Place one = so both sides have the same value, then tap Verify. Stuck? Use a hint or skip.'**
  String get tutorialStep3Body;

  /// No description provided for @tutorialNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get tutorialNext;

  /// No description provided for @tutorialDone.
  ///
  /// In en, this message translates to:
  /// **'Let’s play!'**
  String get tutorialDone;

  /// No description provided for @tutorialSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip tutorial'**
  String get tutorialSkip;

  /// No description provided for @showTutorial.
  ///
  /// In en, this message translates to:
  /// **'Show tutorial'**
  String get showTutorial;

  /// No description provided for @progressByLevel.
  ///
  /// In en, this message translates to:
  /// **'Solved by level'**
  String get progressByLevel;

  /// No description provided for @progressLevelCount.
  ///
  /// In en, this message translates to:
  /// **'{solved} of {total}'**
  String progressLevelCount(int solved, int total);

  /// No description provided for @progressMapTitle.
  ///
  /// In en, this message translates to:
  /// **'Map of numbers 1000–9999'**
  String get progressMapTitle;

  /// No description provided for @progressMapHint.
  ///
  /// In en, this message translates to:
  /// **'Each square is a number. Tap one you solved to see your solution.'**
  String get progressMapHint;

  /// No description provided for @legendNotYet.
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get legendNotYet;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @palette.
  ///
  /// In en, this message translates to:
  /// **'Palette'**
  String get palette;

  /// No description provided for @presetChalk.
  ///
  /// In en, this message translates to:
  /// **'Chalkboard'**
  String get presetChalk;

  /// No description provided for @fontHandwritten.
  ///
  /// In en, this message translates to:
  /// **'Handwritten'**
  String get fontHandwritten;

  /// No description provided for @customColorHint.
  ///
  /// In en, this message translates to:
  /// **'Drag on the wheel to pick your color. The bar below sets how dark it is.'**
  String get customColorHint;

  /// No description provided for @fontSizePreview.
  ///
  /// In en, this message translates to:
  /// **'This is how the text will look.'**
  String get fontSizePreview;

  /// No description provided for @soundEffects.
  ///
  /// In en, this message translates to:
  /// **'Sound effects'**
  String get soundEffects;

  /// No description provided for @music.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get music;

  /// No description provided for @musicOn.
  ///
  /// In en, this message translates to:
  /// **'Turn music on'**
  String get musicOn;

  /// No description provided for @musicOff.
  ///
  /// In en, this message translates to:
  /// **'Turn music off'**
  String get musicOff;

  /// No description provided for @modeTitle.
  ///
  /// In en, this message translates to:
  /// **'Game mode'**
  String get modeTitle;

  /// No description provided for @modeClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get modeClassic;

  /// No description provided for @modeClassicDesc.
  ///
  /// In en, this message translates to:
  /// **'Random numbers at your level. Points for every solution.'**
  String get modeClassicDesc;

  /// No description provided for @modeDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily challenge'**
  String get modeDaily;

  /// No description provided for @modeDailyDesc.
  ///
  /// In en, this message translates to:
  /// **'The same number for everyone today. Solve it fast to climb the ranking.'**
  String get modeDailyDesc;

  /// No description provided for @modeTimeAttack.
  ///
  /// In en, this message translates to:
  /// **'Time attack'**
  String get modeTimeAttack;

  /// No description provided for @modeTimeAttackDesc.
  ///
  /// In en, this message translates to:
  /// **'3 minutes: solve as many numbers as you can.'**
  String get modeTimeAttackDesc;

  /// No description provided for @modeZen.
  ///
  /// In en, this message translates to:
  /// **'Zen'**
  String get modeZen;

  /// No description provided for @modeZenDesc.
  ///
  /// In en, this message translates to:
  /// **'No points, no pressure and free hints. Just practice.'**
  String get modeZenDesc;

  /// No description provided for @modeChosen.
  ///
  /// In en, this message translates to:
  /// **'Pick a number'**
  String get modeChosen;

  /// No description provided for @modeChosenDesc.
  ///
  /// In en, this message translates to:
  /// **'Type any number from 1000 to 9999 and try to solve it.'**
  String get modeChosenDesc;

  /// No description provided for @modeStreak.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get modeStreak;

  /// No description provided for @modeStreakDesc.
  ///
  /// In en, this message translates to:
  /// **'Solve in a row without skipping or hints: every 3 in a row multiply your points.'**
  String get modeStreakDesc;

  /// No description provided for @timeLeft.
  ///
  /// In en, this message translates to:
  /// **'Time left'**
  String get timeLeft;

  /// No description provided for @runSolved.
  ///
  /// In en, this message translates to:
  /// **'Solved: {count}'**
  String runSolved(int count);

  /// No description provided for @timeUp.
  ///
  /// In en, this message translates to:
  /// **'Time’s up!'**
  String get timeUp;

  /// No description provided for @timeAttackResult.
  ///
  /// In en, this message translates to:
  /// **'You solved {count} numbers in 3 minutes.'**
  String timeAttackResult(int count);

  /// No description provided for @bestRun.
  ///
  /// In en, this message translates to:
  /// **'Record: {count}'**
  String bestRun(int count);

  /// No description provided for @playAgain.
  ///
  /// In en, this message translates to:
  /// **'Play again'**
  String get playAgain;

  /// No description provided for @backToClassic.
  ///
  /// In en, this message translates to:
  /// **'Back to classic'**
  String get backToClassic;

  /// No description provided for @streakLabel.
  ///
  /// In en, this message translates to:
  /// **'Streak {count} · ×{mult}'**
  String streakLabel(int count, int mult);

  /// No description provided for @streakBest.
  ///
  /// In en, this message translates to:
  /// **'Best: {count}'**
  String streakBest(int count);

  /// No description provided for @zenLabel.
  ///
  /// In en, this message translates to:
  /// **'Zen mode: no points and free hints.'**
  String get zenLabel;

  /// No description provided for @dailyLabel.
  ///
  /// In en, this message translates to:
  /// **'Daily challenge · {date}'**
  String dailyLabel(String date);

  /// No description provided for @dailyTimer.
  ///
  /// In en, this message translates to:
  /// **'Time: {time}'**
  String dailyTimer(String time);

  /// No description provided for @dailyDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Challenge complete!'**
  String get dailyDoneTitle;

  /// No description provided for @dailyDoneBody.
  ///
  /// In en, this message translates to:
  /// **'Your time today: {time}. Come back tomorrow for a new number.'**
  String dailyDoneBody(String time);

  /// No description provided for @dailyRanking.
  ///
  /// In en, this message translates to:
  /// **'Today’s ranking'**
  String get dailyRanking;

  /// No description provided for @dailyEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nobody has solved it yet. Be the first!'**
  String get dailyEmpty;

  /// No description provided for @dailyGuest.
  ///
  /// In en, this message translates to:
  /// **'Sign in to enter the ranking.'**
  String get dailyGuest;

  /// No description provided for @dailyHintPenalty.
  ///
  /// In en, this message translates to:
  /// **'Each hint adds 30 s to your time.'**
  String get dailyHintPenalty;

  /// No description provided for @rankingError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the ranking. Check your connection.'**
  String get rankingError;

  /// No description provided for @dailyYou.
  ///
  /// In en, this message translates to:
  /// **'you'**
  String get dailyYou;

  /// No description provided for @chosenTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a number'**
  String get chosenTitle;

  /// No description provided for @chosenField.
  ///
  /// In en, this message translates to:
  /// **'Number from 1000 to 9999'**
  String get chosenField;

  /// No description provided for @chosenInvalid.
  ///
  /// In en, this message translates to:
  /// **'Type a number from 1000 to 9999.'**
  String get chosenInvalid;

  /// No description provided for @chosenUnsolvable.
  ///
  /// In en, this message translates to:
  /// **'This number has no solution at this level. Try an easier level.'**
  String get chosenUnsolvable;

  /// No description provided for @chosenPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get chosenPlay;

  /// No description provided for @chosenAgain.
  ///
  /// In en, this message translates to:
  /// **'Pick another'**
  String get chosenAgain;

  /// No description provided for @alreadySolvedNoPoints.
  ///
  /// In en, this message translates to:
  /// **'You had already solved this number, so no new points.'**
  String get alreadySolvedNoPoints;

  /// No description provided for @pointsMultiplier.
  ///
  /// In en, this message translates to:
  /// **'+{points} points (×{mult})'**
  String pointsMultiplier(int points, int mult);

  /// No description provided for @hintsOff.
  ///
  /// In en, this message translates to:
  /// **'No hints in this mode.'**
  String get hintsOff;

  /// No description provided for @toolsLevel.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get toolsLevel;

  /// No description provided for @numberLevelTitle.
  ///
  /// In en, this message translates to:
  /// **'Number'**
  String get numberLevelTitle;

  /// No description provided for @toolsLevelHelp.
  ///
  /// In en, this message translates to:
  /// **'Which signs you can use.'**
  String get toolsLevelHelp;

  /// No description provided for @numberLevelHelp.
  ///
  /// In en, this message translates to:
  /// **'How hard the number itself is, by its complexity.'**
  String get numberLevelHelp;

  /// No description provided for @numberAny.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get numberAny;

  /// No description provided for @numberEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get numberEasy;

  /// No description provided for @numberIntermediate.
  ///
  /// In en, this message translates to:
  /// **'Intermediate'**
  String get numberIntermediate;

  /// No description provided for @numberHard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get numberHard;

  /// No description provided for @numberVeryHard.
  ///
  /// In en, this message translates to:
  /// **'Very hard'**
  String get numberVeryHard;

  /// No description provided for @numberHardest.
  ///
  /// In en, this message translates to:
  /// **'Hardest'**
  String get numberHardest;

  /// No description provided for @complexityRange.
  ///
  /// In en, this message translates to:
  /// **'Complexity {from}–{to}'**
  String complexityRange(int from, int to);

  /// No description provided for @complexityValue.
  ///
  /// In en, this message translates to:
  /// **'complexity {value}'**
  String complexityValue(int value);

  /// No description provided for @hardestDesc.
  ///
  /// In en, this message translates to:
  /// **'Not in the list of known simple solutions'**
  String get hardestDesc;

  /// No description provided for @anyDesc.
  ///
  /// In en, this message translates to:
  /// **'Any number; the badge tells you how hard it is.'**
  String get anyDesc;

  /// No description provided for @numbersCount.
  ///
  /// In en, this message translates to:
  /// **'{count} numbers'**
  String numbersCount(int count);

  /// No description provided for @noneForTools.
  ///
  /// In en, this message translates to:
  /// **'None with these tools'**
  String get noneForTools;

  /// No description provided for @numberBonus.
  ///
  /// In en, this message translates to:
  /// **'Bonus: +{points} points'**
  String numberBonus(int points);

  /// No description provided for @modeBest.
  ///
  /// In en, this message translates to:
  /// **'Best solution'**
  String get modeBest;

  /// No description provided for @modeBestDesc.
  ///
  /// In en, this message translates to:
  /// **'Solve with the cheapest signs. The closer you get to the simplest solution, the more points (up to 10).'**
  String get modeBestDesc;

  /// No description provided for @bestTarget.
  ///
  /// In en, this message translates to:
  /// **'Goal: complexity {target}'**
  String bestTarget(int target);

  /// No description provided for @bestCurrent.
  ///
  /// In en, this message translates to:
  /// **'Yours: {value}'**
  String bestCurrent(int value);

  /// No description provided for @costLabel.
  ///
  /// In en, this message translates to:
  /// **'Cost of each sign'**
  String get costLabel;

  /// No description provided for @bestOptimal.
  ///
  /// In en, this message translates to:
  /// **'Optimal solution!'**
  String get bestOptimal;

  /// No description provided for @bestResult.
  ///
  /// In en, this message translates to:
  /// **'Your complexity is {value}; the best possible is {target}.'**
  String bestResult(int value, int target);

  /// No description provided for @tryImprove.
  ///
  /// In en, this message translates to:
  /// **'Try to improve'**
  String get tryImprove;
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
    'ar',
    'bn',
    'de',
    'en',
    'es',
    'fil',
    'fr',
    'hi',
    'id',
    'it',
    'ja',
    'jv',
    'ko',
    'ml',
    'pa',
    'pl',
    'pt',
    'ru',
    'ta',
    'tr',
    'ur',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fil':
      return AppLocalizationsFil();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'jv':
      return AppLocalizationsJv();
    case 'ko':
      return AppLocalizationsKo();
    case 'ml':
      return AppLocalizationsMl();
    case 'pa':
      return AppLocalizationsPa();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'ta':
      return AppLocalizationsTa();
    case 'tr':
      return AppLocalizationsTr();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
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
