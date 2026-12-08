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
      'I-tap ang isang puwang para piliin ito, saka i-tap ang isang sign. Puwede mo ring i-drag ang mga sign papunta sa mga puwang. Para alisin ang isang sign, i-double tap ito o i-drag palabas ng board.';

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
      'Makakakuha ka ng apat na digit sa ganitong pagkakasunod. Maglagay ng mga sign sa mga puwang bago ang unang digit, sa pagitan nila, at pagkatapos ng huli, hanggang magkapantay ang dalawang panig ng =.\n\n• I-tap ang isang puwang para piliin ito (iilaw ito), saka i-tap ang isang sign para ilagay doon. O i-drag nang diretso ang sign sa puwang.\n• Walang laman ang expression sa simula. Hindi nakalagay sa gitna ang =: ilagay ito kung saan magiging tama ang pagkakapantay.\n• Pinagdudugtong ng bakanteng puwang ang mga digit. Ang 3 at 4 na magkatabi ay nagiging 34.\n• Para mag-alis ng sign, i-drag ito palabas ng expression. Binabawi ng I-undo ang huli mong pagbabago.\n• Sa Madali, may square root, cube root, factorial, power, absolute value, floor, at ceiling. Sa level lang na ito puwede ang division na hindi buo ang sagot.\n• Wala nang floor at ceiling sa Katamtaman. Sa Abante, natitira ang square root, factorial, at absolute value. Sa Mahirap, natitira ang +, −, ×, ÷, panaklong, at absolute value.\n• Pinapalitan ng Laktawan ang numero. Hindi na lalabas ulit ang mga nalutas mo na.\n• Puwede kang maglaro nang walang account. Mag-sign in sa tab na Account para i-save ang progreso mo sa cloud.\n• Na-stuck? Ang bumbilya ay nagbibigay ng hanggang 3 hint; bawat isa ay bawas na 1 puntos sa numerong iyon.\n• Sa computer, puwede mong i-type ang mga sign, gamitin ang ← → para pumili ng puwang, Backspace para magbura, Ctrl+Z para mag-undo, at Enter para suriin.\n• May dalawang level: Mga tool (kung aling mga sign ang puwede mong gamitin) at Numero (gaano kahirap ang numero, ayon sa complexity list ng propesor). Bawat numero ay may badge ng hirap nito, at may bonus na puntos ang mas mahihirap na numero.\n• I-double tap ang isang sign sa equation para alisin ito.\n• Mode na Pinakamahusay na sagot: may halaga ang bawat sign (+ − 1; × ÷ 2; ** ! √ ∛ at panaklong 3). Habang bumababa ang kabuuan, mas malapit ka sa pinakasimpleng sagot at mas maraming puntos ang makukuha mo.';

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

  @override
  String get modeTitle => 'Mode ng laro';

  @override
  String get modeClassic => 'Classic';

  @override
  String get modeClassicDesc =>
      'Mga random na numero sa level mo. May puntos sa bawat sagot.';

  @override
  String get modeDaily => 'Daily challenge';

  @override
  String get modeDailyDesc =>
      'Iisang numero para sa lahat ngayong araw. Lutasin agad para umakyat sa ranking.';

  @override
  String get modeTimeAttack => 'Time attack';

  @override
  String get modeTimeAttackDesc =>
      '3 minuto: lutasin ang pinakamaraming numero na kaya mo.';

  @override
  String get modeZen => 'Zen';

  @override
  String get modeZenDesc =>
      'Walang puntos, walang pressure at libreng hint. Pagsasanay lang.';

  @override
  String get modeChosen => 'Pumili ng numero';

  @override
  String get modeChosenDesc =>
      'Mag-type ng kahit anong numero mula 1000 hanggang 9999 at subukang lutasin.';

  @override
  String get modeStreak => 'Streak';

  @override
  String get modeStreakDesc =>
      'Lutasin nang sunod-sunod nang walang laktaw o hint: bawat 3 sunod-sunod ay nagpaparami ng puntos mo.';

  @override
  String get timeLeft => 'Natitirang oras';

  @override
  String runSolved(int count) {
    return 'Nalutas: $count';
  }

  @override
  String get timeUp => 'Ubos na ang oras!';

  @override
  String timeAttackResult(int count) {
    return 'Nalutas mo ang $count numero sa loob ng 3 minuto.';
  }

  @override
  String bestRun(int count) {
    return 'Record: $count';
  }

  @override
  String get playAgain => 'Maglaro ulit';

  @override
  String get backToClassic => 'Bumalik sa classic';

  @override
  String streakLabel(int count, int mult) {
    return 'Streak $count · ×$mult';
  }

  @override
  String streakBest(int count) {
    return 'Pinakamahusay: $count';
  }

  @override
  String get zenLabel => 'Zen mode: walang puntos at libreng hint.';

  @override
  String dailyLabel(String date) {
    return 'Daily challenge · $date';
  }

  @override
  String dailyTimer(String time) {
    return 'Oras: $time';
  }

  @override
  String get dailyDoneTitle => 'Tapos na ang challenge!';

  @override
  String dailyDoneBody(String time) {
    return 'Oras mo ngayon: $time. Bumalik bukas para sa bagong numero.';
  }

  @override
  String get dailyRanking => 'Ranking ngayong araw';

  @override
  String get dailyEmpty => 'Wala pang nakalutas. Ikaw na ang mauna!';

  @override
  String get dailyGuest => 'Mag-sign in para mapasama sa ranking.';

  @override
  String get dailyHintPenalty =>
      'Bawat hint ay nagdadagdag ng 30 s sa oras mo.';

  @override
  String get rankingError =>
      'Hindi ma-load ang ranking. Tingnan ang koneksyon mo.';

  @override
  String get dailyYou => 'ikaw';

  @override
  String get chosenTitle => 'Pumili ng numero';

  @override
  String get chosenField => 'Numero mula 1000 hanggang 9999';

  @override
  String get chosenInvalid => 'Mag-type ng numero mula 1000 hanggang 9999.';

  @override
  String get chosenUnsolvable =>
      'Walang solusyon ang numerong ito sa level na ito. Subukan ang mas madaling level.';

  @override
  String get chosenPlay => 'Laro';

  @override
  String get chosenAgain => 'Pumili ng iba';

  @override
  String get alreadySolvedNoPoints =>
      'Nalutas mo na ang numerong ito, kaya walang bagong puntos.';

  @override
  String pointsMultiplier(int points, int mult) {
    return '+$points puntos (×$mult)';
  }

  @override
  String get hintsOff => 'Walang hint sa mode na ito.';

  @override
  String get toolsLevel => 'Mga tool';

  @override
  String get numberLevelTitle => 'Numero';

  @override
  String get toolsLevelHelp => 'Kung aling mga sign ang puwede mong gamitin.';

  @override
  String get numberLevelHelp =>
      'Gaano kahirap ang numero mismo, batay sa complexity nito.';

  @override
  String get numberAny => 'Kahit ano';

  @override
  String get numberEasy => 'Madali';

  @override
  String get numberIntermediate => 'Katamtaman';

  @override
  String get numberHard => 'Mahirap';

  @override
  String get numberVeryHard => 'Napakahirap';

  @override
  String get numberHardest => 'Pinakamahirap';

  @override
  String complexityRange(int from, int to) {
    return 'Complexity $from–$to';
  }

  @override
  String complexityValue(int value) {
    return 'complexity $value';
  }

  @override
  String get hardestDesc => 'Wala sa listahan ng kilalang simpleng solusyon';

  @override
  String get anyDesc =>
      'Kahit anong numero; sinasabi ng badge kung gaano ito kahirap.';

  @override
  String numbersCount(int count) {
    return '$count numero';
  }

  @override
  String get noneForTools => 'Wala sa mga tool na ito';

  @override
  String numberBonus(int points) {
    return 'Bonus: +$points puntos';
  }

  @override
  String get modeBest => 'Pinakamahusay na sagot';

  @override
  String get modeBestDesc =>
      'Lutasin gamit ang pinakamurang mga sign. Habang papalapit ka sa pinakasimpleng sagot, mas maraming puntos (hanggang 10).';

  @override
  String bestTarget(int target) {
    return 'Layunin: complexity $target';
  }

  @override
  String bestCurrent(int value) {
    return 'Iyo: $value';
  }

  @override
  String get costLabel => 'Halaga ng bawat sign';

  @override
  String get bestOptimal => 'Pinakamainam na sagot!';

  @override
  String bestResult(int value, int target) {
    return 'Ang complexity mo ay $value; ang pinakamahusay na posible ay $target.';
  }

  @override
  String get tryImprove => 'Subukang pagbutihin';
}
