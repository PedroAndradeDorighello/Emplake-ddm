// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get teamMembers => 'Pedro & Partner';

  @override
  String get loginSubtitle => 'Bilde wahre Gleichungen aus vier Ziffern';

  @override
  String get signInEmail => 'Mit E-Mail anmelden';

  @override
  String get signIn => 'Anmelden';

  @override
  String get register => 'Registrieren';

  @override
  String get orSignInWith => 'Oder anmelden mit';

  @override
  String get signInGoogle => 'Mit Google anmelden';

  @override
  String get signOut => 'Abmelden';

  @override
  String get continueAsGuest => 'Ohne Konto spielen';

  @override
  String get authFieldsRequired => 'Gib E-Mail und Passwort ein.';

  @override
  String get passwordTooShort =>
      'Das Passwort muss mindestens 6 Zeichen lang sein.';

  @override
  String get email => 'E-Mail';

  @override
  String get password => 'Passwort';

  @override
  String get language => 'Sprache';

  @override
  String get navGame => 'Spielen';

  @override
  String get navProgress => 'Fortschritt';

  @override
  String get navHelp => 'Hilfe';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get difficulty => 'Schwierigkeit';

  @override
  String get easy => 'Leicht';

  @override
  String get intermediate => 'Mittel';

  @override
  String get advanced => 'Fortgeschritten';

  @override
  String get hard => 'Schwer';

  @override
  String get verify => 'Prüfen';

  @override
  String get skip => 'Überspringen';

  @override
  String get clear => 'Leeren';

  @override
  String get nextPuzzle => 'Weiter';

  @override
  String get showSolutionSteps => 'Schritte zeigen';

  @override
  String get hideSolutionSteps => 'Schritte ausblenden';

  @override
  String get correct => 'Richtig! Die Gleichung stimmt.';

  @override
  String get incorrect => 'Nicht gleich. Versuch es noch mal.';

  @override
  String get nonIntegerDivision =>
      'Nicht ganzzahlige Division ist nur auf Leicht erlaubt.';

  @override
  String get invalidExpression => 'Ungültiger Ausdruck.';

  @override
  String get missingEquals => 'Setze genau ein Gleichheitszeichen (=).';

  @override
  String get selectSlot =>
      'Tippe auf eine Lücke, um sie auszuwählen, dann auf ein Zeichen. Du kannst Zeichen auch in die Lücken ziehen. Um ein Zeichen zu entfernen, tippe doppelt darauf oder zieh es vom Feld.';

  @override
  String get latexPreview => 'LaTeX-Vorschau';

  @override
  String get copyLatex => 'LaTeX kopieren';

  @override
  String get latexCopied => 'LaTeX kopiert';

  @override
  String get score => 'Punkte';

  @override
  String get solvedCount => 'Gelöst';

  @override
  String get skippedCount => 'Übersprungen';

  @override
  String get noSolvedYet => 'Noch keine Rätsel gelöst.';

  @override
  String get yourSolution => 'Deine Lösung';

  @override
  String get noSolutionSaved => 'Für diese Zahl ist keine Lösung gespeichert.';

  @override
  String get tapSolvedHint =>
      'Tippe auf eine gelöste Zahl, um deine Lösung zu sehen.';

  @override
  String get loadingProgress => 'Fortschritt wird geladen…';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get themeMode => 'Design';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get fontSize => 'Schriftgröße';

  @override
  String get fontFamily => 'Schriftart';

  @override
  String get seedColor => 'Grundfarbe';

  @override
  String get presetTheme => 'Vorlagen';

  @override
  String get schemeStyle => 'Farbstil';

  @override
  String get moreThemeOptions => 'Weitere Design-Optionen';

  @override
  String get schemeTonalSpot => 'Tonal';

  @override
  String get schemeFidelity => 'Originalgetreu';

  @override
  String get schemeMonochrome => 'Monochrom';

  @override
  String get schemeNeutral => 'Neutral';

  @override
  String get schemeVibrant => 'Lebhaft';

  @override
  String get schemeExpressive => 'Ausdrucksstark';

  @override
  String get schemeContent => 'Inhalt';

  @override
  String get schemeRainbow => 'Regenbogen';

  @override
  String get schemeFruitSalad => 'Obstsalat';

  @override
  String get sound => 'Ton';

  @override
  String get soundOn => 'An';

  @override
  String get soundOff => 'Aus';

  @override
  String get soundVolume => 'Lautstärke';

  @override
  String get helpTitle => 'So wird gespielt';

  @override
  String get helpBody =>
      'Du bekommst vier Ziffern in dieser Reihenfolge. Setze Zeichen in die Lücken vor der ersten Ziffer, dazwischen und nach der letzten, bis beide Seiten von = gleich sind.\n\n• Tippe auf eine Lücke, um sie auszuwählen (sie leuchtet auf), dann auf ein Zeichen, um es dort einzusetzen. Oder zieh ein Zeichen direkt in eine Lücke.\n• Der Ausdruck beginnt leer. = steht nicht automatisch in der Mitte: Setze es dort, wo die Gleichung Sinn ergibt.\n• Eine leere Lücke verbindet Ziffern. 3 und 4 nebeneinander ergeben 34.\n• Um ein Zeichen zu entfernen, zieh es aus dem Ausdruck. Rückgängig macht deine letzte Änderung rückgängig.\n• Leicht bietet zusätzlich Quadratwurzel, Kubikwurzel, Fakultät, Potenz, Betrag, Abrunden und Aufrunden. Nur auf dieser Stufe ist eine nicht ganzzahlige Division erlaubt.\n• Mittel lässt Abrunden und Aufrunden weg. Fortgeschritten behält Quadratwurzel, Fakultät und Betrag. Schwer behält +, −, ×, ÷, Klammern und Betrag.\n• Überspringen tauscht die Zahl aus. Gelöste Zahlen kommen nicht wieder.\n• Du kannst ohne Konto spielen. Melde dich im Tab Konto an, um deinen Fortschritt in der Cloud zu speichern.\n• Kommst du nicht weiter? Die Glühbirne gibt bis zu 3 Tipps; jeder kostet 1 Punkt bei dieser Zahl.\n• Am Computer kannst du die Zeichen tippen, mit ← → eine Lücke wählen, mit Backspace löschen, mit Ctrl+Z rückgängig machen und mit Enter prüfen.\n• Es gibt zwei Stufen: Werkzeuge (welche Zeichen du nutzen kannst) und Zahl (wie schwer die Zahl ist, laut der Komplexitätsliste des Professors). Jede Zahl zeigt ein Abzeichen mit ihrer Schwierigkeit, und schwerere Zahlen bringen Bonuspunkte.\n• Tippe doppelt auf ein Zeichen in der Gleichung, um es zu entfernen.\n• Modus Beste Lösung: Jedes Zeichen hat Kosten (+ − 1; × ÷ 2; ** ! √ ∛ und Klammern 3). Je niedriger die Summe, desto näher bist du an der einfachsten Lösung und desto mehr Punkte bekommst du.';

  @override
  String get operatorsForLevel => 'Operatoren dieser Stufe';

  @override
  String get puzzleNumber => 'Zahl';

  @override
  String get guestBanner =>
      'Du spielst als Gast — der Fortschritt bleibt auf diesem Gerät und wird bei der Anmeldung in dein Konto übernommen.';

  @override
  String get firebaseMissing =>
      'Firebase ist nicht konfiguriert. Offline-Gastmodus aktiv.';

  @override
  String get fontRoboto => 'Roboto';

  @override
  String get fontGaramond => 'Garamond';

  @override
  String get fontHelvetica => 'Helvetica-ähnlich';

  @override
  String get fontMono => 'Courier';

  @override
  String get presetOcean => 'Ozeanschmiede';

  @override
  String get presetEmber => 'Glut';

  @override
  String get presetForest => 'Wald';

  @override
  String get presetSlate => 'Schiefer';

  @override
  String get presetCustom => 'Eigene Farbe';

  @override
  String get navAccount => 'Konto';

  @override
  String get accountTitle => 'Konto';

  @override
  String get signedInAs => 'Angemeldet als';

  @override
  String get guestAccount => 'Gast';

  @override
  String get guestAccountBody =>
      'Du spielst ohne Konto. Melde dich an, um deinen Fortschritt in der Cloud zu speichern und auf jedem Gerät weiterzuspielen.';

  @override
  String get signInOrRegister => 'Anmelden oder Konto erstellen';

  @override
  String get signOutConfirmTitle => 'Abmelden?';

  @override
  String get signOutConfirmBody =>
      'Dein Fortschritt ist in der Cloud gespeichert. Nach dem Abmelden spielst du als Gast weiter.';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get undo => 'Rückgängig';

  @override
  String get back => 'Zurück';

  @override
  String get chooseLanguage => 'Sprache wählen';

  @override
  String get signInMethod => 'Anmeldemethode';

  @override
  String get methodGoogle => 'Google';

  @override
  String get methodEmail => 'E-Mail und Passwort';

  @override
  String get loginOptional =>
      'Die Anmeldung ist optional. Erstelle ein Konto, um deinen Fortschritt in der Cloud zu speichern.';

  @override
  String notEqualValues(String left, String right) {
    return 'Noch nicht gleich: links steht $left, rechts $right.';
  }

  @override
  String get errorDivByZero => 'Division durch null ist nicht erlaubt.';

  @override
  String get errorNegativeRoot =>
      'Es gibt eine Quadratwurzel aus einer negativen Zahl.';

  @override
  String get errorFactorial =>
      'Die Fakultät (!) gilt nur für ganze Zahlen von 0 bis 20.';

  @override
  String get errorUnbalanced =>
      'Prüfe die Klammern und | Striche: Jedes, das sich öffnet, muss sich schließen.';

  @override
  String get errorMissingNumber => 'Neben einem Zeichen fehlt eine Zahl.';

  @override
  String get hint => 'Tipp';

  @override
  String hintTitle(int level, int total) {
    return 'Tipp $level von $total';
  }

  @override
  String get moreHint => 'Noch ein Tipp';

  @override
  String get hintCostNote => 'Jeder Tipp kostet 1 Punkt bei dieser Zahl.';

  @override
  String get hintNoMore =>
      'Das ist die vollständige Lösung. Baue sie nach und tippe auf Prüfen.';

  @override
  String get hintUnavailable => 'Für diese Zahl gibt es keinen Tipp.';

  @override
  String pointsGained(int points) {
    return '+$points Punkte';
  }

  @override
  String get tutorialStep1Title => 'Deine vier Ziffern';

  @override
  String get tutorialStep1Body =>
      'Die Ziffern bleiben immer in dieser Reihenfolge. Du setzt nur Zeichen in die Lücken dazwischen.';

  @override
  String get tutorialStep2Title => 'Lücke wählen, dann Zeichen';

  @override
  String get tutorialStep2Body =>
      'Tippe auf eine Lücke (sie leuchtet auf) und dann unten auf ein Zeichen. Du kannst ein Zeichen auch direkt in eine Lücke ziehen.';

  @override
  String get tutorialStep3Title => 'Mach sie wahr';

  @override
  String get tutorialStep3Body =>
      'Setze ein = so, dass beide Seiten gleich sind, und tippe auf Prüfen. Kommst du nicht weiter? Nimm einen Tipp oder überspringe.';

  @override
  String get tutorialNext => 'Weiter';

  @override
  String get tutorialDone => 'Los geht’s!';

  @override
  String get tutorialSkip => 'Tutorial überspringen';

  @override
  String get showTutorial => 'Tutorial anzeigen';

  @override
  String get progressByLevel => 'Gelöst nach Stufe';

  @override
  String progressLevelCount(int solved, int total) {
    return '$solved von $total';
  }

  @override
  String get progressMapTitle => 'Karte der Zahlen 1000–9999';

  @override
  String get progressMapHint =>
      'Jedes Feld ist eine Zahl. Tippe auf eine gelöste, um deine Lösung zu sehen.';

  @override
  String get legendNotYet => 'Noch nicht';

  @override
  String get appearance => 'Darstellung';

  @override
  String get palette => 'Farbpalette';

  @override
  String get presetChalk => 'Tafel';

  @override
  String get fontHandwritten => 'Handschrift';

  @override
  String get customColorHint =>
      'Ziehe auf dem Farbrad, um deine Farbe zu wählen. Der Regler darunter bestimmt, wie dunkel sie ist.';

  @override
  String get fontSizePreview => 'So wird der Text aussehen.';

  @override
  String get soundEffects => 'Soundeffekte';

  @override
  String get music => 'Musik';

  @override
  String get musicOn => 'Musik einschalten';

  @override
  String get musicOff => 'Musik ausschalten';

  @override
  String get modeTitle => 'Spielmodus';

  @override
  String get modeClassic => 'Klassisch';

  @override
  String get modeClassicDesc =>
      'Zufällige Zahlen auf deiner Stufe. Punkte für jede Lösung.';

  @override
  String get modeDaily => 'Tagesaufgabe';

  @override
  String get modeDailyDesc =>
      'Heute für alle dieselbe Zahl. Löse sie schnell, um im Ranking aufzusteigen.';

  @override
  String get modeTimeAttack => 'Gegen die Zeit';

  @override
  String get modeTimeAttackDesc =>
      '3 Minuten: Löse so viele Zahlen wie möglich.';

  @override
  String get modeZen => 'Zen';

  @override
  String get modeZenDesc =>
      'Keine Punkte, kein Druck und freie Tipps. Einfach üben.';

  @override
  String get modeChosen => 'Zahl wählen';

  @override
  String get modeChosenDesc =>
      'Gib eine beliebige Zahl von 1000 bis 9999 ein und versuche, sie zu lösen.';

  @override
  String get modeStreak => 'Serie';

  @override
  String get modeStreakDesc =>
      'Löse nacheinander ohne Überspringen oder Tipps: Alle 3 in Folge vervielfachen deine Punkte.';

  @override
  String get timeLeft => 'Restzeit';

  @override
  String runSolved(int count) {
    return 'Gelöst: $count';
  }

  @override
  String get timeUp => 'Zeit abgelaufen!';

  @override
  String timeAttackResult(int count) {
    return 'Du hast $count Zahlen in 3 Minuten gelöst.';
  }

  @override
  String bestRun(int count) {
    return 'Rekord: $count';
  }

  @override
  String get playAgain => 'Nochmal spielen';

  @override
  String get backToClassic => 'Zurück zu Klassisch';

  @override
  String streakLabel(int count, int mult) {
    return 'Serie $count · ×$mult';
  }

  @override
  String streakBest(int count) {
    return 'Beste: $count';
  }

  @override
  String get zenLabel => 'Zen-Modus: keine Punkte und freie Tipps.';

  @override
  String dailyLabel(String date) {
    return 'Tagesaufgabe · $date';
  }

  @override
  String dailyTimer(String time) {
    return 'Zeit: $time';
  }

  @override
  String get dailyDoneTitle => 'Aufgabe geschafft!';

  @override
  String dailyDoneBody(String time) {
    return 'Deine Zeit heute: $time. Komm morgen für eine neue Zahl wieder.';
  }

  @override
  String get dailyRanking => 'Heutiges Ranking';

  @override
  String get dailyEmpty => 'Noch hat sie niemand gelöst. Sei der Erste!';

  @override
  String get dailyGuest => 'Melde dich an, um ins Ranking zu kommen.';

  @override
  String get dailyHintPenalty => 'Jeder Tipp fügt deiner Zeit 30 s hinzu.';

  @override
  String get rankingError =>
      'Ranking konnte nicht geladen werden. Prüfe deine Verbindung.';

  @override
  String get dailyYou => 'du';

  @override
  String get chosenTitle => 'Zahl wählen';

  @override
  String get chosenField => 'Zahl von 1000 bis 9999';

  @override
  String get chosenInvalid => 'Gib eine Zahl von 1000 bis 9999 ein.';

  @override
  String get chosenUnsolvable =>
      'Diese Zahl hat auf dieser Stufe keine Lösung. Versuch eine leichtere Stufe.';

  @override
  String get chosenPlay => 'Spielen';

  @override
  String get chosenAgain => 'Andere wählen';

  @override
  String get alreadySolvedNoPoints =>
      'Du hattest diese Zahl schon gelöst, daher keine neuen Punkte.';

  @override
  String pointsMultiplier(int points, int mult) {
    return '+$points Punkte (×$mult)';
  }

  @override
  String get hintsOff => 'Keine Tipps in diesem Modus.';

  @override
  String get toolsLevel => 'Werkzeuge';

  @override
  String get numberLevelTitle => 'Zahl';

  @override
  String get toolsLevelHelp => 'Welche Zeichen du nutzen kannst.';

  @override
  String get numberLevelHelp =>
      'Wie schwer die Zahl selbst ist, nach ihrer Komplexität.';

  @override
  String get numberAny => 'Beliebig';

  @override
  String get numberEasy => 'Leicht';

  @override
  String get numberIntermediate => 'Mittel';

  @override
  String get numberHard => 'Schwer';

  @override
  String get numberVeryHard => 'Sehr schwer';

  @override
  String get numberHardest => 'Am schwersten';

  @override
  String complexityRange(int from, int to) {
    return 'Komplexität $from–$to';
  }

  @override
  String complexityValue(int value) {
    return 'Komplexität $value';
  }

  @override
  String get hardestDesc => 'Nicht in der Liste bekannter einfacher Lösungen';

  @override
  String get anyDesc => 'Jede Zahl; das Abzeichen zeigt, wie schwer sie ist.';

  @override
  String numbersCount(int count) {
    return '$count Zahlen';
  }

  @override
  String get noneForTools => 'Keine mit diesen Werkzeugen';

  @override
  String numberBonus(int points) {
    return 'Bonus: +$points Punkte';
  }

  @override
  String get modeBest => 'Beste Lösung';

  @override
  String get modeBestDesc =>
      'Löse mit den günstigsten Zeichen. Je näher du der einfachsten Lösung kommst, desto mehr Punkte (bis zu 10).';

  @override
  String bestTarget(int target) {
    return 'Ziel: Komplexität $target';
  }

  @override
  String bestCurrent(int value) {
    return 'Deine: $value';
  }

  @override
  String get costLabel => 'Kosten je Zeichen';

  @override
  String get bestOptimal => 'Optimale Lösung!';

  @override
  String bestResult(int value, int target) {
    return 'Deine Komplexität ist $value; bestmöglich ist $target.';
  }

  @override
  String get tryImprove => 'Verbessern versuchen';
}
