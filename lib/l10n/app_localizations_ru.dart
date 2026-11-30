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
      'Нажмите на промежуток, чтобы выбрать его, затем нажмите на знак. Знаки можно также перетаскивать в промежутки. Чтобы убрать знак, перетащите его за пределы поля.';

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
      'Вы получаете четыре цифры в заданном порядке. Ставьте знаки в промежутки перед первой цифрой, между цифрами и после последней, пока обе части = не станут равны.\n\n• Нажмите на промежуток, чтобы выбрать его (он подсветится), затем нажмите на знак, чтобы поставить его туда. Или перетащите знак прямо в промежуток.\n• Выражение изначально пустое. = не стоит посередине: ставьте его туда, где равенство имеет смысл.\n• Пустой промежуток соединяет цифры. 3 и 4 рядом дают 34.\n• Чтобы убрать знак, перетащите его за пределы выражения. «Отменить» откатывает последнее изменение.\n• На уровне «Лёгкий» есть квадратный корень, кубический корень, факториал, степень, модуль, округление вниз и вверх. Только на этом уровне допускается нецелое деление.\n• «Средний» убирает округление вниз и вверх. «Продвинутый» оставляет квадратный корень, факториал и модуль. «Сложный» оставляет +, −, ×, ÷, скобки и модуль.\n• «Пропустить» меняет число. Решённые числа больше не появятся.\n• Играть можно без аккаунта. Войдите на вкладке «Аккаунт», чтобы сохранять прогресс в облаке.';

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
}
