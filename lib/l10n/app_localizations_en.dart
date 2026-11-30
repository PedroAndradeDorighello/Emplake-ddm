// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get teamMembers => 'Pedro & Partner';

  @override
  String get loginSubtitle => 'Make true equations from four digits';

  @override
  String get signInEmail => 'Sign in with email';

  @override
  String get signIn => 'Sign in';

  @override
  String get register => 'Register';

  @override
  String get orSignInWith => 'Or sign in with';

  @override
  String get signInGoogle => 'Sign in with Google';

  @override
  String get signOut => 'Sign out';

  @override
  String get continueAsGuest => 'Play without an account';

  @override
  String get authFieldsRequired => 'Enter email and password.';

  @override
  String get passwordTooShort => 'Password must be at least 6 characters.';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get language => 'Language';

  @override
  String get navGame => 'Play';

  @override
  String get navProgress => 'Progress';

  @override
  String get navHelp => 'Help';

  @override
  String get navSettings => 'Settings';

  @override
  String get difficulty => 'Difficulty';

  @override
  String get easy => 'Easy';

  @override
  String get intermediate => 'Intermediate';

  @override
  String get advanced => 'Advanced';

  @override
  String get hard => 'Hard';

  @override
  String get verify => 'Verify';

  @override
  String get skip => 'Skip';

  @override
  String get clear => 'Clear';

  @override
  String get nextPuzzle => 'Advance';

  @override
  String get showSolutionSteps => 'Show steps';

  @override
  String get hideSolutionSteps => 'Hide steps';

  @override
  String get correct => 'Correct! Equation is true.';

  @override
  String get incorrect => 'Not equal. Try again.';

  @override
  String get nonIntegerDivision =>
      'Non-integer division is only allowed on Easy.';

  @override
  String get invalidExpression => 'Invalid expression.';

  @override
  String get missingEquals => 'Place exactly one equals sign (=).';

  @override
  String get selectSlot =>
      'Tap a gap to select it, then tap a sign. You can also drag signs into the gaps. Drag a sign off the board to remove it.';

  @override
  String get latexPreview => 'LaTeX preview';

  @override
  String get copyLatex => 'Copy LaTeX';

  @override
  String get latexCopied => 'LaTeX copied';

  @override
  String get score => 'Score';

  @override
  String get solvedCount => 'Solved';

  @override
  String get skippedCount => 'Skipped';

  @override
  String get noSolvedYet => 'No puzzles solved yet.';

  @override
  String get yourSolution => 'Your solution';

  @override
  String get noSolutionSaved => 'No solution saved for this number.';

  @override
  String get tapSolvedHint => 'Tap a solved number to see your solution.';

  @override
  String get loadingProgress => 'Loading your progress…';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get themeMode => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get fontSize => 'Font size';

  @override
  String get fontFamily => 'Font';

  @override
  String get seedColor => 'Seed color';

  @override
  String get presetTheme => 'Preset themes';

  @override
  String get schemeStyle => 'Color style';

  @override
  String get moreThemeOptions => 'More theme options';

  @override
  String get schemeTonalSpot => 'Tonal spot';

  @override
  String get schemeFidelity => 'Fidelity';

  @override
  String get schemeMonochrome => 'Monochrome';

  @override
  String get schemeNeutral => 'Neutral';

  @override
  String get schemeVibrant => 'Vibrant';

  @override
  String get schemeExpressive => 'Expressive';

  @override
  String get schemeContent => 'Content';

  @override
  String get schemeRainbow => 'Rainbow';

  @override
  String get schemeFruitSalad => 'Fruit salad';

  @override
  String get sound => 'Sound';

  @override
  String get soundOn => 'On';

  @override
  String get soundOff => 'Off';

  @override
  String get soundVolume => 'Volume';

  @override
  String get helpTitle => 'How to play';

  @override
  String get helpBody =>
      'You get four digits in this order. Put signs in the gaps before the first digit, between them, and after the last one, until both sides of = are equal.\n\n• Tap a gap to select it (it lights up), then tap a sign to put it there. Or drag a sign straight into a gap.\n• The expression starts empty. = is not placed in the middle: put it where the equality makes sense.\n• An empty gap joins digits. 3 and 4 side by side make 34.\n• To remove a sign, drag it off the expression. Undo takes back your last change.\n• Easy adds square root, cube root, factorial, power, absolute value, floor, and ceiling. Only this level allows a non-integer division.\n• Intermediate drops floor and ceiling. Advanced keeps square root, factorial, and absolute value. Hard keeps +, −, ×, ÷, parentheses, and absolute value.\n• Skip replaces the number. Solved ones do not appear again.\n• You can play without an account. Sign in on the Account tab to save your progress in the cloud.\n• Stuck? The lightbulb gives up to 3 hints; each one costs 1 point on that number.\n• On a computer you can type the signs, use ← → to choose a gap, Backspace to erase, Ctrl+Z to undo and Enter to verify.';

  @override
  String get operatorsForLevel => 'Operators for this level';

  @override
  String get puzzleNumber => 'Number';

  @override
  String get guestBanner =>
      'Playing as a guest — progress is kept on this device and moves to your account when you sign in.';

  @override
  String get firebaseMissing =>
      'Firebase is not configured. Using offline guest mode.';

  @override
  String get fontRoboto => 'Roboto';

  @override
  String get fontGaramond => 'Garamond';

  @override
  String get fontHelvetica => 'Helvetica-like';

  @override
  String get fontMono => 'Courier';

  @override
  String get presetOcean => 'Ocean forge';

  @override
  String get presetEmber => 'Ember';

  @override
  String get presetForest => 'Forest';

  @override
  String get presetSlate => 'Slate';

  @override
  String get presetCustom => 'Custom seed';

  @override
  String get navAccount => 'Account';

  @override
  String get accountTitle => 'Account';

  @override
  String get signedInAs => 'Signed in as';

  @override
  String get guestAccount => 'Guest';

  @override
  String get guestAccountBody =>
      'You are playing without an account. Sign in to save your progress in the cloud and continue on any device.';

  @override
  String get signInOrRegister => 'Sign in or create an account';

  @override
  String get signOutConfirmTitle => 'Sign out?';

  @override
  String get signOutConfirmBody =>
      'Your progress is saved in the cloud. After signing out you keep playing as a guest.';

  @override
  String get cancel => 'Cancel';

  @override
  String get undo => 'Undo';

  @override
  String get back => 'Back';

  @override
  String get chooseLanguage => 'Choose language';

  @override
  String get signInMethod => 'Sign-in method';

  @override
  String get methodGoogle => 'Google';

  @override
  String get methodEmail => 'Email and password';

  @override
  String get loginOptional =>
      'Signing in is optional. Create an account to keep your progress in the cloud.';

  @override
  String notEqualValues(String left, String right) {
    return 'Not equal yet: the left side is $left and the right side is $right.';
  }

  @override
  String get errorDivByZero => 'Division by zero is not allowed.';

  @override
  String get errorNegativeRoot =>
      'There is a square root of a negative number.';

  @override
  String get errorFactorial =>
      'Factorial (!) only works on whole numbers from 0 to 20.';

  @override
  String get errorUnbalanced =>
      'Check the parentheses and | bars: every one that opens must close.';

  @override
  String get errorMissingNumber => 'A sign is missing a number next to it.';

  @override
  String get hint => 'Hint';

  @override
  String hintTitle(int level, int total) {
    return 'Hint $level of $total';
  }

  @override
  String get moreHint => 'Another hint';

  @override
  String get hintCostNote => 'Each hint costs 1 point on this number.';

  @override
  String get hintNoMore =>
      'This is the full solution. Build it and tap Verify.';

  @override
  String get hintUnavailable => 'No hint available for this number.';

  @override
  String pointsGained(int points) {
    return '+$points points';
  }

  @override
  String get tutorialStep1Title => 'Your four digits';

  @override
  String get tutorialStep1Body =>
      'These digits always stay in this order. You only add signs in the gaps between them.';

  @override
  String get tutorialStep2Title => 'Pick a gap, then a sign';

  @override
  String get tutorialStep2Body =>
      'Tap a gap (it lights up) and tap a sign below. You can also drag a sign straight into a gap.';

  @override
  String get tutorialStep3Title => 'Make it true';

  @override
  String get tutorialStep3Body =>
      'Place one = so both sides have the same value, then tap Verify. Stuck? Use a hint or skip.';

  @override
  String get tutorialNext => 'Next';

  @override
  String get tutorialDone => 'Let’s play!';

  @override
  String get tutorialSkip => 'Skip tutorial';

  @override
  String get showTutorial => 'Show tutorial';

  @override
  String get progressByLevel => 'Solved by level';

  @override
  String progressLevelCount(int solved, int total) {
    return '$solved of $total';
  }

  @override
  String get progressMapTitle => 'Map of numbers 1000–9999';

  @override
  String get progressMapHint =>
      'Each square is a number. Tap one you solved to see your solution.';

  @override
  String get legendNotYet => 'Not yet';

  @override
  String get appearance => 'Appearance';

  @override
  String get palette => 'Palette';

  @override
  String get presetChalk => 'Chalkboard';

  @override
  String get fontHandwritten => 'Handwritten';

  @override
  String get customColorHint =>
      'Drag on the wheel to pick your color. The bar below sets how dark it is.';

  @override
  String get fontSizePreview => 'This is how the text will look.';

  @override
  String get soundEffects => 'Sound effects';

  @override
  String get music => 'Music';

  @override
  String get musicOn => 'Turn music on';

  @override
  String get musicOff => 'Turn music off';
}
