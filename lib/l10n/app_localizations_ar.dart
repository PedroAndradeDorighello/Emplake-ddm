// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get teamMembers => 'بيدرو وشريكه';

  @override
  String get loginSubtitle => 'كوّن معادلات صحيحة من أربعة أرقام';

  @override
  String get signInEmail => 'تسجيل الدخول بالبريد الإلكتروني';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get register => 'إنشاء حساب';

  @override
  String get orSignInWith => 'أو سجّل الدخول باستخدام';

  @override
  String get signInGoogle => 'تسجيل الدخول باستخدام Google';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get continueAsGuest => 'العب بدون حساب';

  @override
  String get authFieldsRequired => 'أدخل البريد الإلكتروني وكلمة المرور.';

  @override
  String get passwordTooShort =>
      'يجب أن تتكون كلمة المرور من 6 أحرف على الأقل.';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get language => 'اللغة';

  @override
  String get navGame => 'العب';

  @override
  String get navProgress => 'التقدّم';

  @override
  String get navHelp => 'مساعدة';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get difficulty => 'الصعوبة';

  @override
  String get easy => 'سهل';

  @override
  String get intermediate => 'متوسط';

  @override
  String get advanced => 'متقدّم';

  @override
  String get hard => 'صعب';

  @override
  String get verify => 'تحقّق';

  @override
  String get skip => 'تخطي';

  @override
  String get clear => 'مسح';

  @override
  String get nextPuzzle => 'التالي';

  @override
  String get showSolutionSteps => 'إظهار الخطوات';

  @override
  String get hideSolutionSteps => 'إخفاء الخطوات';

  @override
  String get correct => 'صحيح! المعادلة صحيحة.';

  @override
  String get incorrect => 'الطرفان غير متساويين. حاول مرة أخرى.';

  @override
  String get nonIntegerDivision =>
      'القسمة التي لا تعطي عددًا صحيحًا مسموحة فقط في المستوى السهل.';

  @override
  String get invalidExpression => 'تعبير غير صالح.';

  @override
  String get missingEquals => 'ضع علامة يساوي (=) واحدة فقط.';

  @override
  String get selectSlot =>
      'اضغط على فراغ لتحديده، ثم اضغط على علامة. يمكنك أيضًا سحب العلامات إلى الفراغات. لإزالة علامة، اضغط عليها مرتين أو اسحبها خارج اللوحة.';

  @override
  String get latexPreview => 'معاينة LaTeX';

  @override
  String get copyLatex => 'نسخ LaTeX';

  @override
  String get latexCopied => 'تم نسخ LaTeX';

  @override
  String get score => 'النقاط';

  @override
  String get solvedCount => 'المحلولة';

  @override
  String get skippedCount => 'المتخطّاة';

  @override
  String get noSolvedYet => 'لم تحلّ أي لغز بعد.';

  @override
  String get yourSolution => 'حلّك';

  @override
  String get noSolutionSaved => 'لا يوجد حل محفوظ لهذا الرقم.';

  @override
  String get tapSolvedHint => 'اضغط على رقم محلول لعرض حلّك.';

  @override
  String get loadingProgress => 'جارٍ تحميل تقدّمك…';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get themeMode => 'المظهر';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get fontSize => 'حجم الخط';

  @override
  String get fontFamily => 'الخط';

  @override
  String get seedColor => 'اللون الأساسي';

  @override
  String get presetTheme => 'سمات جاهزة';

  @override
  String get schemeStyle => 'نمط الألوان';

  @override
  String get moreThemeOptions => 'المزيد من خيارات المظهر';

  @override
  String get schemeTonalSpot => 'لمسة لونية';

  @override
  String get schemeFidelity => 'مطابق';

  @override
  String get schemeMonochrome => 'أحادي اللون';

  @override
  String get schemeNeutral => 'محايد';

  @override
  String get schemeVibrant => 'زاهٍ';

  @override
  String get schemeExpressive => 'معبّر';

  @override
  String get schemeContent => 'حسب المحتوى';

  @override
  String get schemeRainbow => 'قوس قزح';

  @override
  String get schemeFruitSalad => 'سلطة فواكه';

  @override
  String get sound => 'الصوت';

  @override
  String get soundOn => 'تشغيل';

  @override
  String get soundOff => 'إيقاف';

  @override
  String get soundVolume => 'مستوى الصوت';

  @override
  String get helpTitle => 'طريقة اللعب';

  @override
  String get helpBody =>
      'تحصل على أربعة أرقام بهذا الترتيب. ضع العلامات في الفراغات قبل الرقم الأول وبين الأرقام وبعد الأخير، حتى يتساوى طرفا =.\n\n• اضغط على فراغ لتحديده (سيُضاء)، ثم اضغط على علامة لوضعها فيه. أو اسحب العلامة مباشرة إلى الفراغ.\n• يبدأ التعبير فارغًا. لا توضع = في المنتصف تلقائيًا: ضعها حيث تكون المساواة منطقية.\n• الفراغ المتروك فارغًا يدمج الأرقام. 3 و4 متجاوران يصبحان 34.\n• لإزالة علامة، اسحبها خارج التعبير. زر التراجع يلغي آخر تغيير.\n• المستوى السهل يضيف الجذر التربيعي والجذر التكعيبي والمضروب والأس والقيمة المطلقة والأرضية والسقف. هذا المستوى وحده يسمح بقسمة لا تعطي عددًا صحيحًا.\n• المتوسط يحذف الأرضية والسقف. المتقدّم يُبقي الجذر التربيعي والمضروب والقيمة المطلقة. الصعب يُبقي +، −، ×، ÷، والأقواس والقيمة المطلقة.\n• التخطي يستبدل الرقم. الأرقام المحلولة لا تظهر مرة أخرى.\n• يمكنك اللعب بدون حساب. سجّل الدخول من تبويب الحساب لحفظ تقدّمك في السحابة.\n• عالق؟ يمنحك المصباح حتى 3 تلميحات؛ كل تلميح يكلّف نقطة واحدة على هذا الرقم.\n• على الحاسوب يمكنك كتابة العلامات، واستخدام ← → لاختيار فراغ، وBackspace للحذف، وCtrl+Z للتراجع، وEnter للتحقّق.\n• هناك مستويان: الأدوات (العلامات التي يمكنك استخدامها) والرقم (مدى صعوبة الرقم، حسب قائمة التعقيد التي وضعها الأستاذ). يظهر مع كل رقم شارة بصعوبته، والأرقام الأصعب تمنح نقاطًا إضافية.\n• اضغط مرتين على علامة في المعادلة لإزالتها.\n• وضع أفضل حل: لكل علامة تكلفة (+ − 1؛ × ÷ 2؛ ** ! √ ∛ والأقواس 3). كلما قلّ المجموع، اقتربت من أبسط حل وحصلت على نقاط أكثر.';

  @override
  String get operatorsForLevel => 'عمليات هذا المستوى';

  @override
  String get puzzleNumber => 'الرقم';

  @override
  String get guestBanner =>
      'تلعب كضيف — يُحفظ التقدّم على هذا الجهاز ويُنقل إلى حسابك عند تسجيل الدخول.';

  @override
  String get firebaseMissing =>
      'لم يتم إعداد Firebase. يتم استخدام وضع الضيف دون اتصال.';

  @override
  String get fontRoboto => 'Roboto';

  @override
  String get fontGaramond => 'Garamond';

  @override
  String get fontHelvetica => 'شبيه Helvetica';

  @override
  String get fontMono => 'Courier';

  @override
  String get presetOcean => 'المحيط';

  @override
  String get presetEmber => 'الجمر';

  @override
  String get presetForest => 'الغابة';

  @override
  String get presetSlate => 'الإردواز';

  @override
  String get presetCustom => 'لون مخصص';

  @override
  String get navAccount => 'الحساب';

  @override
  String get accountTitle => 'الحساب';

  @override
  String get signedInAs => 'مسجّل الدخول باسم';

  @override
  String get guestAccount => 'ضيف';

  @override
  String get guestAccountBody =>
      'أنت تلعب بدون حساب. سجّل الدخول لحفظ تقدّمك في السحابة والمتابعة على أي جهاز.';

  @override
  String get signInOrRegister => 'سجّل الدخول أو أنشئ حسابًا';

  @override
  String get signOutConfirmTitle => 'تسجيل الخروج؟';

  @override
  String get signOutConfirmBody =>
      'تقدّمك محفوظ في السحابة. بعد تسجيل الخروج ستواصل اللعب كضيف.';

  @override
  String get cancel => 'إلغاء';

  @override
  String get undo => 'تراجع';

  @override
  String get back => 'رجوع';

  @override
  String get chooseLanguage => 'اختر اللغة';

  @override
  String get signInMethod => 'طريقة تسجيل الدخول';

  @override
  String get methodGoogle => 'Google';

  @override
  String get methodEmail => 'البريد الإلكتروني وكلمة المرور';

  @override
  String get loginOptional =>
      'تسجيل الدخول اختياري. أنشئ حسابًا لحفظ تقدّمك في السحابة.';

  @override
  String notEqualValues(String left, String right) {
    return 'لم يتساويا بعد: الطرف الأيسر $left والطرف الأيمن $right.';
  }

  @override
  String get errorDivByZero => 'القسمة على صفر غير مسموحة.';

  @override
  String get errorNegativeRoot => 'يوجد جذر تربيعي لعدد سالب.';

  @override
  String get errorFactorial =>
      'المضروب (!) يعمل فقط على الأعداد الصحيحة من 0 إلى 20.';

  @override
  String get errorUnbalanced =>
      'تحقّق من الأقواس وعلامات |: كل ما يُفتح يجب أن يُغلق.';

  @override
  String get errorMissingNumber => 'هناك علامة ينقصها رقم بجانبها.';

  @override
  String get hint => 'تلميح';

  @override
  String hintTitle(int level, int total) {
    return 'تلميح $level من $total';
  }

  @override
  String get moreHint => 'تلميح آخر';

  @override
  String get hintCostNote => 'كل تلميح يكلّف نقطة واحدة على هذا الرقم.';

  @override
  String get hintNoMore => 'هذا هو الحل الكامل. كوّنه ثم اضغط تحقّق.';

  @override
  String get hintUnavailable => 'لا يوجد تلميح لهذا الرقم.';

  @override
  String pointsGained(int points) {
    return '+$points نقاط';
  }

  @override
  String get tutorialStep1Title => 'أرقامك الأربعة';

  @override
  String get tutorialStep1Body =>
      'تبقى هذه الأرقام دائمًا بهذا الترتيب. أنت تضيف العلامات فقط في الفراغات بينها.';

  @override
  String get tutorialStep2Title => 'اختر فراغًا ثم علامة';

  @override
  String get tutorialStep2Body =>
      'اضغط على فراغ (سيُضاء) ثم اضغط على علامة بالأسفل. يمكنك أيضًا سحب العلامة مباشرة إلى الفراغ.';

  @override
  String get tutorialStep3Title => 'اجعلها صحيحة';

  @override
  String get tutorialStep3Body =>
      'ضع علامة = واحدة ليصبح للطرفين القيمة نفسها، ثم اضغط تحقّق. عالق؟ استخدم تلميحًا أو تخطَّ.';

  @override
  String get tutorialNext => 'التالي';

  @override
  String get tutorialDone => 'هيا نلعب!';

  @override
  String get tutorialSkip => 'تخطي الشرح';

  @override
  String get showTutorial => 'عرض الشرح';

  @override
  String get progressByLevel => 'المحلولة حسب المستوى';

  @override
  String progressLevelCount(int solved, int total) {
    return '$solved من $total';
  }

  @override
  String get progressMapTitle => 'خريطة الأرقام 1000–9999';

  @override
  String get progressMapHint => 'كل مربع رقم. اضغط على رقم حللته لرؤية حلّك.';

  @override
  String get legendNotYet => 'ليس بعد';

  @override
  String get appearance => 'المظهر';

  @override
  String get palette => 'لوحة الألوان';

  @override
  String get presetChalk => 'السبورة';

  @override
  String get fontHandwritten => 'خط اليد';

  @override
  String get customColorHint =>
      'اسحب على العجلة لاختيار لونك. يحدد الشريط أدناه مدى قتامته.';

  @override
  String get fontSizePreview => 'هكذا سيبدو النص.';

  @override
  String get soundEffects => 'المؤثرات الصوتية';

  @override
  String get music => 'الموسيقى';

  @override
  String get musicOn => 'تشغيل الموسيقى';

  @override
  String get musicOff => 'إيقاف الموسيقى';

  @override
  String get modeTitle => 'وضع اللعب';

  @override
  String get modeClassic => 'كلاسيكي';

  @override
  String get modeClassicDesc => 'أرقام عشوائية بمستواك. نقاط مع كل حل.';

  @override
  String get modeDaily => 'التحدي اليومي';

  @override
  String get modeDailyDesc =>
      'الرقم نفسه للجميع اليوم. حُلّه بسرعة لتتقدّم في الترتيب.';

  @override
  String get modeTimeAttack => 'ضد الساعة';

  @override
  String get modeTimeAttackDesc => '3 دقائق: حُلّ أكبر عدد ممكن من الأرقام.';

  @override
  String get modeZen => 'زِن';

  @override
  String get modeZenDesc => 'بلا نقاط ولا ضغط، والتلميحات مجانية. للتدرّب فقط.';

  @override
  String get modeChosen => 'اختر رقمًا';

  @override
  String get modeChosenDesc => 'اكتب أي رقم من 1000 إلى 9999 وحاول حلّه.';

  @override
  String get modeStreak => 'سلسلة';

  @override
  String get modeStreakDesc =>
      'حُلّ على التوالي دون تخطٍّ أو تلميحات: كل 3 حلول متتالية تضاعف نقاطك.';

  @override
  String get timeLeft => 'الوقت المتبقي';

  @override
  String runSolved(int count) {
    return 'المحلولة: $count';
  }

  @override
  String get timeUp => 'انتهى الوقت!';

  @override
  String timeAttackResult(int count) {
    return 'حللت $count من الأرقام في 3 دقائق.';
  }

  @override
  String bestRun(int count) {
    return 'الرقم القياسي: $count';
  }

  @override
  String get playAgain => 'العب مجددًا';

  @override
  String get backToClassic => 'العودة إلى الكلاسيكي';

  @override
  String streakLabel(int count, int mult) {
    return 'سلسلة $count · ×$mult';
  }

  @override
  String streakBest(int count) {
    return 'الأفضل: $count';
  }

  @override
  String get zenLabel => 'وضع زِن: بلا نقاط والتلميحات مجانية.';

  @override
  String dailyLabel(String date) {
    return 'التحدي اليومي · $date';
  }

  @override
  String dailyTimer(String time) {
    return 'الوقت: $time';
  }

  @override
  String get dailyDoneTitle => 'اكتمل التحدي!';

  @override
  String dailyDoneBody(String time) {
    return 'وقتك اليوم: $time. عُد غدًا لرقم جديد.';
  }

  @override
  String get dailyRanking => 'ترتيب اليوم';

  @override
  String get dailyEmpty => 'لم يحلّه أحد بعد. كن الأول!';

  @override
  String get dailyGuest => 'سجّل الدخول لتظهر في الترتيب.';

  @override
  String get dailyHintPenalty => 'كل تلميح يضيف 30 ث إلى وقتك.';

  @override
  String get rankingError => 'تعذّر تحميل الترتيب. تحقّق من اتصالك.';

  @override
  String get dailyYou => 'أنت';

  @override
  String get chosenTitle => 'اختر رقمًا';

  @override
  String get chosenField => 'رقم من 1000 إلى 9999';

  @override
  String get chosenInvalid => 'اكتب رقمًا من 1000 إلى 9999.';

  @override
  String get chosenUnsolvable =>
      'لا حل لهذا الرقم في هذا المستوى. جرّب مستوى أسهل.';

  @override
  String get chosenPlay => 'العب';

  @override
  String get chosenAgain => 'اختر رقمًا آخر';

  @override
  String get alreadySolvedNoPoints =>
      'سبق أن حللت هذا الرقم، لذا لا نقاط جديدة.';

  @override
  String pointsMultiplier(int points, int mult) {
    return '+$points نقاط (×$mult)';
  }

  @override
  String get hintsOff => 'لا تلميحات في هذا الوضع.';

  @override
  String get toolsLevel => 'الأدوات';

  @override
  String get numberLevelTitle => 'الرقم';

  @override
  String get toolsLevelHelp => 'العلامات التي يمكنك استخدامها.';

  @override
  String get numberLevelHelp => 'مدى صعوبة الرقم نفسه حسب درجة تعقيده.';

  @override
  String get numberAny => 'أيّ رقم';

  @override
  String get numberEasy => 'سهل';

  @override
  String get numberIntermediate => 'متوسط';

  @override
  String get numberHard => 'صعب';

  @override
  String get numberVeryHard => 'صعب جدًا';

  @override
  String get numberHardest => 'الأصعب';

  @override
  String complexityRange(int from, int to) {
    return 'التعقيد $from–$to';
  }

  @override
  String complexityValue(int value) {
    return 'التعقيد $value';
  }

  @override
  String get hardestDesc => 'غير موجود في قائمة الحلول البسيطة المعروفة';

  @override
  String get anyDesc => 'أيّ رقم؛ والشارة تخبرك بمدى صعوبته.';

  @override
  String numbersCount(int count) {
    return '$count رقمًا';
  }

  @override
  String get noneForTools => 'لا يوجد بهذه الأدوات';

  @override
  String numberBonus(int points) {
    return 'مكافأة: +$points نقاط';
  }

  @override
  String get modeBest => 'أفضل حل';

  @override
  String get modeBestDesc =>
      'حلّ بأرخص العلامات. كلما اقتربت من أبسط حل، حصلت على نقاط أكثر (حتى 10).';

  @override
  String bestTarget(int target) {
    return 'الهدف: التعقيد $target';
  }

  @override
  String bestCurrent(int value) {
    return 'حلّك: $value';
  }

  @override
  String get costLabel => 'تكلفة كل علامة';

  @override
  String get bestOptimal => 'حل مثالي!';

  @override
  String bestResult(int value, int target) {
    return 'تعقيدك $value؛ وأفضل ما يمكن هو $target.';
  }

  @override
  String get tryImprove => 'حاول التحسين';
}
