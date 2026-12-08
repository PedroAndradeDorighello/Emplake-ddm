// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get teamMembers => 'Pedro & Partner';

  @override
  String get loginSubtitle => 'Twórz prawdziwe równania z czterech cyfr';

  @override
  String get signInEmail => 'Zaloguj się e-mailem';

  @override
  String get signIn => 'Zaloguj się';

  @override
  String get register => 'Zarejestruj się';

  @override
  String get orSignInWith => 'Lub zaloguj się przez';

  @override
  String get signInGoogle => 'Zaloguj się przez Google';

  @override
  String get signOut => 'Wyloguj się';

  @override
  String get continueAsGuest => 'Graj bez konta';

  @override
  String get authFieldsRequired => 'Podaj e-mail i hasło.';

  @override
  String get passwordTooShort => 'Hasło musi mieć co najmniej 6 znaków.';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Hasło';

  @override
  String get language => 'Język';

  @override
  String get navGame => 'Graj';

  @override
  String get navProgress => 'Postępy';

  @override
  String get navHelp => 'Pomoc';

  @override
  String get navSettings => 'Ustawienia';

  @override
  String get difficulty => 'Poziom trudności';

  @override
  String get easy => 'Łatwy';

  @override
  String get intermediate => 'Średni';

  @override
  String get advanced => 'Zaawansowany';

  @override
  String get hard => 'Trudny';

  @override
  String get verify => 'Sprawdź';

  @override
  String get skip => 'Pomiń';

  @override
  String get clear => 'Wyczyść';

  @override
  String get nextPuzzle => 'Dalej';

  @override
  String get showSolutionSteps => 'Pokaż kroki';

  @override
  String get hideSolutionSteps => 'Ukryj kroki';

  @override
  String get correct => 'Dobrze! Równanie jest prawdziwe.';

  @override
  String get incorrect => 'Nie jest równe. Spróbuj ponownie.';

  @override
  String get nonIntegerDivision =>
      'Dzielenie niecałkowite jest dozwolone tylko na poziomie Łatwy.';

  @override
  String get invalidExpression => 'Nieprawidłowe wyrażenie.';

  @override
  String get missingEquals => 'Wstaw dokładnie jeden znak równości (=).';

  @override
  String get selectSlot =>
      'Dotknij luki, aby ją zaznaczyć, a potem dotknij znaku. Możesz też przeciągać znaki do luk. Aby usunąć znak, dotknij go dwukrotnie lub przeciągnij poza planszę.';

  @override
  String get latexPreview => 'Podgląd LaTeX';

  @override
  String get copyLatex => 'Kopiuj LaTeX';

  @override
  String get latexCopied => 'Skopiowano LaTeX';

  @override
  String get score => 'Wynik';

  @override
  String get solvedCount => 'Rozwiązane';

  @override
  String get skippedCount => 'Pominięte';

  @override
  String get noSolvedYet => 'Nie rozwiązano jeszcze żadnej łamigłówki.';

  @override
  String get yourSolution => 'Twoje rozwiązanie';

  @override
  String get noSolutionSaved => 'Brak zapisanego rozwiązania dla tej liczby.';

  @override
  String get tapSolvedHint =>
      'Dotknij rozwiązanej liczby, aby zobaczyć swoje rozwiązanie.';

  @override
  String get loadingProgress => 'Wczytywanie postępów…';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get themeMode => 'Motyw';

  @override
  String get themeSystem => 'Systemowy';

  @override
  String get themeLight => 'Jasny';

  @override
  String get themeDark => 'Ciemny';

  @override
  String get fontSize => 'Rozmiar czcionki';

  @override
  String get fontFamily => 'Czcionka';

  @override
  String get seedColor => 'Kolor bazowy';

  @override
  String get presetTheme => 'Gotowe motywy';

  @override
  String get schemeStyle => 'Styl kolorów';

  @override
  String get moreThemeOptions => 'Więcej opcji motywu';

  @override
  String get schemeTonalSpot => 'Tonalny';

  @override
  String get schemeFidelity => 'Wierny';

  @override
  String get schemeMonochrome => 'Monochromatyczny';

  @override
  String get schemeNeutral => 'Neutralny';

  @override
  String get schemeVibrant => 'Żywy';

  @override
  String get schemeExpressive => 'Ekspresyjny';

  @override
  String get schemeContent => 'Treść';

  @override
  String get schemeRainbow => 'Tęcza';

  @override
  String get schemeFruitSalad => 'Sałatka owocowa';

  @override
  String get sound => 'Dźwięk';

  @override
  String get soundOn => 'Wł.';

  @override
  String get soundOff => 'Wył.';

  @override
  String get soundVolume => 'Głośność';

  @override
  String get helpTitle => 'Jak grać';

  @override
  String get helpBody =>
      'Dostajesz cztery cyfry w tej kolejności. Wstawiaj znaki w luki przed pierwszą cyfrą, między nimi i po ostatniej, aż obie strony = będą równe.\n\n• Dotknij luki, aby ją zaznaczyć (podświetli się), a potem dotknij znaku, aby go tam wstawić. Możesz też przeciągnąć znak prosto do luki.\n• Wyrażenie jest na początku puste. = nie stoi w środku: wstaw je tam, gdzie równość ma sens.\n• Pusta luka łączy cyfry. 3 i 4 obok siebie dają 34.\n• Aby usunąć znak, przeciągnij go poza wyrażenie. Cofnij wycofuje ostatnią zmianę.\n• Łatwy dodaje pierwiastek kwadratowy, pierwiastek sześcienny, silnię, potęgę, wartość bezwzględną, podłogę i sufit. Tylko na tym poziomie dzielenie może być niecałkowite.\n• Średni usuwa podłogę i sufit. Zaawansowany zostawia pierwiastek kwadratowy, silnię i wartość bezwzględną. Trudny zostawia +, −, ×, ÷, nawiasy i wartość bezwzględną.\n• Pomiń zmienia liczbę. Rozwiązane liczby już się nie pojawią.\n• Możesz grać bez konta. Zaloguj się w karcie Konto, aby zapisać postępy w chmurze.\n• Utknąłeś? Żarówka daje do 3 podpowiedzi; każda kosztuje 1 punkt za tę liczbę.\n• Na komputerze możesz wpisywać znaki, wybierać lukę strzałkami ← →, usuwać klawiszem Backspace, cofać przez Ctrl+Z i sprawdzać klawiszem Enter.\n• Są dwa poziomy: Narzędzia (jakich znaków możesz używać) i Liczba (jak trudna jest liczba, według listy złożoności profesora). Każda liczba ma odznakę z poziomem trudności, a trudniejsze liczby dają punkty bonusowe.\n• Dotknij dwukrotnie znaku w równaniu, aby go usunąć.\n• Tryb Najlepsze rozwiązanie: każdy znak ma koszt (+ − 1; × ÷ 2; ** ! √ ∛ i nawiasy 3). Im niższa suma, tym bliżej jesteś najprostszego rozwiązania i tym więcej punktów zdobywasz.';

  @override
  String get operatorsForLevel => 'Operatory na tym poziomie';

  @override
  String get puzzleNumber => 'Liczba';

  @override
  String get guestBanner =>
      'Grasz jako gość — postępy są zapisywane na tym urządzeniu i trafią na Twoje konto po zalogowaniu.';

  @override
  String get firebaseMissing =>
      'Firebase nie jest skonfigurowany. Działa tryb gościa offline.';

  @override
  String get fontRoboto => 'Roboto';

  @override
  String get fontGaramond => 'Garamond';

  @override
  String get fontHelvetica => 'W stylu Helvetica';

  @override
  String get fontMono => 'Courier';

  @override
  String get presetOcean => 'Oceaniczna kuźnia';

  @override
  String get presetEmber => 'Żar';

  @override
  String get presetForest => 'Las';

  @override
  String get presetSlate => 'Łupek';

  @override
  String get presetCustom => 'Własny kolor';

  @override
  String get navAccount => 'Konto';

  @override
  String get accountTitle => 'Konto';

  @override
  String get signedInAs => 'Zalogowano jako';

  @override
  String get guestAccount => 'Gość';

  @override
  String get guestAccountBody =>
      'Grasz bez konta. Zaloguj się, aby zapisać postępy w chmurze i grać dalej na dowolnym urządzeniu.';

  @override
  String get signInOrRegister => 'Zaloguj się lub utwórz konto';

  @override
  String get signOutConfirmTitle => 'Wylogować się?';

  @override
  String get signOutConfirmBody =>
      'Twoje postępy są zapisane w chmurze. Po wylogowaniu będziesz grać dalej jako gość.';

  @override
  String get cancel => 'Anuluj';

  @override
  String get undo => 'Cofnij';

  @override
  String get back => 'Wstecz';

  @override
  String get chooseLanguage => 'Wybierz język';

  @override
  String get signInMethod => 'Metoda logowania';

  @override
  String get methodGoogle => 'Google';

  @override
  String get methodEmail => 'E-mail i hasło';

  @override
  String get loginOptional =>
      'Logowanie jest opcjonalne. Utwórz konto, aby zachować postępy w chmurze.';

  @override
  String notEqualValues(String left, String right) {
    return 'Jeszcze nie równe: lewa strona to $left, a prawa $right.';
  }

  @override
  String get errorDivByZero => 'Dzielenie przez zero jest niedozwolone.';

  @override
  String get errorNegativeRoot =>
      'Jest tu pierwiastek kwadratowy z liczby ujemnej.';

  @override
  String get errorFactorial =>
      'Silnia (!) działa tylko dla liczb całkowitych od 0 do 20.';

  @override
  String get errorUnbalanced =>
      'Sprawdź nawiasy i kreski |: każdy otwarty musi zostać zamknięty.';

  @override
  String get errorMissingNumber => 'Przy jednym ze znaków brakuje liczby.';

  @override
  String get hint => 'Podpowiedź';

  @override
  String hintTitle(int level, int total) {
    return 'Podpowiedź $level z $total';
  }

  @override
  String get moreHint => 'Kolejna podpowiedź';

  @override
  String get hintCostNote => 'Każda podpowiedź kosztuje 1 punkt za tę liczbę.';

  @override
  String get hintNoMore => 'To pełne rozwiązanie. Ułóż je i dotknij Sprawdź.';

  @override
  String get hintUnavailable => 'Brak podpowiedzi dla tej liczby.';

  @override
  String pointsGained(int points) {
    return '+$points pkt';
  }

  @override
  String get tutorialStep1Title => 'Twoje cztery cyfry';

  @override
  String get tutorialStep1Body =>
      'Te cyfry zawsze zostają w tej kolejności. Dodajesz tylko znaki w luki między nimi.';

  @override
  String get tutorialStep2Title => 'Wybierz lukę, potem znak';

  @override
  String get tutorialStep2Body =>
      'Dotknij luki (podświetli się), a potem znaku poniżej. Możesz też przeciągnąć znak prosto do luki.';

  @override
  String get tutorialStep3Title => 'Spraw, by była prawdziwa';

  @override
  String get tutorialStep3Body =>
      'Postaw jeden = tak, by obie strony miały tę samą wartość, i dotknij Sprawdź. Utknąłeś? Użyj podpowiedzi lub pomiń.';

  @override
  String get tutorialNext => 'Dalej';

  @override
  String get tutorialDone => 'Grajmy!';

  @override
  String get tutorialSkip => 'Pomiń samouczek';

  @override
  String get showTutorial => 'Pokaż samouczek';

  @override
  String get progressByLevel => 'Rozwiązane według poziomu';

  @override
  String progressLevelCount(int solved, int total) {
    return '$solved z $total';
  }

  @override
  String get progressMapTitle => 'Mapa liczb 1000–9999';

  @override
  String get progressMapHint =>
      'Każdy kwadrat to liczba. Dotknij rozwiązanej, aby zobaczyć swoje rozwiązanie.';

  @override
  String get legendNotYet => 'Jeszcze nie';

  @override
  String get appearance => 'Wygląd';

  @override
  String get palette => 'Paleta';

  @override
  String get presetChalk => 'Tablica';

  @override
  String get fontHandwritten => 'Odręczna';

  @override
  String get customColorHint =>
      'Przeciągnij po kole, aby wybrać kolor. Pasek poniżej ustala, jak ciemny jest.';

  @override
  String get fontSizePreview => 'Tak będzie wyglądał tekst.';

  @override
  String get soundEffects => 'Efekty dźwiękowe';

  @override
  String get music => 'Muzyka';

  @override
  String get musicOn => 'Włącz muzykę';

  @override
  String get musicOff => 'Wyłącz muzykę';

  @override
  String get modeTitle => 'Tryb gry';

  @override
  String get modeClassic => 'Klasyczny';

  @override
  String get modeClassicDesc =>
      'Losowe liczby na twoim poziomie. Punkty za każde rozwiązanie.';

  @override
  String get modeDaily => 'Wyzwanie dnia';

  @override
  String get modeDailyDesc =>
      'Dziś ta sama liczba dla wszystkich. Rozwiąż ją szybko, by awansować w rankingu.';

  @override
  String get modeTimeAttack => 'Na czas';

  @override
  String get modeTimeAttackDesc => '3 minuty: rozwiąż jak najwięcej liczb.';

  @override
  String get modeZen => 'Zen';

  @override
  String get modeZenDesc =>
      'Bez punktów, bez presji i z darmowymi podpowiedziami. Po prostu ćwicz.';

  @override
  String get modeChosen => 'Wybrana liczba';

  @override
  String get modeChosenDesc =>
      'Wpisz dowolną liczbę od 1000 do 9999 i spróbuj ją rozwiązać.';

  @override
  String get modeStreak => 'Seria';

  @override
  String get modeStreakDesc =>
      'Rozwiązuj po kolei bez pomijania i podpowiedzi: co 3 z rzędu mnożą twoje punkty.';

  @override
  String get timeLeft => 'Pozostały czas';

  @override
  String runSolved(int count) {
    return 'Rozwiązane: $count';
  }

  @override
  String get timeUp => 'Koniec czasu!';

  @override
  String timeAttackResult(int count) {
    return 'Rozwiązane w 3 minuty: $count.';
  }

  @override
  String bestRun(int count) {
    return 'Rekord: $count';
  }

  @override
  String get playAgain => 'Zagraj ponownie';

  @override
  String get backToClassic => 'Wróć do klasycznego';

  @override
  String streakLabel(int count, int mult) {
    return 'Seria $count · ×$mult';
  }

  @override
  String streakBest(int count) {
    return 'Najlepsza: $count';
  }

  @override
  String get zenLabel => 'Tryb zen: bez punktów i z darmowymi podpowiedziami.';

  @override
  String dailyLabel(String date) {
    return 'Wyzwanie dnia · $date';
  }

  @override
  String dailyTimer(String time) {
    return 'Czas: $time';
  }

  @override
  String get dailyDoneTitle => 'Wyzwanie ukończone!';

  @override
  String dailyDoneBody(String time) {
    return 'Twój czas dziś: $time. Wróć jutro po nową liczbę.';
  }

  @override
  String get dailyRanking => 'Dzisiejszy ranking';

  @override
  String get dailyEmpty => 'Nikt jeszcze jej nie rozwiązał. Bądź pierwszy!';

  @override
  String get dailyGuest => 'Zaloguj się, aby trafić do rankingu.';

  @override
  String get dailyHintPenalty =>
      'Każda podpowiedź dodaje 30 s do twojego czasu.';

  @override
  String get rankingError =>
      'Nie udało się wczytać rankingu. Sprawdź połączenie.';

  @override
  String get dailyYou => 'ty';

  @override
  String get chosenTitle => 'Wybierz liczbę';

  @override
  String get chosenField => 'Liczba od 1000 do 9999';

  @override
  String get chosenInvalid => 'Wpisz liczbę od 1000 do 9999.';

  @override
  String get chosenUnsolvable =>
      'Ta liczba nie ma rozwiązania na tym poziomie. Spróbuj łatwiejszego poziomu.';

  @override
  String get chosenPlay => 'Graj';

  @override
  String get chosenAgain => 'Wybierz inną';

  @override
  String get alreadySolvedNoPoints =>
      'Ta liczba była już rozwiązana, więc brak nowych punktów.';

  @override
  String pointsMultiplier(int points, int mult) {
    return '+$points pkt (×$mult)';
  }

  @override
  String get hintsOff => 'Brak podpowiedzi w tym trybie.';

  @override
  String get toolsLevel => 'Narzędzia';

  @override
  String get numberLevelTitle => 'Liczba';

  @override
  String get toolsLevelHelp => 'Jakich znaków możesz używać.';

  @override
  String get numberLevelHelp =>
      'Jak trudna jest sama liczba, według jej złożoności.';

  @override
  String get numberAny => 'Dowolna';

  @override
  String get numberEasy => 'Łatwa';

  @override
  String get numberIntermediate => 'Średnia';

  @override
  String get numberHard => 'Trudna';

  @override
  String get numberVeryHard => 'Bardzo trudna';

  @override
  String get numberHardest => 'Najtrudniejsza';

  @override
  String complexityRange(int from, int to) {
    return 'Złożoność $from–$to';
  }

  @override
  String complexityValue(int value) {
    return 'złożoność $value';
  }

  @override
  String get hardestDesc => 'Brak na liście znanych prostych rozwiązań';

  @override
  String get anyDesc => 'Dowolna liczba; odznaka pokazuje, jak jest trudna.';

  @override
  String numbersCount(int count) {
    return 'Liczb: $count';
  }

  @override
  String get noneForTools => 'Brak przy tych narzędziach';

  @override
  String numberBonus(int points) {
    return 'Bonus: +$points pkt';
  }

  @override
  String get modeBest => 'Najlepsze rozwiązanie';

  @override
  String get modeBestDesc =>
      'Rozwiąż najtańszymi znakami. Im bliżej najprostszego rozwiązania, tym więcej punktów (do 10).';

  @override
  String bestTarget(int target) {
    return 'Cel: złożoność $target';
  }

  @override
  String bestCurrent(int value) {
    return 'Twoja: $value';
  }

  @override
  String get costLabel => 'Koszt każdego znaku';

  @override
  String get bestOptimal => 'Optymalne rozwiązanie!';

  @override
  String bestResult(int value, int target) {
    return 'Twoja złożoność to $value; najlepsza możliwa to $target.';
  }

  @override
  String get tryImprove => 'Spróbuj poprawić';
}
