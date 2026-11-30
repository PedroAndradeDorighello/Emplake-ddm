// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get teamMembers => 'Pedro & Kasama';

  @override
  String get loginSubtitle => 'Bumuo ng tamang equation mula sa apat na digit';

  @override
  String get signInEmail => 'Mag-sign in gamit ang email';

  @override
  String get signIn => 'Mag-sign in';

  @override
  String get register => 'Magrehistro';

  @override
  String get orSignInWith => 'O mag-sign in gamit ang';

  @override
  String get signInGoogle => 'Mag-sign in gamit ang Google';

  @override
  String get signOut => 'Mag-sign out';

  @override
  String get continueAsGuest => 'Maglaro nang walang account';

  @override
  String get authFieldsRequired => 'Ilagay ang email at password.';

  @override
  String get passwordTooShort =>
      'Dapat hindi bababa sa 6 na character ang password.';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get language => 'Wika';

  @override
  String get navGame => 'Laro';

  @override
  String get navProgress => 'Progreso';

  @override
  String get navHelp => 'Tulong';

  @override
  String get navSettings => 'Settings';

  @override
  String get difficulty => 'Antas ng hirap';

  @override
  String get easy => 'Madali';

  @override
  String get intermediate => 'Katamtaman';

  @override
  String get advanced => 'Abante';

  @override
  String get hard => 'Mahirap';

  @override
  String get verify => 'Suriin';

  @override
  String get skip => 'Laktawan';

  @override
  String get clear => 'I-clear';

  @override
  String get nextPuzzle => 'Susunod';

  @override
  String get showSolutionSteps => 'Ipakita ang hakbang';

  @override
  String get hideSolutionSteps => 'Itago ang hakbang';

  @override
  String get correct => 'Tama! Totoo ang equation.';

  @override
  String get incorrect => 'Hindi magkapantay. Subukan ulit.';

  @override
  String get nonIntegerDivision =>
      'Sa Madali lang puwede ang division na hindi buo ang sagot.';

  @override
  String get invalidExpression => 'Hindi wastong expression.';

  @override
  String get missingEquals => 'Maglagay ng eksaktong isang equals sign (=).';

  @override
  String get selectSlot =>
      'I-tap ang isang puwang para piliin ito, saka i-tap ang isang sign. Puwede mo ring i-drag ang mga sign papunta sa mga puwang. I-drag palabas ng board ang sign para alisin ito.';

  @override
  String get latexPreview => 'Preview ng LaTeX';

  @override
  String get copyLatex => 'Kopyahin ang LaTeX';

  @override
  String get latexCopied => 'Nakopya ang LaTeX';

  @override
  String get score => 'Iskor';

  @override
  String get solvedCount => 'Nalutas';

  @override
  String get skippedCount => 'Nilaktawan';

  @override
  String get noSolvedYet => 'Wala ka pang nalulutas na puzzle.';

  @override
  String get yourSolution => 'Ang solusyon mo';

  @override
  String get noSolutionSaved =>
      'Walang naka-save na solusyon para sa numerong ito.';

  @override
  String get tapSolvedHint =>
      'I-tap ang nalutas na numero para makita ang solusyon mo.';

  @override
  String get loadingProgress => 'Nilo-load ang progreso mo…';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get themeMode => 'Tema';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Maliwanag';

  @override
  String get themeDark => 'Madilim';

  @override
  String get fontSize => 'Laki ng font';

  @override
  String get fontFamily => 'Font';

  @override
  String get seedColor => 'Pangunahing kulay';

  @override
  String get presetTheme => 'Mga preset na tema';

  @override
  String get schemeStyle => 'Istilo ng kulay';

  @override
  String get moreThemeOptions => 'Higit pang opsyon sa tema';

  @override
  String get schemeTonalSpot => 'Tonal spot';

  @override
  String get schemeFidelity => 'Fidelity';

  @override
  String get schemeMonochrome => 'Monochrome';

  @override
  String get schemeNeutral => 'Neutral';

  @override
  String get schemeVibrant => 'Matingkad';

  @override
  String get schemeExpressive => 'Ekspresibo';

  @override
  String get schemeContent => 'Content';

  @override
  String get schemeRainbow => 'Bahaghari';

  @override
  String get schemeFruitSalad => 'Fruit salad';

  @override
  String get sound => 'Tunog';

  @override
  String get soundOn => 'Naka-on';

  @override
  String get soundOff => 'Naka-off';

  @override
  String get soundVolume => 'Volume';

  @override
  String get helpTitle => 'Paano maglaro';

  @override
  String get helpBody =>
      'Makakakuha ka ng apat na digit sa ganitong pagkakasunod. Maglagay ng mga sign sa mga puwang bago ang unang digit, sa pagitan nila, at pagkatapos ng huli, hanggang magkapantay ang dalawang panig ng =.\n\n• I-tap ang isang puwang para piliin ito (iilaw ito), saka i-tap ang isang sign para ilagay doon. O i-drag nang diretso ang sign sa puwang.\n• Walang laman ang expression sa simula. Hindi nakalagay sa gitna ang =: ilagay ito kung saan magiging tama ang pagkakapantay.\n• Pinagdudugtong ng bakanteng puwang ang mga digit. Ang 3 at 4 na magkatabi ay nagiging 34.\n• Para mag-alis ng sign, i-drag ito palabas ng expression. Binabawi ng I-undo ang huli mong pagbabago.\n• Sa Madali, may square root, cube root, factorial, power, absolute value, floor, at ceiling. Sa level lang na ito puwede ang division na hindi buo ang sagot.\n• Wala nang floor at ceiling sa Katamtaman. Sa Abante, natitira ang square root, factorial, at absolute value. Sa Mahirap, natitira ang +, −, ×, ÷, panaklong, at absolute value.\n• Pinapalitan ng Laktawan ang numero. Hindi na lalabas ulit ang mga nalutas mo na.\n• Puwede kang maglaro nang walang account. Mag-sign in sa tab na Account para i-save ang progreso mo sa cloud.\n• Na-stuck? Ang bumbilya ay nagbibigay ng hanggang 3 hint; bawat isa ay bawas na 1 puntos sa numerong iyon.\n• Sa computer, puwede mong i-type ang mga sign, gamitin ang ← → para pumili ng puwang, Backspace para magbura, Ctrl+Z para mag-undo, at Enter para suriin.';

  @override
  String get operatorsForLevel => 'Mga operator sa level na ito';

  @override
  String get puzzleNumber => 'Numero';

  @override
  String get guestBanner =>
      'Naglalaro bilang guest — nasa device na ito ang progreso mo at ililipat ito sa account mo kapag nag-sign in ka.';

  @override
  String get firebaseMissing =>
      'Hindi naka-configure ang Firebase. Gumagamit ng offline na guest mode.';

  @override
  String get fontRoboto => 'Roboto';

  @override
  String get fontGaramond => 'Garamond';

  @override
  String get fontHelvetica => 'Parang Helvetica';

  @override
  String get fontMono => 'Courier';

  @override
  String get presetOcean => 'Ocean forge';

  @override
  String get presetEmber => 'Baga';

  @override
  String get presetForest => 'Gubat';

  @override
  String get presetSlate => 'Slate';

  @override
  String get presetCustom => 'Custom na kulay';

  @override
  String get navAccount => 'Account';

  @override
  String get accountTitle => 'Account';

  @override
  String get signedInAs => 'Naka-sign in bilang';

  @override
  String get guestAccount => 'Guest';

  @override
  String get guestAccountBody =>
      'Naglalaro ka nang walang account. Mag-sign in para i-save ang progreso mo sa cloud at magpatuloy sa kahit anong device.';

  @override
  String get signInOrRegister => 'Mag-sign in o gumawa ng account';

  @override
  String get signOutConfirmTitle => 'Mag-sign out?';

  @override
  String get signOutConfirmBody =>
      'Naka-save sa cloud ang progreso mo. Pagka-sign out, maglalaro ka pa rin bilang guest.';

  @override
  String get cancel => 'Kanselahin';

  @override
  String get undo => 'I-undo';

  @override
  String get back => 'Bumalik';

  @override
  String get chooseLanguage => 'Pumili ng wika';

  @override
  String get signInMethod => 'Paraan ng pag-sign in';

  @override
  String get methodGoogle => 'Google';

  @override
  String get methodEmail => 'Email at password';

  @override
  String get loginOptional =>
      'Opsyonal ang pag-sign in. Gumawa ng account para maitago ang progreso mo sa cloud.';

  @override
  String notEqualValues(String left, String right) {
    return 'Hindi pa pantay: $left ang kaliwang panig at $right ang kanang panig.';
  }

  @override
  String get errorDivByZero => 'Bawal ang paghahati sa zero.';

  @override
  String get errorNegativeRoot => 'May square root ng negatibong numero.';

  @override
  String get errorFactorial =>
      'Gumagana lang ang factorial (!) sa buong numero mula 0 hanggang 20.';

  @override
  String get errorUnbalanced =>
      'Suriin ang mga panaklong at | bar: dapat isara ang bawat binuksan.';

  @override
  String get errorMissingNumber => 'May sign na walang katabing numero.';

  @override
  String get hint => 'Hint';

  @override
  String hintTitle(int level, int total) {
    return 'Hint $level sa $total';
  }

  @override
  String get moreHint => 'Isa pang hint';

  @override
  String get hintCostNote => 'Bawat hint ay bawas na 1 puntos sa numerong ito.';

  @override
  String get hintNoMore =>
      'Ito na ang buong solusyon. Buuin ito at i-tap ang Suriin.';

  @override
  String get hintUnavailable => 'Walang hint para sa numerong ito.';

  @override
  String pointsGained(int points) {
    return '+$points puntos';
  }

  @override
  String get tutorialStep1Title => 'Ang apat mong digit';

  @override
  String get tutorialStep1Body =>
      'Laging nasa ganitong pagkakasunod ang mga digit. Maglalagay ka lang ng mga sign sa mga puwang sa pagitan nila.';

  @override
  String get tutorialStep2Title => 'Pumili ng puwang, saka ng sign';

  @override
  String get tutorialStep2Body =>
      'I-tap ang isang puwang (iilaw ito) at i-tap ang isang sign sa ibaba. Puwede mo ring i-drag nang diretso ang sign sa puwang.';

  @override
  String get tutorialStep3Title => 'Gawin itong tama';

  @override
  String get tutorialStep3Body =>
      'Maglagay ng isang = para magkapareho ang halaga ng dalawang panig, saka i-tap ang Suriin. Na-stuck? Gumamit ng hint o laktawan.';

  @override
  String get tutorialNext => 'Susunod';

  @override
  String get tutorialDone => 'Tara, laro na!';

  @override
  String get tutorialSkip => 'Laktawan ang tutorial';

  @override
  String get showTutorial => 'Ipakita ang tutorial';

  @override
  String get progressByLevel => 'Nalutas bawat level';

  @override
  String progressLevelCount(int solved, int total) {
    return '$solved sa $total';
  }

  @override
  String get progressMapTitle => 'Mapa ng mga numerong 1000–9999';

  @override
  String get progressMapHint =>
      'Bawat parisukat ay isang numero. I-tap ang nalutas mo para makita ang solusyon mo.';

  @override
  String get legendNotYet => 'Hindi pa';

  @override
  String get appearance => 'Hitsura';

  @override
  String get palette => 'Paleta';

  @override
  String get presetChalk => 'Pisara';

  @override
  String get fontHandwritten => 'Sulat-kamay';

  @override
  String get customColorHint =>
      'I-drag sa gulong para piliin ang iyong kulay. Itinatakda ng bar sa ibaba kung gaano ito kadilim.';

  @override
  String get fontSizePreview => 'Ganito ang magiging hitsura ng teksto.';

  @override
  String get soundEffects => 'Mga sound effect';

  @override
  String get music => 'Musika';

  @override
  String get musicOn => 'I-on ang musika';

  @override
  String get musicOff => 'I-off ang musika';
}
