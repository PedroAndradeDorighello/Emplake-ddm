// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Javanese (`jv`).
class AppLocalizationsJv extends AppLocalizations {
  AppLocalizationsJv([String locale = 'jv']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get teamMembers => 'Pedro & Kanca';

  @override
  String get loginSubtitle => 'Gawe persamaan sing bener saka papat angka';

  @override
  String get signInEmail => 'Mlebu nganggo email';

  @override
  String get signIn => 'Mlebu';

  @override
  String get register => 'Daftar';

  @override
  String get orSignInWith => 'Utawa mlebu nganggo';

  @override
  String get signInGoogle => 'Mlebu nganggo Google';

  @override
  String get signOut => 'Metu';

  @override
  String get continueAsGuest => 'Dolanan tanpa akun';

  @override
  String get authFieldsRequired => 'Lebokna email lan tembung sandhi.';

  @override
  String get passwordTooShort => 'Tembung sandhi paling ora 6 karakter.';

  @override
  String get email => 'Email';

  @override
  String get password => 'Tembung sandhi';

  @override
  String get language => 'Basa';

  @override
  String get navGame => 'Dolanan';

  @override
  String get navProgress => 'Kemajuan';

  @override
  String get navHelp => 'Pitulung';

  @override
  String get navSettings => 'Setelan';

  @override
  String get difficulty => 'Tingkat angel';

  @override
  String get easy => 'Gampang';

  @override
  String get intermediate => 'Madya';

  @override
  String get advanced => 'Lanjut';

  @override
  String get hard => 'Angel';

  @override
  String get verify => 'Priksa';

  @override
  String get skip => 'Liwati';

  @override
  String get clear => 'Busak';

  @override
  String get nextPuzzle => 'Terus';

  @override
  String get showSolutionSteps => 'Deleng langkah';

  @override
  String get hideSolutionSteps => 'Dhelikake langkah';

  @override
  String get correct => 'Bener! Persamaane bener.';

  @override
  String get incorrect => 'Durung padha. Coba maneh.';

  @override
  String get nonIntegerDivision =>
      'Pambagian sing ora bunder mung oleh ing tingkat Gampang.';

  @override
  String get invalidExpression => 'Ekspresi ora sah.';

  @override
  String get missingEquals => 'Pasang persis siji tandha padha karo (=).';

  @override
  String get selectSlot =>
      'Tutul celah kanggo milih, banjur tutul tandha. Sampeyan uga bisa nyeret tandha menyang celah. Kanggo mbusak tandha, tutul kaping pindho utawa seret metu saka papan.';

  @override
  String get latexPreview => 'Pratinjau LaTeX';

  @override
  String get copyLatex => 'Salin LaTeX';

  @override
  String get latexCopied => 'LaTeX wis disalin';

  @override
  String get score => 'Skor';

  @override
  String get solvedCount => 'Rampung';

  @override
  String get skippedCount => 'Diliwati';

  @override
  String get noSolvedYet => 'Durung ana teka-teki sing rampung.';

  @override
  String get yourSolution => 'Solusimu';

  @override
  String get noSolutionSaved =>
      'Durung ana solusi sing disimpen kanggo angka iki.';

  @override
  String get tapSolvedHint =>
      'Tutul angka sing wis rampung kanggo ndeleng solusimu.';

  @override
  String get loadingProgress => 'Lagi mbukak kemajuanmu…';

  @override
  String get settingsTitle => 'Setelan';

  @override
  String get themeMode => 'Tema';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Padhang';

  @override
  String get themeDark => 'Peteng';

  @override
  String get fontSize => 'Ukuran aksara';

  @override
  String get fontFamily => 'Aksara';

  @override
  String get seedColor => 'Werna dhasar';

  @override
  String get presetTheme => 'Tema siap';

  @override
  String get schemeStyle => 'Gaya werna';

  @override
  String get moreThemeOptions => 'Pilihan tema liyane';

  @override
  String get schemeTonalSpot => 'Titik tonal';

  @override
  String get schemeFidelity => 'Fidelitas';

  @override
  String get schemeMonochrome => 'Monokrom';

  @override
  String get schemeNeutral => 'Netral';

  @override
  String get schemeVibrant => 'Cerah';

  @override
  String get schemeExpressive => 'Ekspresif';

  @override
  String get schemeContent => 'Konten';

  @override
  String get schemeRainbow => 'Pelangi';

  @override
  String get schemeFruitSalad => 'Salad woh';

  @override
  String get sound => 'Swara';

  @override
  String get soundOn => 'Urip';

  @override
  String get soundOff => 'Mati';

  @override
  String get soundVolume => 'Volume';

  @override
  String get helpTitle => 'Cara dolanan';

  @override
  String get helpBody =>
      'Sampeyan entuk papat angka kanthi urutan iki. Pasang tandha ing celah sadurunge angka kapisan, ing antarane, lan sawise angka pungkasan, nganti loro sisih = padha.\n\n• Tutul celah kanggo milih (celah bakal murub), banjur tutul tandha kanggo masang ing kono. Utawa seret tandha langsung menyang celah.\n• Ekspresi diwiwiti kosong. = ora dipasang ing tengah: pasang ing panggonan sing ndadekake persamaane cocog.\n• Celah kosong nggabungake angka. 3 lan 4 jejer dadi 34.\n• Kanggo mbusak tandha, seret metu saka ekspresi. Wurungake mbalekake owahan pungkasan.\n• Gampang nambahi oyot kuadrat, oyot kubik, faktorial, pangkat, nilai mutlak, bunderan mudhun, lan bunderan munggah. Mung tingkat iki sing ngidini pambagian ora bunder.\n• Madya ngilangi bunderan mudhun lan munggah. Lanjut nyisakake oyot kuadrat, faktorial, lan nilai mutlak. Angel nyisakake +, −, ×, ÷, kurung, lan nilai mutlak.\n• Liwati ngganti angkane. Angka sing wis rampung ora metu maneh.\n• Sampeyan bisa dolanan tanpa akun. Mlebu ing tab Akun kanggo nyimpen kemajuan ing cloud.\n• Mentok? Bohlam menehi nganti 3 pitunjuk; saben pitunjuk nyuda 1 poin kanggo angka kuwi.\n• Ing komputer sampeyan bisa ngetik tandha, nganggo ← → kanggo milih celah, Backspace kanggo mbusak, Ctrl+Z kanggo wurungake, lan Enter kanggo priksa.\n• Ana rong level: Piranti (tandha apa wae sing bisa sampeyan gunakake) lan Angka (sepira angele angka, miturut dhaptar kompleksitas saka profesor). Saben angka nuduhake lencana tingkat angele, lan angka sing luwih angel menehi poin bonus.\n• Tutul kaping pindho tandha ing persamaan kanggo mbusak.\n• Mode Solusi paling apik: saben tandha duwe biaya (+ − 1; × ÷ 2; ** ! √ ∛ lan kurung 3). Saya cilik totale, saya cedhak sampeyan karo solusi sing paling prasaja lan saya akeh poin sing sampeyan entuk.';

  @override
  String get operatorsForLevel => 'Operator tingkat iki';

  @override
  String get puzzleNumber => 'Angka';

  @override
  String get guestBanner =>
      'Dolanan minangka tamu — kemajuan disimpen ing piranti iki lan pindhah menyang akunmu yen sampeyan mlebu.';

  @override
  String get firebaseMissing =>
      'Firebase durung disetel. Nganggo mode tamu offline.';

  @override
  String get fontRoboto => 'Roboto';

  @override
  String get fontGaramond => 'Garamond';

  @override
  String get fontHelvetica => 'Kaya Helvetica';

  @override
  String get fontMono => 'Courier';

  @override
  String get presetOcean => 'Pandhe segara';

  @override
  String get presetEmber => 'Mawa';

  @override
  String get presetForest => 'Alas';

  @override
  String get presetSlate => 'Watu sabak';

  @override
  String get presetCustom => 'Werna dhasar dhewe';

  @override
  String get navAccount => 'Akun';

  @override
  String get accountTitle => 'Akun';

  @override
  String get signedInAs => 'Mlebu minangka';

  @override
  String get guestAccount => 'Tamu';

  @override
  String get guestAccountBody =>
      'Sampeyan dolanan tanpa akun. Mlebu kanggo nyimpen kemajuan ing cloud lan nerusake ing piranti apa wae.';

  @override
  String get signInOrRegister => 'Mlebu utawa gawe akun';

  @override
  String get signOutConfirmTitle => 'Metu?';

  @override
  String get signOutConfirmBody =>
      'Kemajuanmu wis disimpen ing cloud. Sawise metu, sampeyan isih bisa dolanan minangka tamu.';

  @override
  String get cancel => 'Batal';

  @override
  String get undo => 'Wurungake';

  @override
  String get back => 'Bali';

  @override
  String get chooseLanguage => 'Pilih basa';

  @override
  String get signInMethod => 'Cara mlebu';

  @override
  String get methodGoogle => 'Google';

  @override
  String get methodEmail => 'Email lan tembung sandhi';

  @override
  String get loginOptional =>
      'Mlebu iku ora wajib. Gawe akun kanggo nyimpen kemajuanmu ing cloud.';

  @override
  String notEqualValues(String left, String right) {
    return 'Durung padha: sisih kiwa $left lan sisih tengen $right.';
  }

  @override
  String get errorDivByZero => 'Ora entuk dibagi nol.';

  @override
  String get errorNegativeRoot => 'Ana oyot kuadrat saka angka negatif.';

  @override
  String get errorFactorial =>
      'Faktorial (!) mung kanggo angka wutuh saka 0 nganti 20.';

  @override
  String get errorUnbalanced =>
      'Priksa kurung lan garis |: saben sing dibukak kudu ditutup.';

  @override
  String get errorMissingNumber =>
      'Ana tandha sing ora duwe angka ing sandhinge.';

  @override
  String get hint => 'Pitunjuk';

  @override
  String hintTitle(int level, int total) {
    return 'Pitunjuk $level saka $total';
  }

  @override
  String get moreHint => 'Pitunjuk liyane';

  @override
  String get hintCostNote => 'Saben pitunjuk nyuda 1 poin kanggo angka iki.';

  @override
  String get hintNoMore => 'Iki solusi lengkape. Susun banjur tutul Priksa.';

  @override
  String get hintUnavailable => 'Ora ana pitunjuk kanggo angka iki.';

  @override
  String pointsGained(int points) {
    return '+$points poin';
  }

  @override
  String get tutorialStep1Title => 'Papat angkamu';

  @override
  String get tutorialStep1Body =>
      'Angka-angka iki tansah ing urutan iki. Sampeyan mung masang tandha ing celah ing antarane.';

  @override
  String get tutorialStep2Title => 'Pilih celah, banjur tandha';

  @override
  String get tutorialStep2Body =>
      'Tutul celah (celah bakal murub) banjur tutul tandha ing ngisor. Sampeyan uga bisa nyeret tandha langsung menyang celah.';

  @override
  String get tutorialStep3Title => 'Gawe dadi bener';

  @override
  String get tutorialStep3Body =>
      'Pasang siji = supaya loro sisih padha regane, banjur tutul Priksa. Mentok? Nganggo pitunjuk utawa liwati.';

  @override
  String get tutorialNext => 'Sabanjure';

  @override
  String get tutorialDone => 'Ayo dolanan!';

  @override
  String get tutorialSkip => 'Liwati tutorial';

  @override
  String get showTutorial => 'Tampilake tutorial';

  @override
  String get progressByLevel => 'Rampung saben tingkat';

  @override
  String progressLevelCount(int solved, int total) {
    return '$solved saka $total';
  }

  @override
  String get progressMapTitle => 'Peta angka 1000–9999';

  @override
  String get progressMapHint =>
      'Saben kothak iku siji angka. Tutul sing wis rampung kanggo ndeleng solusimu.';

  @override
  String get legendNotYet => 'Durung';

  @override
  String get appearance => 'Tampilan';

  @override
  String get palette => 'Palet';

  @override
  String get presetChalk => 'Papan tulis';

  @override
  String get fontHandwritten => 'Tulisan tangan';

  @override
  String get customColorHint =>
      'Geser ing roda kanggo milih wernamu. Bar ing ngisor ngatur sepira petenge.';

  @override
  String get fontSizePreview => 'Mangkene tampilane tulisan.';

  @override
  String get soundEffects => 'Efek swara';

  @override
  String get music => 'Musik';

  @override
  String get musicOn => 'Uripake musik';

  @override
  String get musicOff => 'Pateni musik';

  @override
  String get modeTitle => 'Mode dolanan';

  @override
  String get modeClassic => 'Klasik';

  @override
  String get modeClassicDesc =>
      'Angka acak miturut tingkatmu. Poin kanggo saben solusi.';

  @override
  String get modeDaily => 'Tantangan saben dina';

  @override
  String get modeDailyDesc =>
      'Angka sing padha kanggo kabeh wong dina iki. Rampungna kanthi cepet supaya munggah peringkat.';

  @override
  String get modeTimeAttack => 'Lawan wektu';

  @override
  String get modeTimeAttackDesc => '3 menit: rampungna angka sakakehe.';

  @override
  String get modeZen => 'Zen';

  @override
  String get modeZenDesc =>
      'Tanpa poin, tanpa kesusu, lan pitunjuk bebas. Mung kanggo latihan.';

  @override
  String get modeChosen => 'Pilih angka';

  @override
  String get modeChosenDesc =>
      'Ketik angka apa wae saka 1000 nganti 9999 banjur coba rampungna.';

  @override
  String get modeStreak => 'Beruntun';

  @override
  String get modeStreakDesc =>
      'Rampungna terus-terusan tanpa nglewati utawa pitunjuk: saben 3 beruntun nikelake poinmu.';

  @override
  String get timeLeft => 'Sisa wektu';

  @override
  String runSolved(int count) {
    return 'Rampung: $count';
  }

  @override
  String get timeUp => 'Wektune entek!';

  @override
  String timeAttackResult(int count) {
    return 'Kowe ngrampungake $count angka sajrone 3 menit.';
  }

  @override
  String bestRun(int count) {
    return 'Rekor: $count';
  }

  @override
  String get playAgain => 'Dolanan maneh';

  @override
  String get backToClassic => 'Bali menyang klasik';

  @override
  String streakLabel(int count, int mult) {
    return 'Beruntun $count · ×$mult';
  }

  @override
  String streakBest(int count) {
    return 'Paling apik: $count';
  }

  @override
  String get zenLabel => 'Mode zen: tanpa poin lan pitunjuk bebas.';

  @override
  String dailyLabel(String date) {
    return 'Tantangan saben dina · $date';
  }

  @override
  String dailyTimer(String time) {
    return 'Wektu: $time';
  }

  @override
  String get dailyDoneTitle => 'Tantangan rampung!';

  @override
  String dailyDoneBody(String time) {
    return 'Wektumu dina iki: $time. Bali sesuk kanggo angka anyar.';
  }

  @override
  String get dailyRanking => 'Peringkat dina iki';

  @override
  String get dailyEmpty => 'Durung ana sing ngrampungake. Dadia sing kapisan!';

  @override
  String get dailyGuest => 'Mlebu akun supaya katon ing peringkat.';

  @override
  String get dailyHintPenalty => 'Saben pitunjuk nambah 30 dtk ing wektumu.';

  @override
  String get rankingError => 'Ora bisa ngemot peringkat. Priksa sambunganmu.';

  @override
  String get dailyYou => 'kowe';

  @override
  String get chosenTitle => 'Pilih angka';

  @override
  String get chosenField => 'Angka 1000 nganti 9999';

  @override
  String get chosenInvalid => 'Ketik angka saka 1000 nganti 9999.';

  @override
  String get chosenUnsolvable =>
      'Angka iki ora duwe solusi ing tingkat iki. Coba tingkat sing luwih gampang.';

  @override
  String get chosenPlay => 'Dolanan';

  @override
  String get chosenAgain => 'Pilih liyane';

  @override
  String get alreadySolvedNoPoints =>
      'Kowe wis tau ngrampungake angka iki, dadi ora ana poin anyar.';

  @override
  String pointsMultiplier(int points, int mult) {
    return '+$points poin (×$mult)';
  }

  @override
  String get hintsOff => 'Ora ana pitunjuk ing mode iki.';

  @override
  String get toolsLevel => 'Piranti';

  @override
  String get numberLevelTitle => 'Angka';

  @override
  String get toolsLevelHelp => 'Tandha apa wae sing bisa sampeyan gunakake.';

  @override
  String get numberLevelHelp =>
      'Sepira angele angka kuwi dhewe, miturut kompleksitase.';

  @override
  String get numberAny => 'Apa wae';

  @override
  String get numberEasy => 'Gampang';

  @override
  String get numberIntermediate => 'Madya';

  @override
  String get numberHard => 'Angel';

  @override
  String get numberVeryHard => 'Angel banget';

  @override
  String get numberHardest => 'Paling angel';

  @override
  String complexityRange(int from, int to) {
    return 'Kompleksitas $from–$to';
  }

  @override
  String complexityValue(int value) {
    return 'kompleksitas $value';
  }

  @override
  String get hardestDesc => 'Ora ana ing dhaptar solusi prasaja sing dikenal';

  @override
  String get anyDesc => 'Angka apa wae; lencana nuduhake sepira angele.';

  @override
  String numbersCount(int count) {
    return '$count angka';
  }

  @override
  String get noneForTools => 'Ora ana nganggo piranti iki';

  @override
  String numberBonus(int points) {
    return 'Bonus: +$points poin';
  }

  @override
  String get modeBest => 'Solusi paling apik';

  @override
  String get modeBestDesc =>
      'Rampungna nganggo tandha sing paling murah. Saya cedhak karo solusi sing paling prasaja, saya akeh poin (nganti 10).';

  @override
  String bestTarget(int target) {
    return 'Target: kompleksitas $target';
  }

  @override
  String bestCurrent(int value) {
    return 'Duweke sampeyan: $value';
  }

  @override
  String get costLabel => 'Biaya saben tandha';

  @override
  String get bestOptimal => 'Solusi optimal!';

  @override
  String bestResult(int value, int target) {
    return 'Kompleksitas sampeyan $value; sing paling apik $target.';
  }

  @override
  String get tryImprove => 'Coba apikake';
}
