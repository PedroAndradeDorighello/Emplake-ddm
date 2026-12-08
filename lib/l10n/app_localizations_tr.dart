// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get teamMembers => 'Pedro & Ortak';

  @override
  String get loginSubtitle => 'Dört rakamla doğru eşitlikler kur';

  @override
  String get signInEmail => 'E-postayla giriş yap';

  @override
  String get signIn => 'Giriş yap';

  @override
  String get register => 'Kaydol';

  @override
  String get orSignInWith => 'Veya şununla giriş yap';

  @override
  String get signInGoogle => 'Google ile giriş yap';

  @override
  String get signOut => 'Çıkış yap';

  @override
  String get continueAsGuest => 'Hesapsız oyna';

  @override
  String get authFieldsRequired => 'E-posta ve şifreyi gir.';

  @override
  String get passwordTooShort => 'Şifre en az 6 karakter olmalı.';

  @override
  String get email => 'E-posta';

  @override
  String get password => 'Şifre';

  @override
  String get language => 'Dil';

  @override
  String get navGame => 'Oyna';

  @override
  String get navProgress => 'İlerleme';

  @override
  String get navHelp => 'Yardım';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get difficulty => 'Zorluk';

  @override
  String get easy => 'Kolay';

  @override
  String get intermediate => 'Orta';

  @override
  String get advanced => 'İleri';

  @override
  String get hard => 'Zor';

  @override
  String get verify => 'Kontrol et';

  @override
  String get skip => 'Atla';

  @override
  String get clear => 'Temizle';

  @override
  String get nextPuzzle => 'İlerle';

  @override
  String get showSolutionSteps => 'Adımları göster';

  @override
  String get hideSolutionSteps => 'Adımları gizle';

  @override
  String get correct => 'Doğru! Eşitlik sağlanıyor.';

  @override
  String get incorrect => 'Eşit değil. Tekrar dene.';

  @override
  String get nonIntegerDivision =>
      'Tam sayı olmayan bölmeye yalnızca Kolay seviyede izin verilir.';

  @override
  String get invalidExpression => 'Geçersiz ifade.';

  @override
  String get missingEquals => 'Tam olarak bir eşittir işareti (=) koy.';

  @override
  String get selectSlot =>
      'Seçmek için bir boşluğa dokun, ardından bir işarete dokun. İşaretleri boşluklara sürükleyebilirsin de. Bir işareti kaldırmak için ona çift dokun veya tahtanın dışına sürükle.';

  @override
  String get latexPreview => 'LaTeX önizleme';

  @override
  String get copyLatex => 'LaTeX\'i kopyala';

  @override
  String get latexCopied => 'LaTeX kopyalandı';

  @override
  String get score => 'Puan';

  @override
  String get solvedCount => 'Çözülen';

  @override
  String get skippedCount => 'Atlanan';

  @override
  String get noSolvedYet => 'Henüz çözülen bulmaca yok.';

  @override
  String get yourSolution => 'Çözümün';

  @override
  String get noSolutionSaved => 'Bu sayı için kayıtlı çözüm yok.';

  @override
  String get tapSolvedHint => 'Çözümünü görmek için çözülmüş bir sayıya dokun.';

  @override
  String get loadingProgress => 'İlerlemen yükleniyor…';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get themeMode => 'Tema';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeDark => 'Koyu';

  @override
  String get fontSize => 'Yazı boyutu';

  @override
  String get fontFamily => 'Yazı tipi';

  @override
  String get seedColor => 'Ana renk';

  @override
  String get presetTheme => 'Hazır temalar';

  @override
  String get schemeStyle => 'Renk stili';

  @override
  String get moreThemeOptions => 'Diğer tema seçenekleri';

  @override
  String get schemeTonalSpot => 'Tonal';

  @override
  String get schemeFidelity => 'Sadık';

  @override
  String get schemeMonochrome => 'Tek renk';

  @override
  String get schemeNeutral => 'Nötr';

  @override
  String get schemeVibrant => 'Canlı';

  @override
  String get schemeExpressive => 'Etkileyici';

  @override
  String get schemeContent => 'İçerik';

  @override
  String get schemeRainbow => 'Gökkuşağı';

  @override
  String get schemeFruitSalad => 'Meyve salatası';

  @override
  String get sound => 'Ses';

  @override
  String get soundOn => 'Açık';

  @override
  String get soundOff => 'Kapalı';

  @override
  String get soundVolume => 'Ses düzeyi';

  @override
  String get helpTitle => 'Nasıl oynanır';

  @override
  String get helpBody =>
      'Bu sırayla dört rakam alırsın. İlk rakamdan önceki, rakamlar arasındaki ve son rakamdan sonraki boşluklara işaretler koy; ta ki = işaretinin iki tarafı eşit olana kadar.\n\n• Seçmek için bir boşluğa dokun (vurgulanır), ardından oraya koymak için bir işarete dokun. Ya da bir işareti doğrudan boşluğa sürükle.\n• İfade boş başlar. = ortada durmaz: eşitliğin anlamlı olduğu yere koy.\n• Boş bir boşluk rakamları birleştirir. Yan yana 3 ve 4, 34 olur.\n• Bir işareti kaldırmak için ifadenin dışına sürükle. Geri al son değişikliğini geri alır.\n• Kolay seviyede karekök, küpkök, faktöriyel, üs, mutlak değer, taban ve tavan vardır. Tam sayı olmayan bölmeye yalnızca bu seviyede izin verilir.\n• Orta seviyede taban ve tavan yoktur. İleri seviyede karekök, faktöriyel ve mutlak değer kalır. Zor seviyede +, −, ×, ÷, parantez ve mutlak değer kalır.\n• Atla sayıyı değiştirir. Çözdüklerin tekrar çıkmaz.\n• Hesapsız oynayabilirsin. İlerlemeni bulutta saklamak için Hesap sekmesinden giriş yap.\n• Takıldın mı? Ampul en fazla 3 ipucu verir; her biri o sayıda 1 puana mal olur.\n• Bilgisayarda işaretleri yazabilir, ← → ile boşluk seçebilir, Backspace ile silebilir, Ctrl+Z ile geri alabilir ve Enter ile kontrol edebilirsin.\n• İki seviye var: Araçlar (hangi işaretleri kullanabileceğin) ve Sayı (profesörün karmaşıklık listesine göre sayının ne kadar zor olduğu). Her sayıda zorluğunu gösteren bir rozet bulunur ve daha zor sayılar bonus puan kazandırır.\n• Denklemdeki bir işareti kaldırmak için ona çift dokun.\n• En iyi çözüm modu: her işaretin bir maliyeti vardır (+ − 1; × ÷ 2; ** ! √ ∛ ve parantezler 3). Toplam ne kadar düşükse en basit çözüme o kadar yakınsın ve o kadar çok puan kazanırsın.';

  @override
  String get operatorsForLevel => 'Bu seviyenin işlemleri';

  @override
  String get puzzleNumber => 'Sayı';

  @override
  String get guestBanner =>
      'Misafir olarak oynuyorsun — ilerleme bu cihazda saklanır ve giriş yaptığında hesabına aktarılır.';

  @override
  String get firebaseMissing =>
      'Firebase yapılandırılmamış. Çevrimdışı misafir modu kullanılıyor.';

  @override
  String get fontRoboto => 'Roboto';

  @override
  String get fontGaramond => 'Garamond';

  @override
  String get fontHelvetica => 'Helvetica benzeri';

  @override
  String get fontMono => 'Courier';

  @override
  String get presetOcean => 'Okyanus ocağı';

  @override
  String get presetEmber => 'Kor';

  @override
  String get presetForest => 'Orman';

  @override
  String get presetSlate => 'Arduvaz';

  @override
  String get presetCustom => 'Özel renk';

  @override
  String get navAccount => 'Hesap';

  @override
  String get accountTitle => 'Hesap';

  @override
  String get signedInAs => 'Giriş yapan';

  @override
  String get guestAccount => 'Misafir';

  @override
  String get guestAccountBody =>
      'Hesapsız oynuyorsun. İlerlemeni bulutta saklamak ve her cihazda devam etmek için giriş yap.';

  @override
  String get signInOrRegister => 'Giriş yap veya hesap oluştur';

  @override
  String get signOutConfirmTitle => 'Çıkış yapılsın mı?';

  @override
  String get signOutConfirmBody =>
      'İlerlemen bulutta kayıtlı. Çıkış yaptıktan sonra misafir olarak oynamaya devam edersin.';

  @override
  String get cancel => 'İptal';

  @override
  String get undo => 'Geri al';

  @override
  String get back => 'Geri';

  @override
  String get chooseLanguage => 'Dil seç';

  @override
  String get signInMethod => 'Giriş yöntemi';

  @override
  String get methodGoogle => 'Google';

  @override
  String get methodEmail => 'E-posta ve şifre';

  @override
  String get loginOptional =>
      'Giriş yapmak isteğe bağlı. İlerlemeni bulutta saklamak için bir hesap oluştur.';

  @override
  String notEqualValues(String left, String right) {
    return 'Henüz eşit değil: sol taraf $left, sağ taraf $right.';
  }

  @override
  String get errorDivByZero => 'Sıfıra bölme yapılamaz.';

  @override
  String get errorNegativeRoot => 'Negatif bir sayının karekökü var.';

  @override
  String get errorFactorial =>
      'Faktöriyel (!) yalnızca 0 ile 20 arasındaki tam sayılarda çalışır.';

  @override
  String get errorUnbalanced =>
      'Parantezleri ve | çizgilerini kontrol et: açılan her biri kapanmalı.';

  @override
  String get errorMissingNumber => 'Bir işaretin yanında sayı eksik.';

  @override
  String get hint => 'İpucu';

  @override
  String hintTitle(int level, int total) {
    return 'İpucu $level/$total';
  }

  @override
  String get moreHint => 'Bir ipucu daha';

  @override
  String get hintCostNote => 'Her ipucu bu sayıda 1 puana mal olur.';

  @override
  String get hintNoMore => 'Bu tam çözüm. Kur ve Kontrol et\'e dokun.';

  @override
  String get hintUnavailable => 'Bu sayı için ipucu yok.';

  @override
  String pointsGained(int points) {
    return '+$points puan';
  }

  @override
  String get tutorialStep1Title => 'Dört rakamın';

  @override
  String get tutorialStep1Body =>
      'Bu rakamlar hep bu sırada kalır. Sen yalnızca aralarındaki boşluklara işaret eklersin.';

  @override
  String get tutorialStep2Title => 'Bir boşluk, sonra bir işaret seç';

  @override
  String get tutorialStep2Body =>
      'Bir boşluğa dokun (yanar) ve alttan bir işarete dokun. Bir işareti doğrudan bir boşluğa da sürükleyebilirsin.';

  @override
  String get tutorialStep3Title => 'Doğru yap';

  @override
  String get tutorialStep3Body =>
      'İki taraf aynı değerde olsun diye bir = koy, sonra Kontrol et\'e dokun. Takıldın mı? İpucu kullan ya da atla.';

  @override
  String get tutorialNext => 'İleri';

  @override
  String get tutorialDone => 'Hadi oynayalım!';

  @override
  String get tutorialSkip => 'Öğreticiyi atla';

  @override
  String get showTutorial => 'Öğreticiyi göster';

  @override
  String get progressByLevel => 'Seviyeye göre çözülenler';

  @override
  String progressLevelCount(int solved, int total) {
    return '$solved/$total';
  }

  @override
  String get progressMapTitle => '1000–9999 sayı haritası';

  @override
  String get progressMapHint =>
      'Her kare bir sayıdır. Çözümünü görmek için çözdüğün birine dokun.';

  @override
  String get legendNotYet => 'Henüz değil';

  @override
  String get appearance => 'Görünüm';

  @override
  String get palette => 'Palet';

  @override
  String get presetChalk => 'Kara tahta';

  @override
  String get fontHandwritten => 'El yazısı';

  @override
  String get customColorHint =>
      'Rengini seçmek için çarkta sürükle. Alttaki çubuk ne kadar koyu olacağını belirler.';

  @override
  String get fontSizePreview => 'Metin böyle görünecek.';

  @override
  String get soundEffects => 'Ses efektleri';

  @override
  String get music => 'Müzik';

  @override
  String get musicOn => 'Müziği aç';

  @override
  String get musicOff => 'Müziği kapat';

  @override
  String get modeTitle => 'Oyun modu';

  @override
  String get modeClassic => 'Klasik';

  @override
  String get modeClassicDesc =>
      'Seviyene göre rastgele sayılar. Her çözüme puan.';

  @override
  String get modeDaily => 'Günlük meydan okuma';

  @override
  String get modeDailyDesc =>
      'Bugün herkes için aynı sayı. Sıralamada yükselmek için hızlı çöz.';

  @override
  String get modeTimeAttack => 'Zamana karşı';

  @override
  String get modeTimeAttackDesc => '3 dakika: çözebildiğin kadar sayı çöz.';

  @override
  String get modeZen => 'Zen';

  @override
  String get modeZenDesc =>
      'Puan yok, baskı yok, ipuçları serbest. Sadece pratik.';

  @override
  String get modeChosen => 'Sayı seç';

  @override
  String get modeChosenDesc =>
      '1000 ile 9999 arasında bir sayı yaz ve çözmeyi dene.';

  @override
  String get modeStreak => 'Seri';

  @override
  String get modeStreakDesc =>
      'Atlamadan ve ipucu almadan art arda çöz: art arda her 3 çözüm puanını katlar.';

  @override
  String get timeLeft => 'Kalan süre';

  @override
  String runSolved(int count) {
    return 'Çözülen: $count';
  }

  @override
  String get timeUp => 'Süre doldu!';

  @override
  String timeAttackResult(int count) {
    return '3 dakikada $count sayı çözdün.';
  }

  @override
  String bestRun(int count) {
    return 'Rekor: $count';
  }

  @override
  String get playAgain => 'Tekrar oyna';

  @override
  String get backToClassic => 'Klasiğe dön';

  @override
  String streakLabel(int count, int mult) {
    return 'Seri $count · ×$mult';
  }

  @override
  String streakBest(int count) {
    return 'En iyi: $count';
  }

  @override
  String get zenLabel => 'Zen modu: puan yok, ipuçları serbest.';

  @override
  String dailyLabel(String date) {
    return 'Günlük meydan okuma · $date';
  }

  @override
  String dailyTimer(String time) {
    return 'Süre: $time';
  }

  @override
  String get dailyDoneTitle => 'Meydan okuma tamamlandı!';

  @override
  String dailyDoneBody(String time) {
    return 'Bugünkü süren: $time. Yeni bir sayı için yarın tekrar gel.';
  }

  @override
  String get dailyRanking => 'Bugünün sıralaması';

  @override
  String get dailyEmpty => 'Henüz kimse çözmedi. İlk sen ol!';

  @override
  String get dailyGuest => 'Sıralamaya girmek için giriş yap.';

  @override
  String get dailyHintPenalty => 'Her ipucu sürene 30 sn ekler.';

  @override
  String get rankingError => 'Sıralama yüklenemedi. Bağlantını kontrol et.';

  @override
  String get dailyYou => 'sen';

  @override
  String get chosenTitle => 'Bir sayı seç';

  @override
  String get chosenField => '1000–9999 arası sayı';

  @override
  String get chosenInvalid => '1000 ile 9999 arasında bir sayı yaz.';

  @override
  String get chosenUnsolvable =>
      'Bu sayının bu seviyede çözümü yok. Daha kolay bir seviye dene.';

  @override
  String get chosenPlay => 'Oyna';

  @override
  String get chosenAgain => 'Başka seç';

  @override
  String get alreadySolvedNoPoints =>
      'Bu sayıyı zaten çözmüştün, bu yüzden yeni puan yok.';

  @override
  String pointsMultiplier(int points, int mult) {
    return '+$points puan (×$mult)';
  }

  @override
  String get hintsOff => 'Bu modda ipucu yok.';

  @override
  String get toolsLevel => 'Araçlar';

  @override
  String get numberLevelTitle => 'Sayı';

  @override
  String get toolsLevelHelp => 'Hangi işaretleri kullanabileceğin.';

  @override
  String get numberLevelHelp =>
      'Sayının kendisinin karmaşıklığına göre ne kadar zor olduğu.';

  @override
  String get numberAny => 'Herhangi';

  @override
  String get numberEasy => 'Kolay';

  @override
  String get numberIntermediate => 'Orta';

  @override
  String get numberHard => 'Zor';

  @override
  String get numberVeryHard => 'Çok zor';

  @override
  String get numberHardest => 'En zor';

  @override
  String complexityRange(int from, int to) {
    return 'Karmaşıklık $from–$to';
  }

  @override
  String complexityValue(int value) {
    return 'karmaşıklık $value';
  }

  @override
  String get hardestDesc => 'Bilinen basit çözümler listesinde yok';

  @override
  String get anyDesc =>
      'Herhangi bir sayı; rozet ne kadar zor olduğunu gösterir.';

  @override
  String numbersCount(int count) {
    return '$count sayı';
  }

  @override
  String get noneForTools => 'Bu araçlarla yok';

  @override
  String numberBonus(int points) {
    return 'Bonus: +$points puan';
  }

  @override
  String get modeBest => 'En iyi çözüm';

  @override
  String get modeBestDesc =>
      'En ucuz işaretlerle çöz. En basit çözüme ne kadar yaklaşırsan o kadar çok puan (en fazla 10).';

  @override
  String bestTarget(int target) {
    return 'Hedef: karmaşıklık $target';
  }

  @override
  String bestCurrent(int value) {
    return 'Seninki: $value';
  }

  @override
  String get costLabel => 'Her işaretin maliyeti';

  @override
  String get bestOptimal => 'En uygun çözüm!';

  @override
  String bestResult(int value, int target) {
    return 'Karmaşıklığın $value; mümkün olan en iyi $target.';
  }

  @override
  String get tryImprove => 'İyileştirmeyi dene';
}
