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
      'Tutul celah kanggo milih, banjur tutul tandha. Sampeyan uga bisa nyeret tandha menyang celah. Seret tandha metu saka papan kanggo mbusak.';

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
      'Sampeyan entuk papat angka kanthi urutan iki. Pasang tandha ing celah sadurunge angka kapisan, ing antarane, lan sawise angka pungkasan, nganti loro sisih = padha.\n\n• Tutul celah kanggo milih (celah bakal murub), banjur tutul tandha kanggo masang ing kono. Utawa seret tandha langsung menyang celah.\n• Ekspresi diwiwiti kosong. = ora dipasang ing tengah: pasang ing panggonan sing ndadekake persamaane cocog.\n• Celah kosong nggabungake angka. 3 lan 4 jejer dadi 34.\n• Kanggo mbusak tandha, seret metu saka ekspresi. Wurungake mbalekake owahan pungkasan.\n• Gampang nambahi oyot kuadrat, oyot kubik, faktorial, pangkat, nilai mutlak, bunderan mudhun, lan bunderan munggah. Mung tingkat iki sing ngidini pambagian ora bunder.\n• Madya ngilangi bunderan mudhun lan munggah. Lanjut nyisakake oyot kuadrat, faktorial, lan nilai mutlak. Angel nyisakake +, −, ×, ÷, kurung, lan nilai mutlak.\n• Liwati ngganti angkane. Angka sing wis rampung ora metu maneh.\n• Sampeyan bisa dolanan tanpa akun. Mlebu ing tab Akun kanggo nyimpen kemajuan ing cloud.';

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
}
