// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get teamMembers => 'Pedro & партнёр';

  @override
  String get loginSubtitle => 'Составляйте верные равенства из четырёх цифр';

  @override
  String get signInEmail => 'Войти по эл. почте';

  @override
  String get signIn => 'Войти';

  @override
  String get register => 'Регистрация';

  @override
  String get orSignInWith => 'Или войти через';

  @override
  String get signInGoogle => 'Войти через Google';

  @override
  String get signOut => 'Выйти';

  @override
  String get continueAsGuest => 'Играть без аккаунта';

  @override
  String get authFieldsRequired => 'Введите эл. почту и пароль.';

  @override
  String get passwordTooShort => 'Пароль должен содержать не менее 6 символов.';

  @override
  String get email => 'Эл. почта';

  @override
  String get password => 'Пароль';

  @override
  String get language => 'Язык';

  @override
  String get navGame => 'Играть';

  @override
  String get navProgress => 'Прогресс';

  @override
  String get navHelp => 'Помощь';

  @override
  String get navSettings => 'Настройки';

  @override
  String get difficulty => 'Сложность';

  @override
  String get easy => 'Лёгкий';

  @override
  String get intermediate => 'Средний';

  @override
  String get advanced => 'Продвинутый';

  @override
  String get hard => 'Сложный';

  @override
  String get verify => 'Проверить';

  @override
  String get skip => 'Пропустить';

  @override
  String get clear => 'Очистить';

  @override
  String get nextPuzzle => 'Далее';

  @override
  String get showSolutionSteps => 'Показать шаги';

  @override
  String get hideSolutionSteps => 'Скрыть шаги';

  @override
  String get correct => 'Верно! Равенство выполняется.';

  @override
  String get incorrect => 'Не равно. Попробуйте ещё раз.';

  @override
  String get nonIntegerDivision =>
      'Нецелое деление разрешено только на уровне «Лёгкий».';

  @override
  String get invalidExpression => 'Неверное выражение.';

  @override
  String get missingEquals => 'Поставьте ровно один знак равенства (=).';

  @override
  String get selectSlot =>
      'Нажмите на промежуток, чтобы выбрать его, затем нажмите на знак. Знаки можно также перетаскивать в промежутки. Чтобы убрать знак, дважды нажмите на него или перетащите за пределы поля.';

  @override
  String get latexPreview => 'Просмотр LaTeX';

  @override
  String get copyLatex => 'Копировать LaTeX';

  @override
  String get latexCopied => 'LaTeX скопирован';

  @override
  String get score => 'Очки';

  @override
  String get solvedCount => 'Решено';

  @override
  String get skippedCount => 'Пропущено';

  @override
  String get noSolvedYet => 'Пока нет решённых задач.';

  @override
  String get yourSolution => 'Ваше решение';

  @override
  String get noSolutionSaved => 'Для этого числа нет сохранённого решения.';

  @override
  String get tapSolvedHint =>
      'Нажмите на решённое число, чтобы увидеть своё решение.';

  @override
  String get loadingProgress => 'Загрузка прогресса…';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get themeMode => 'Тема';

  @override
  String get themeSystem => 'Системная';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get fontSize => 'Размер шрифта';

  @override
  String get fontFamily => 'Шрифт';

  @override
  String get seedColor => 'Базовый цвет';

  @override
  String get presetTheme => 'Готовые темы';

  @override
  String get schemeStyle => 'Цветовой стиль';

  @override
  String get moreThemeOptions => 'Другие настройки темы';

  @override
  String get schemeTonalSpot => 'Тональный';

  @override
  String get schemeFidelity => 'Точный';

  @override
  String get schemeMonochrome => 'Монохромный';

  @override
  String get schemeNeutral => 'Нейтральный';

  @override
  String get schemeVibrant => 'Яркий';

  @override
  String get schemeExpressive => 'Выразительный';

  @override
  String get schemeContent => 'По контенту';

  @override
  String get schemeRainbow => 'Радуга';

  @override
  String get schemeFruitSalad => 'Фруктовый салат';

  @override
  String get sound => 'Звук';

  @override
  String get soundOn => 'Вкл.';

  @override
  String get soundOff => 'Выкл.';

  @override
  String get soundVolume => 'Громкость';

  @override
  String get helpTitle => 'Как играть';

  @override
  String get helpBody =>
      'Вы получаете четыре цифры в заданном порядке. Ставьте знаки в промежутки перед первой цифрой, между цифрами и после последней, пока обе части = не станут равны.\n\n• Нажмите на промежуток, чтобы выбрать его (он подсветится), затем нажмите на знак, чтобы поставить его туда. Или перетащите знак прямо в промежуток.\n• Выражение изначально пустое. = не стоит посередине: ставьте его туда, где равенство имеет смысл.\n• Пустой промежуток соединяет цифры. 3 и 4 рядом дают 34.\n• Чтобы убрать знак, перетащите его за пределы выражения. «Отменить» откатывает последнее изменение.\n• На уровне «Лёгкий» есть квадратный корень, кубический корень, факториал, степень, модуль, округление вниз и вверх. Только на этом уровне допускается нецелое деление.\n• «Средний» убирает округление вниз и вверх. «Продвинутый» оставляет квадратный корень, факториал и модуль. «Сложный» оставляет +, −, ×, ÷, скобки и модуль.\n• «Пропустить» меняет число. Решённые числа больше не появятся.\n• Играть можно без аккаунта. Войдите на вкладке «Аккаунт», чтобы сохранять прогресс в облаке.\n• Застряли? Лампочка даёт до 3 подсказок; каждая стоит 1 очко за это число.\n• На компьютере можно вводить знаки с клавиатуры, выбирать промежуток клавишами ← →, стирать клавишей Backspace, отменять через Ctrl+Z и проверять клавишей Enter.\n• Есть два уровня: Инструменты (какие знаки можно использовать) и Число (насколько сложно число, по списку сложности от профессора). У каждого числа есть значок со сложностью, а за более сложные числа дают бонусные очки.\n• Дважды нажмите на знак в равенстве, чтобы убрать его.\n• Режим «Лучшее решение»: у каждого знака есть стоимость (+ − 1; × ÷ 2; ** ! √ ∛ и скобки 3). Чем меньше сумма, тем ближе вы к самому простому решению и тем больше очков получаете.';

  @override
  String get operatorsForLevel => 'Операторы этого уровня';

  @override
  String get puzzleNumber => 'Число';

  @override
  String get guestBanner =>
      'Вы играете как гость — прогресс хранится на этом устройстве и перейдёт в ваш аккаунт после входа.';

  @override
  String get firebaseMissing =>
      'Firebase не настроен. Используется офлайн-режим гостя.';

  @override
  String get fontRoboto => 'Roboto';

  @override
  String get fontGaramond => 'Garamond';

  @override
  String get fontHelvetica => 'В стиле Helvetica';

  @override
  String get fontMono => 'Courier';

  @override
  String get presetOcean => 'Океанская кузня';

  @override
  String get presetEmber => 'Угли';

  @override
  String get presetForest => 'Лес';

  @override
  String get presetSlate => 'Сланец';

  @override
  String get presetCustom => 'Свой цвет';

  @override
  String get navAccount => 'Аккаунт';

  @override
  String get accountTitle => 'Аккаунт';

  @override
  String get signedInAs => 'Вы вошли как';

  @override
  String get guestAccount => 'Гость';

  @override
  String get guestAccountBody =>
      'Вы играете без аккаунта. Войдите, чтобы сохранять прогресс в облаке и продолжать на любом устройстве.';

  @override
  String get signInOrRegister => 'Войти или создать аккаунт';

  @override
  String get signOutConfirmTitle => 'Выйти?';

  @override
  String get signOutConfirmBody =>
      'Ваш прогресс сохранён в облаке. После выхода вы продолжите играть как гость.';

  @override
  String get cancel => 'Отмена';

  @override
  String get undo => 'Отменить';

  @override
  String get back => 'Назад';

  @override
  String get chooseLanguage => 'Выбрать язык';

  @override
  String get signInMethod => 'Способ входа';

  @override
  String get methodGoogle => 'Google';

  @override
  String get methodEmail => 'Эл. почта и пароль';

  @override
  String get loginOptional =>
      'Вход необязателен. Создайте аккаунт, чтобы хранить прогресс в облаке.';

  @override
  String notEqualValues(String left, String right) {
    return 'Пока не равно: слева $left, справа $right.';
  }

  @override
  String get errorDivByZero => 'Делить на ноль нельзя.';

  @override
  String get errorNegativeRoot =>
      'Здесь квадратный корень из отрицательного числа.';

  @override
  String get errorFactorial =>
      'Факториал (!) работает только для целых чисел от 0 до 20.';

  @override
  String get errorUnbalanced =>
      'Проверьте скобки и черты |: каждая открытая должна закрываться.';

  @override
  String get errorMissingNumber => 'Рядом со знаком не хватает числа.';

  @override
  String get hint => 'Подсказка';

  @override
  String hintTitle(int level, int total) {
    return 'Подсказка $level из $total';
  }

  @override
  String get moreHint => 'Ещё подсказка';

  @override
  String get hintCostNote => 'Каждая подсказка стоит 1 очко за это число.';

  @override
  String get hintNoMore =>
      'Это полное решение. Соберите его и нажмите «Проверить».';

  @override
  String get hintUnavailable => 'Для этого числа нет подсказки.';

  @override
  String pointsGained(int points) {
    return '+$points очк.';
  }

  @override
  String get tutorialStep1Title => 'Ваши четыре цифры';

  @override
  String get tutorialStep1Body =>
      'Эти цифры всегда стоят в этом порядке. Вы только добавляете знаки в промежутки между ними.';

  @override
  String get tutorialStep2Title => 'Выберите промежуток, затем знак';

  @override
  String get tutorialStep2Body =>
      'Нажмите на промежуток (он подсветится), а затем на знак внизу. Можно также перетащить знак прямо в промежуток.';

  @override
  String get tutorialStep3Title => 'Сделайте его верным';

  @override
  String get tutorialStep3Body =>
      'Поставьте один =, чтобы обе части были равны, и нажмите «Проверить». Застряли? Возьмите подсказку или пропустите.';

  @override
  String get tutorialNext => 'Далее';

  @override
  String get tutorialDone => 'Играем!';

  @override
  String get tutorialSkip => 'Пропустить обучение';

  @override
  String get showTutorial => 'Показать обучение';

  @override
  String get progressByLevel => 'Решено по уровням';

  @override
  String progressLevelCount(int solved, int total) {
    return '$solved из $total';
  }

  @override
  String get progressMapTitle => 'Карта чисел 1000–9999';

  @override
  String get progressMapHint =>
      'Каждая клетка — число. Нажмите на решённое, чтобы увидеть своё решение.';

  @override
  String get legendNotYet => 'Пока нет';

  @override
  String get appearance => 'Оформление';

  @override
  String get palette => 'Палитра';

  @override
  String get presetChalk => 'Школьная доска';

  @override
  String get fontHandwritten => 'Рукописный';

  @override
  String get customColorHint =>
      'Проведите по кругу, чтобы выбрать цвет. Полоса ниже задаёт его яркость.';

  @override
  String get fontSizePreview => 'Так будет выглядеть текст.';

  @override
  String get soundEffects => 'Звуковые эффекты';

  @override
  String get music => 'Музыка';

  @override
  String get musicOn => 'Включить музыку';

  @override
  String get musicOff => 'Выключить музыку';

  @override
  String get modeTitle => 'Режим игры';

  @override
  String get modeClassic => 'Классика';

  @override
  String get modeClassicDesc =>
      'Случайные числа вашего уровня. Очки за каждое решение.';

  @override
  String get modeDaily => 'Задача дня';

  @override
  String get modeDailyDesc =>
      'Сегодня одно число для всех. Решите быстрее, чтобы подняться в рейтинге.';

  @override
  String get modeTimeAttack => 'На время';

  @override
  String get modeTimeAttackDesc => '3 минуты: решите как можно больше чисел.';

  @override
  String get modeZen => 'Дзен';

  @override
  String get modeZenDesc =>
      'Без очков, без спешки и со свободными подсказками. Просто практика.';

  @override
  String get modeChosen => 'Своё число';

  @override
  String get modeChosenDesc =>
      'Введите любое число от 1000 до 9999 и попробуйте решить.';

  @override
  String get modeStreak => 'Серия';

  @override
  String get modeStreakDesc =>
      'Решайте подряд без пропусков и подсказок: каждые 3 подряд умножают ваши очки.';

  @override
  String get timeLeft => 'Осталось времени';

  @override
  String runSolved(int count) {
    return 'Решено: $count';
  }

  @override
  String get timeUp => 'Время вышло!';

  @override
  String timeAttackResult(int count) {
    return 'Решено за 3 минуты: $count.';
  }

  @override
  String bestRun(int count) {
    return 'Рекорд: $count';
  }

  @override
  String get playAgain => 'Играть снова';

  @override
  String get backToClassic => 'Вернуться к классике';

  @override
  String streakLabel(int count, int mult) {
    return 'Серия $count · ×$mult';
  }

  @override
  String streakBest(int count) {
    return 'Лучшая: $count';
  }

  @override
  String get zenLabel => 'Режим дзен: без очков и со свободными подсказками.';

  @override
  String dailyLabel(String date) {
    return 'Задача дня · $date';
  }

  @override
  String dailyTimer(String time) {
    return 'Время: $time';
  }

  @override
  String get dailyDoneTitle => 'Задача решена!';

  @override
  String dailyDoneBody(String time) {
    return 'Ваше время сегодня: $time. Возвращайтесь завтра за новым числом.';
  }

  @override
  String get dailyRanking => 'Рейтинг дня';

  @override
  String get dailyEmpty => 'Пока никто не решил. Будьте первым!';

  @override
  String get dailyGuest => 'Войдите, чтобы попасть в рейтинг.';

  @override
  String get dailyHintPenalty =>
      'Каждая подсказка добавляет 30 с к вашему времени.';

  @override
  String get rankingError =>
      'Не удалось загрузить рейтинг. Проверьте подключение.';

  @override
  String get dailyYou => 'вы';

  @override
  String get chosenTitle => 'Выберите число';

  @override
  String get chosenField => 'Число от 1000 до 9999';

  @override
  String get chosenInvalid => 'Введите число от 1000 до 9999.';

  @override
  String get chosenUnsolvable =>
      'У этого числа нет решения на этом уровне. Попробуйте уровень полегче.';

  @override
  String get chosenPlay => 'Играть';

  @override
  String get chosenAgain => 'Выбрать другое';

  @override
  String get alreadySolvedNoPoints =>
      'Вы уже решали это число, поэтому новых очков нет.';

  @override
  String pointsMultiplier(int points, int mult) {
    return '+$points очк. (×$mult)';
  }

  @override
  String get hintsOff => 'В этом режиме подсказок нет.';

  @override
  String get toolsLevel => 'Инструменты';

  @override
  String get numberLevelTitle => 'Число';

  @override
  String get toolsLevelHelp => 'Какие знаки можно использовать.';

  @override
  String get numberLevelHelp =>
      'Насколько сложно само число, по его сложности.';

  @override
  String get numberAny => 'Любое';

  @override
  String get numberEasy => 'Лёгкое';

  @override
  String get numberIntermediate => 'Среднее';

  @override
  String get numberHard => 'Сложное';

  @override
  String get numberVeryHard => 'Очень сложное';

  @override
  String get numberHardest => 'Сложнейшее';

  @override
  String complexityRange(int from, int to) {
    return 'Сложность $from–$to';
  }

  @override
  String complexityValue(int value) {
    return 'сложность $value';
  }

  @override
  String get hardestDesc => 'Нет в списке известных простых решений';

  @override
  String get anyDesc => 'Любое число; значок покажет, насколько оно сложное.';

  @override
  String numbersCount(int count) {
    return 'Чисел: $count';
  }

  @override
  String get noneForTools => 'Нет с этими инструментами';

  @override
  String numberBonus(int points) {
    return 'Бонус: +$points очк.';
  }

  @override
  String get modeBest => 'Лучшее решение';

  @override
  String get modeBestDesc =>
      'Решайте самыми дешёвыми знаками. Чем ближе к самому простому решению, тем больше очков (до 10).';

  @override
  String bestTarget(int target) {
    return 'Цель: сложность $target';
  }

  @override
  String bestCurrent(int value) {
    return 'Ваша: $value';
  }

  @override
  String get costLabel => 'Стоимость каждого знака';

  @override
  String get bestOptimal => 'Оптимальное решение!';

  @override
  String bestResult(int value, int target) {
    return 'Ваша сложность — $value; наилучшая возможная — $target.';
  }

  @override
  String get tryImprove => 'Попробовать улучшить';
}
