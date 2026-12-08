// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get teamMembers => 'Pedro & Rekan';

  @override
  String get loginSubtitle => 'Buat persamaan yang benar dari empat angka';

  @override
  String get signInEmail => 'Masuk dengan email';

  @override
  String get signIn => 'Masuk';

  @override
  String get register => 'Daftar';

  @override
  String get orSignInWith => 'Atau masuk dengan';

  @override
  String get signInGoogle => 'Masuk dengan Google';

  @override
  String get signOut => 'Keluar';

  @override
  String get continueAsGuest => 'Main tanpa akun';

  @override
  String get authFieldsRequired => 'Masukkan email dan kata sandi.';

  @override
  String get passwordTooShort => 'Kata sandi minimal 6 karakter.';

  @override
  String get email => 'Email';

  @override
  String get password => 'Kata sandi';

  @override
  String get language => 'Bahasa';

  @override
  String get navGame => 'Main';

  @override
  String get navProgress => 'Progres';

  @override
  String get navHelp => 'Bantuan';

  @override
  String get navSettings => 'Setelan';

  @override
  String get difficulty => 'Tingkat kesulitan';

  @override
  String get easy => 'Mudah';

  @override
  String get intermediate => 'Menengah';

  @override
  String get advanced => 'Mahir';

  @override
  String get hard => 'Sulit';

  @override
  String get verify => 'Periksa';

  @override
  String get skip => 'Lewati';

  @override
  String get clear => 'Hapus';

  @override
  String get nextPuzzle => 'Lanjut';

  @override
  String get showSolutionSteps => 'Lihat langkah';

  @override
  String get hideSolutionSteps => 'Sembunyikan langkah';

  @override
  String get correct => 'Benar! Persamaannya tepat.';

  @override
  String get incorrect => 'Belum sama. Coba lagi.';

  @override
  String get nonIntegerDivision =>
      'Pembagian tak bulat hanya boleh di level Mudah.';

  @override
  String get invalidExpression => 'Ekspresi tidak valid.';

  @override
  String get missingEquals => 'Pasang tepat satu tanda sama dengan (=).';

  @override
  String get selectSlot =>
      'Ketuk celah untuk memilihnya, lalu ketuk tanda. Kamu juga bisa menyeret tanda ke celah. Untuk menghapus tanda, ketuk dua kali atau seret keluar papan.';

  @override
  String get latexPreview => 'Pratinjau LaTeX';

  @override
  String get copyLatex => 'Salin LaTeX';

  @override
  String get latexCopied => 'LaTeX disalin';

  @override
  String get score => 'Skor';

  @override
  String get solvedCount => 'Terpecahkan';

  @override
  String get skippedCount => 'Dilewati';

  @override
  String get noSolvedYet => 'Belum ada teka-teki yang terpecahkan.';

  @override
  String get yourSolution => 'Solusimu';

  @override
  String get noSolutionSaved => 'Belum ada solusi tersimpan untuk angka ini.';

  @override
  String get tapSolvedHint =>
      'Ketuk angka yang sudah terpecahkan untuk melihat solusimu.';

  @override
  String get loadingProgress => 'Memuat progresmu…';

  @override
  String get settingsTitle => 'Setelan';

  @override
  String get themeMode => 'Tema';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Terang';

  @override
  String get themeDark => 'Gelap';

  @override
  String get fontSize => 'Ukuran font';

  @override
  String get fontFamily => 'Font';

  @override
  String get seedColor => 'Warna dasar';

  @override
  String get presetTheme => 'Tema siap pakai';

  @override
  String get schemeStyle => 'Gaya warna';

  @override
  String get moreThemeOptions => 'Opsi tema lainnya';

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
  String get schemeFruitSalad => 'Salad buah';

  @override
  String get sound => 'Suara';

  @override
  String get soundOn => 'Aktif';

  @override
  String get soundOff => 'Nonaktif';

  @override
  String get soundVolume => 'Volume';

  @override
  String get helpTitle => 'Cara bermain';

  @override
  String get helpBody =>
      'Kamu mendapat empat angka dengan urutan ini. Pasang tanda di celah sebelum angka pertama, di antara angka, dan setelah angka terakhir, sampai kedua sisi = sama.\n\n• Ketuk celah untuk memilihnya (celah akan menyala), lalu ketuk tanda untuk memasangnya di sana. Atau seret tanda langsung ke celah.\n• Ekspresi dimulai kosong. = tidak diletakkan di tengah: pasang di tempat yang membuat persamaannya masuk akal.\n• Celah kosong menggabungkan angka. 3 dan 4 berdampingan menjadi 34.\n• Untuk menghapus tanda, seret keluar dari ekspresi. Urungkan membatalkan perubahan terakhirmu.\n• Mudah menambahkan akar kuadrat, akar pangkat tiga, faktorial, pangkat, nilai mutlak, pembulatan ke bawah, dan pembulatan ke atas. Hanya level ini yang membolehkan pembagian tak bulat.\n• Menengah menghilangkan pembulatan ke bawah dan ke atas. Mahir menyisakan akar kuadrat, faktorial, dan nilai mutlak. Sulit menyisakan +, −, ×, ÷, tanda kurung, dan nilai mutlak.\n• Lewati mengganti angkanya. Angka yang sudah terpecahkan tidak muncul lagi.\n• Kamu bisa bermain tanpa akun. Masuk di tab Akun untuk menyimpan progres di cloud.\n• Buntu? Bola lampu memberi hingga 3 petunjuk; tiap petunjuk mengurangi 1 poin untuk angka itu.\n• Di komputer kamu bisa mengetik tanda, pakai ← → untuk memilih celah, Backspace untuk menghapus, Ctrl+Z untuk mengurungkan, dan Enter untuk memeriksa.\n• Ada dua level: Alat (tanda apa saja yang boleh kamu pakai) dan Angka (seberapa sulit angkanya, menurut daftar kompleksitas dari profesor). Setiap angka menampilkan lencana tingkat kesulitannya, dan angka yang lebih sulit memberi poin bonus.\n• Ketuk dua kali tanda di persamaan untuk menghapusnya.\n• Mode Solusi terbaik: setiap tanda punya biaya (+ − 1; × ÷ 2; ** ! √ ∛ dan tanda kurung 3). Makin rendah totalnya, makin dekat kamu ke solusi paling sederhana dan makin banyak poin yang kamu dapat.';

  @override
  String get operatorsForLevel => 'Operator level ini';

  @override
  String get puzzleNumber => 'Angka';

  @override
  String get guestBanner =>
      'Bermain sebagai tamu — progres disimpan di perangkat ini dan dipindahkan ke akunmu saat kamu masuk.';

  @override
  String get firebaseMissing =>
      'Firebase belum dikonfigurasi. Menggunakan mode tamu offline.';

  @override
  String get fontRoboto => 'Roboto';

  @override
  String get fontGaramond => 'Garamond';

  @override
  String get fontHelvetica => 'Mirip Helvetica';

  @override
  String get fontMono => 'Courier';

  @override
  String get presetOcean => 'Tempa samudra';

  @override
  String get presetEmber => 'Bara';

  @override
  String get presetForest => 'Hutan';

  @override
  String get presetSlate => 'Batu sabak';

  @override
  String get presetCustom => 'Warna dasar kustom';

  @override
  String get navAccount => 'Akun';

  @override
  String get accountTitle => 'Akun';

  @override
  String get signedInAs => 'Masuk sebagai';

  @override
  String get guestAccount => 'Tamu';

  @override
  String get guestAccountBody =>
      'Kamu bermain tanpa akun. Masuk untuk menyimpan progres di cloud dan lanjut main di perangkat mana pun.';

  @override
  String get signInOrRegister => 'Masuk atau buat akun';

  @override
  String get signOutConfirmTitle => 'Keluar?';

  @override
  String get signOutConfirmBody =>
      'Progresmu tersimpan di cloud. Setelah keluar, kamu tetap bisa bermain sebagai tamu.';

  @override
  String get cancel => 'Batal';

  @override
  String get undo => 'Urungkan';

  @override
  String get back => 'Kembali';

  @override
  String get chooseLanguage => 'Pilih bahasa';

  @override
  String get signInMethod => 'Metode masuk';

  @override
  String get methodGoogle => 'Google';

  @override
  String get methodEmail => 'Email dan kata sandi';

  @override
  String get loginOptional =>
      'Masuk bersifat opsional. Buat akun untuk menyimpan progresmu di cloud.';

  @override
  String notEqualValues(String left, String right) {
    return 'Belum sama: sisi kiri $left dan sisi kanan $right.';
  }

  @override
  String get errorDivByZero => 'Pembagian dengan nol tidak diperbolehkan.';

  @override
  String get errorNegativeRoot => 'Ada akar kuadrat dari bilangan negatif.';

  @override
  String get errorFactorial =>
      'Faktorial (!) hanya berlaku untuk bilangan bulat 0 sampai 20.';

  @override
  String get errorUnbalanced =>
      'Periksa tanda kurung dan garis |: setiap yang dibuka harus ditutup.';

  @override
  String get errorMissingNumber =>
      'Ada tanda yang tidak punya angka di sebelahnya.';

  @override
  String get hint => 'Petunjuk';

  @override
  String hintTitle(int level, int total) {
    return 'Petunjuk $level dari $total';
  }

  @override
  String get moreHint => 'Petunjuk lain';

  @override
  String get hintCostNote => 'Tiap petunjuk mengurangi 1 poin untuk angka ini.';

  @override
  String get hintNoMore => 'Ini solusi lengkapnya. Susun lalu ketuk Periksa.';

  @override
  String get hintUnavailable => 'Tidak ada petunjuk untuk angka ini.';

  @override
  String pointsGained(int points) {
    return '+$points poin';
  }

  @override
  String get tutorialStep1Title => 'Empat angkamu';

  @override
  String get tutorialStep1Body =>
      'Angka-angka ini selalu tetap dalam urutan ini. Kamu hanya menambahkan tanda di celah di antaranya.';

  @override
  String get tutorialStep2Title => 'Pilih celah, lalu tanda';

  @override
  String get tutorialStep2Body =>
      'Ketuk celah (celah akan menyala) lalu ketuk tanda di bawah. Kamu juga bisa menyeret tanda langsung ke celah.';

  @override
  String get tutorialStep3Title => 'Buat jadi benar';

  @override
  String get tutorialStep3Body =>
      'Pasang satu = agar kedua sisi bernilai sama, lalu ketuk Periksa. Buntu? Pakai petunjuk atau lewati.';

  @override
  String get tutorialNext => 'Berikutnya';

  @override
  String get tutorialDone => 'Ayo main!';

  @override
  String get tutorialSkip => 'Lewati tutorial';

  @override
  String get showTutorial => 'Tampilkan tutorial';

  @override
  String get progressByLevel => 'Terpecahkan per level';

  @override
  String progressLevelCount(int solved, int total) {
    return '$solved dari $total';
  }

  @override
  String get progressMapTitle => 'Peta angka 1000–9999';

  @override
  String get progressMapHint =>
      'Setiap kotak adalah satu angka. Ketuk yang sudah terpecahkan untuk melihat solusimu.';

  @override
  String get legendNotYet => 'Belum';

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
      'Geser di roda untuk memilih warnamu. Bilah di bawah mengatur seberapa gelap warnanya.';

  @override
  String get fontSizePreview => 'Beginilah tampilan teksnya.';

  @override
  String get soundEffects => 'Efek suara';

  @override
  String get music => 'Musik';

  @override
  String get musicOn => 'Nyalakan musik';

  @override
  String get musicOff => 'Matikan musik';

  @override
  String get modeTitle => 'Mode permainan';

  @override
  String get modeClassic => 'Klasik';

  @override
  String get modeClassicDesc =>
      'Angka acak sesuai levelmu. Poin untuk setiap solusi.';

  @override
  String get modeDaily => 'Tantangan harian';

  @override
  String get modeDailyDesc =>
      'Angka yang sama untuk semua orang hari ini. Pecahkan dengan cepat untuk naik peringkat.';

  @override
  String get modeTimeAttack => 'Lawan waktu';

  @override
  String get modeTimeAttackDesc => '3 menit: pecahkan angka sebanyak mungkin.';

  @override
  String get modeZen => 'Zen';

  @override
  String get modeZenDesc =>
      'Tanpa poin, tanpa tekanan, dan petunjuk gratis. Sekadar latihan.';

  @override
  String get modeChosen => 'Pilih angka';

  @override
  String get modeChosenDesc =>
      'Ketik angka apa saja dari 1000 sampai 9999 dan coba pecahkan.';

  @override
  String get modeStreak => 'Beruntun';

  @override
  String get modeStreakDesc =>
      'Pecahkan berturut-turut tanpa melewati atau petunjuk: tiap 3 beruntun melipatgandakan poinmu.';

  @override
  String get timeLeft => 'Sisa waktu';

  @override
  String runSolved(int count) {
    return 'Terpecahkan: $count';
  }

  @override
  String get timeUp => 'Waktu habis!';

  @override
  String timeAttackResult(int count) {
    return 'Kamu memecahkan $count angka dalam 3 menit.';
  }

  @override
  String bestRun(int count) {
    return 'Rekor: $count';
  }

  @override
  String get playAgain => 'Main lagi';

  @override
  String get backToClassic => 'Kembali ke klasik';

  @override
  String streakLabel(int count, int mult) {
    return 'Beruntun $count · ×$mult';
  }

  @override
  String streakBest(int count) {
    return 'Terbaik: $count';
  }

  @override
  String get zenLabel => 'Mode zen: tanpa poin dan petunjuk gratis.';

  @override
  String dailyLabel(String date) {
    return 'Tantangan harian · $date';
  }

  @override
  String dailyTimer(String time) {
    return 'Waktu: $time';
  }

  @override
  String get dailyDoneTitle => 'Tantangan selesai!';

  @override
  String dailyDoneBody(String time) {
    return 'Waktumu hari ini: $time. Kembali besok untuk angka baru.';
  }

  @override
  String get dailyRanking => 'Peringkat hari ini';

  @override
  String get dailyEmpty =>
      'Belum ada yang memecahkannya. Jadilah yang pertama!';

  @override
  String get dailyGuest => 'Masuk untuk ikut peringkat.';

  @override
  String get dailyHintPenalty => 'Tiap petunjuk menambah 30 dtk ke waktumu.';

  @override
  String get rankingError => 'Gagal memuat peringkat. Periksa koneksimu.';

  @override
  String get dailyYou => 'kamu';

  @override
  String get chosenTitle => 'Pilih angka';

  @override
  String get chosenField => 'Angka 1000 sampai 9999';

  @override
  String get chosenInvalid => 'Ketik angka dari 1000 sampai 9999.';

  @override
  String get chosenUnsolvable =>
      'Angka ini tidak punya solusi di level ini. Coba level yang lebih mudah.';

  @override
  String get chosenPlay => 'Main';

  @override
  String get chosenAgain => 'Pilih yang lain';

  @override
  String get alreadySolvedNoPoints =>
      'Kamu sudah pernah memecahkan angka ini, jadi tidak ada poin baru.';

  @override
  String pointsMultiplier(int points, int mult) {
    return '+$points poin (×$mult)';
  }

  @override
  String get hintsOff => 'Tidak ada petunjuk di mode ini.';

  @override
  String get toolsLevel => 'Alat';

  @override
  String get numberLevelTitle => 'Angka';

  @override
  String get toolsLevelHelp => 'Tanda apa saja yang boleh kamu pakai.';

  @override
  String get numberLevelHelp =>
      'Seberapa sulit angkanya sendiri, menurut kompleksitasnya.';

  @override
  String get numberAny => 'Apa saja';

  @override
  String get numberEasy => 'Mudah';

  @override
  String get numberIntermediate => 'Menengah';

  @override
  String get numberHard => 'Sulit';

  @override
  String get numberVeryHard => 'Sangat sulit';

  @override
  String get numberHardest => 'Tersulit';

  @override
  String complexityRange(int from, int to) {
    return 'Kompleksitas $from–$to';
  }

  @override
  String complexityValue(int value) {
    return 'kompleksitas $value';
  }

  @override
  String get hardestDesc => 'Tidak ada di daftar solusi sederhana yang dikenal';

  @override
  String get anyDesc =>
      'Angka apa saja; lencananya menunjukkan tingkat kesulitannya.';

  @override
  String numbersCount(int count) {
    return '$count angka';
  }

  @override
  String get noneForTools => 'Tidak ada dengan alat ini';

  @override
  String numberBonus(int points) {
    return 'Bonus: +$points poin';
  }

  @override
  String get modeBest => 'Solusi terbaik';

  @override
  String get modeBestDesc =>
      'Selesaikan dengan tanda termurah. Makin dekat ke solusi paling sederhana, makin banyak poin (hingga 10).';

  @override
  String bestTarget(int target) {
    return 'Target: kompleksitas $target';
  }

  @override
  String bestCurrent(int value) {
    return 'Punyamu: $value';
  }

  @override
  String get costLabel => 'Biaya tiap tanda';

  @override
  String get bestOptimal => 'Solusi optimal!';

  @override
  String bestResult(int value, int target) {
    return 'Kompleksitasmu $value; yang terbaik adalah $target.';
  }

  @override
  String get tryImprove => 'Coba perbaiki';
}
