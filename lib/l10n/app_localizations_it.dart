// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get teamMembers => 'Pedro & Partner';

  @override
  String get loginSubtitle => 'Crea uguaglianze vere con quattro cifre';

  @override
  String get signInEmail => 'Accedi con email';

  @override
  String get signIn => 'Accedi';

  @override
  String get register => 'Registrati';

  @override
  String get orSignInWith => 'Oppure accedi con';

  @override
  String get signInGoogle => 'Accedi con Google';

  @override
  String get signOut => 'Esci';

  @override
  String get continueAsGuest => 'Gioca senza account';

  @override
  String get authFieldsRequired => 'Inserisci email e password.';

  @override
  String get passwordTooShort => 'La password deve avere almeno 6 caratteri.';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get language => 'Lingua';

  @override
  String get navGame => 'Gioca';

  @override
  String get navProgress => 'Progressi';

  @override
  String get navHelp => 'Aiuto';

  @override
  String get navSettings => 'Impostazioni';

  @override
  String get difficulty => 'Difficoltà';

  @override
  String get easy => 'Facile';

  @override
  String get intermediate => 'Intermedio';

  @override
  String get advanced => 'Avanzato';

  @override
  String get hard => 'Difficile';

  @override
  String get verify => 'Verifica';

  @override
  String get skip => 'Salta';

  @override
  String get clear => 'Cancella';

  @override
  String get nextPuzzle => 'Avanti';

  @override
  String get showSolutionSteps => 'Mostra passaggi';

  @override
  String get hideSolutionSteps => 'Nascondi passaggi';

  @override
  String get correct => 'Esatto! L\'uguaglianza è vera.';

  @override
  String get incorrect => 'Non è uguale. Riprova.';

  @override
  String get nonIntegerDivision =>
      'La divisione non intera è consentita solo in Facile.';

  @override
  String get invalidExpression => 'Espressione non valida.';

  @override
  String get missingEquals => 'Inserisci esattamente un segno di uguale (=).';

  @override
  String get selectSlot =>
      'Tocca uno spazio per selezionarlo, poi tocca un segno. Puoi anche trascinare i segni negli spazi. Per rimuovere un segno, toccalo due volte o trascinalo fuori dal tabellone.';

  @override
  String get latexPreview => 'Anteprima LaTeX';

  @override
  String get copyLatex => 'Copia LaTeX';

  @override
  String get latexCopied => 'LaTeX copiato';

  @override
  String get score => 'Punteggio';

  @override
  String get solvedCount => 'Risolti';

  @override
  String get skippedCount => 'Saltati';

  @override
  String get noSolvedYet => 'Nessun enigma risolto finora.';

  @override
  String get yourSolution => 'La tua soluzione';

  @override
  String get noSolutionSaved => 'Nessuna soluzione salvata per questo numero.';

  @override
  String get tapSolvedHint =>
      'Tocca un numero risolto per vedere la tua soluzione.';

  @override
  String get loadingProgress => 'Caricamento dei progressi…';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get themeMode => 'Tema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeDark => 'Scuro';

  @override
  String get fontSize => 'Dimensione testo';

  @override
  String get fontFamily => 'Carattere';

  @override
  String get seedColor => 'Colore base';

  @override
  String get presetTheme => 'Temi predefiniti';

  @override
  String get schemeStyle => 'Stile colori';

  @override
  String get moreThemeOptions => 'Altre opzioni del tema';

  @override
  String get schemeTonalSpot => 'Tonale';

  @override
  String get schemeFidelity => 'Fedeltà';

  @override
  String get schemeMonochrome => 'Monocromatico';

  @override
  String get schemeNeutral => 'Neutro';

  @override
  String get schemeVibrant => 'Vivace';

  @override
  String get schemeExpressive => 'Espressivo';

  @override
  String get schemeContent => 'Contenuto';

  @override
  String get schemeRainbow => 'Arcobaleno';

  @override
  String get schemeFruitSalad => 'Macedonia';

  @override
  String get sound => 'Audio';

  @override
  String get soundOn => 'Attivo';

  @override
  String get soundOff => 'Disattivo';

  @override
  String get soundVolume => 'Volume';

  @override
  String get helpTitle => 'Come si gioca';

  @override
  String get helpBody =>
      'Ricevi quattro cifre in quest\'ordine. Metti dei segni negli spazi prima della prima cifra, tra le cifre e dopo l\'ultima, finché i due lati di = non sono uguali.\n\n• Tocca uno spazio per selezionarlo (si illumina), poi tocca un segno per inserirlo lì. Oppure trascina un segno direttamente in uno spazio.\n• L\'espressione parte vuota. L\'= non è al centro: mettilo dove l\'uguaglianza ha senso.\n• Uno spazio vuoto unisce le cifre. 3 e 4 affiancati formano 34.\n• Per rimuovere un segno, trascinalo fuori dall\'espressione. Annulla toglie l\'ultima modifica.\n• Facile aggiunge radice quadrata, radice cubica, fattoriale, potenza, valore assoluto, parte intera inferiore e superiore. Solo questo livello consente una divisione non intera.\n• Intermedio toglie le parti intere. Avanzato tiene radice quadrata, fattoriale e valore assoluto. Difficile tiene +, −, ×, ÷, parentesi e valore assoluto.\n• Salta cambia il numero. Quelli già risolti non ricompaiono.\n• Puoi giocare senza account. Accedi dalla scheda Account per salvare i progressi nel cloud.\n• Bloccato? La lampadina offre fino a 3 suggerimenti; ognuno costa 1 punto su quel numero.\n• Al computer puoi digitare i segni, usare ← → per scegliere uno spazio, Backspace per cancellare, Ctrl+Z per annullare e Enter per verificare.\n• Ci sono due livelli: Strumenti (quali segni puoi usare) e Numero (quanto è difficile il numero, secondo l’elenco di complessità del professore). Ogni numero mostra un badge con la sua difficoltà, e i numeri più difficili danno punti bonus.\n• Tocca due volte un segno nell’equazione per rimuoverlo.\n• Modalità Soluzione migliore: ogni segno ha un costo (+ − 1; × ÷ 2; ** ! √ ∛ e parentesi 3). Più basso è il totale, più sei vicino alla soluzione più semplice e più punti ottieni.';

  @override
  String get operatorsForLevel => 'Operatori di questo livello';

  @override
  String get puzzleNumber => 'Numero';

  @override
  String get guestBanner =>
      'Stai giocando come ospite — i progressi restano su questo dispositivo e passano al tuo account quando accedi.';

  @override
  String get firebaseMissing =>
      'Firebase non è configurato. Modalità ospite offline.';

  @override
  String get fontRoboto => 'Roboto';

  @override
  String get fontGaramond => 'Garamond';

  @override
  String get fontHelvetica => 'Stile Helvetica';

  @override
  String get fontMono => 'Courier';

  @override
  String get presetOcean => 'Fucina oceanica';

  @override
  String get presetEmber => 'Brace';

  @override
  String get presetForest => 'Foresta';

  @override
  String get presetSlate => 'Ardesia';

  @override
  String get presetCustom => 'Colore personale';

  @override
  String get navAccount => 'Account';

  @override
  String get accountTitle => 'Account';

  @override
  String get signedInAs => 'Accesso come';

  @override
  String get guestAccount => 'Ospite';

  @override
  String get guestAccountBody =>
      'Stai giocando senza account. Accedi per salvare i progressi nel cloud e continuare su qualsiasi dispositivo.';

  @override
  String get signInOrRegister => 'Accedi o crea un account';

  @override
  String get signOutConfirmTitle => 'Uscire?';

  @override
  String get signOutConfirmBody =>
      'I tuoi progressi sono salvati nel cloud. Dopo l\'uscita continuerai a giocare come ospite.';

  @override
  String get cancel => 'Annulla';

  @override
  String get undo => 'Annulla';

  @override
  String get back => 'Indietro';

  @override
  String get chooseLanguage => 'Scegli la lingua';

  @override
  String get signInMethod => 'Metodo di accesso';

  @override
  String get methodGoogle => 'Google';

  @override
  String get methodEmail => 'Email e password';

  @override
  String get loginOptional =>
      'L\'accesso è facoltativo. Crea un account per conservare i progressi nel cloud.';

  @override
  String notEqualValues(String left, String right) {
    return 'Non ancora uguale: a sinistra fa $left e a destra $right.';
  }

  @override
  String get errorDivByZero => 'La divisione per zero non è consentita.';

  @override
  String get errorNegativeRoot =>
      'C’è una radice quadrata di un numero negativo.';

  @override
  String get errorFactorial =>
      'Il fattoriale (!) vale solo per numeri interi da 0 a 20.';

  @override
  String get errorUnbalanced =>
      'Controlla le parentesi e le barre |: ognuna che si apre deve chiudersi.';

  @override
  String get errorMissingNumber => 'Manca un numero accanto a un segno.';

  @override
  String get hint => 'Suggerimento';

  @override
  String hintTitle(int level, int total) {
    return 'Suggerimento $level di $total';
  }

  @override
  String get moreHint => 'Un altro suggerimento';

  @override
  String get hintCostNote =>
      'Ogni suggerimento costa 1 punto su questo numero.';

  @override
  String get hintNoMore =>
      'Questa è la soluzione completa. Ricostruiscila e tocca Verifica.';

  @override
  String get hintUnavailable =>
      'Nessun suggerimento disponibile per questo numero.';

  @override
  String pointsGained(int points) {
    return '+$points punti';
  }

  @override
  String get tutorialStep1Title => 'Le tue quattro cifre';

  @override
  String get tutorialStep1Body =>
      'Queste cifre restano sempre in questo ordine. Aggiungi solo segni negli spazi tra di esse.';

  @override
  String get tutorialStep2Title => 'Scegli uno spazio, poi un segno';

  @override
  String get tutorialStep2Body =>
      'Tocca uno spazio (si illumina) e poi un segno qui sotto. Puoi anche trascinare un segno direttamente in uno spazio.';

  @override
  String get tutorialStep3Title => 'Rendila vera';

  @override
  String get tutorialStep3Body =>
      'Metti un = in modo che i due lati abbiano lo stesso valore, poi tocca Verifica. Bloccato? Usa un suggerimento o salta.';

  @override
  String get tutorialNext => 'Avanti';

  @override
  String get tutorialDone => 'Giochiamo!';

  @override
  String get tutorialSkip => 'Salta il tutorial';

  @override
  String get showTutorial => 'Mostra tutorial';

  @override
  String get progressByLevel => 'Risolti per livello';

  @override
  String progressLevelCount(int solved, int total) {
    return '$solved di $total';
  }

  @override
  String get progressMapTitle => 'Mappa dei numeri 1000–9999';

  @override
  String get progressMapHint =>
      'Ogni quadrato è un numero. Toccane uno risolto per vedere la tua soluzione.';

  @override
  String get legendNotYet => 'Non ancora';

  @override
  String get appearance => 'Aspetto';

  @override
  String get palette => 'Tavolozza';

  @override
  String get presetChalk => 'Lavagna';

  @override
  String get fontHandwritten => 'Scritta a mano';

  @override
  String get customColorHint =>
      'Trascina sulla ruota per scegliere il tuo colore. La barra sotto ne regola l\'intensità.';

  @override
  String get fontSizePreview => 'Ecco come apparirà il testo.';

  @override
  String get soundEffects => 'Effetti sonori';

  @override
  String get music => 'Musica';

  @override
  String get musicOn => 'Attiva la musica';

  @override
  String get musicOff => 'Disattiva la musica';

  @override
  String get modeTitle => 'Modalità di gioco';

  @override
  String get modeClassic => 'Classica';

  @override
  String get modeClassicDesc =>
      'Numeri casuali al tuo livello. Punti per ogni soluzione.';

  @override
  String get modeDaily => 'Sfida del giorno';

  @override
  String get modeDailyDesc =>
      'Lo stesso numero per tutti oggi. Risolvilo in fretta per scalare la classifica.';

  @override
  String get modeTimeAttack => 'A tempo';

  @override
  String get modeTimeAttackDesc => '3 minuti: risolvi più numeri che puoi.';

  @override
  String get modeZen => 'Zen';

  @override
  String get modeZenDesc =>
      'Niente punti, niente fretta e suggerimenti liberi. Solo per allenarti.';

  @override
  String get modeChosen => 'Numero a scelta';

  @override
  String get modeChosenDesc =>
      'Scrivi un numero da 1000 a 9999 e prova a risolverlo.';

  @override
  String get modeStreak => 'Serie';

  @override
  String get modeStreakDesc =>
      'Risolvi di fila senza saltare né suggerimenti: ogni 3 di fila i punti si moltiplicano.';

  @override
  String get timeLeft => 'Tempo rimasto';

  @override
  String runSolved(int count) {
    return 'Risolti: $count';
  }

  @override
  String get timeUp => 'Tempo scaduto!';

  @override
  String timeAttackResult(int count) {
    return 'Hai risolto $count numeri in 3 minuti.';
  }

  @override
  String bestRun(int count) {
    return 'Record: $count';
  }

  @override
  String get playAgain => 'Gioca ancora';

  @override
  String get backToClassic => 'Torna alla classica';

  @override
  String streakLabel(int count, int mult) {
    return 'Serie $count · ×$mult';
  }

  @override
  String streakBest(int count) {
    return 'Migliore: $count';
  }

  @override
  String get zenLabel => 'Modalità zen: niente punti e suggerimenti liberi.';

  @override
  String dailyLabel(String date) {
    return 'Sfida del giorno · $date';
  }

  @override
  String dailyTimer(String time) {
    return 'Tempo: $time';
  }

  @override
  String get dailyDoneTitle => 'Sfida completata!';

  @override
  String dailyDoneBody(String time) {
    return 'Il tuo tempo oggi: $time. Torna domani per un nuovo numero.';
  }

  @override
  String get dailyRanking => 'Classifica di oggi';

  @override
  String get dailyEmpty => 'Nessuno l’ha ancora risolto. Sii il primo!';

  @override
  String get dailyGuest => 'Accedi per entrare in classifica.';

  @override
  String get dailyHintPenalty =>
      'Ogni suggerimento aggiunge 30 s al tuo tempo.';

  @override
  String get rankingError =>
      'Impossibile caricare la classifica. Controlla la connessione.';

  @override
  String get dailyYou => 'tu';

  @override
  String get chosenTitle => 'Scegli un numero';

  @override
  String get chosenField => 'Numero da 1000 a 9999';

  @override
  String get chosenInvalid => 'Scrivi un numero da 1000 a 9999.';

  @override
  String get chosenUnsolvable =>
      'Questo numero non ha soluzione a questo livello. Prova un livello più facile.';

  @override
  String get chosenPlay => 'Gioca';

  @override
  String get chosenAgain => 'Scegline un altro';

  @override
  String get alreadySolvedNoPoints =>
      'Avevi già risolto questo numero, quindi niente nuovi punti.';

  @override
  String pointsMultiplier(int points, int mult) {
    return '+$points punti (×$mult)';
  }

  @override
  String get hintsOff => 'Niente suggerimenti in questa modalità.';

  @override
  String get toolsLevel => 'Strumenti';

  @override
  String get numberLevelTitle => 'Numero';

  @override
  String get toolsLevelHelp => 'Quali segni puoi usare.';

  @override
  String get numberLevelHelp =>
      'Quanto è difficile il numero in sé, in base alla sua complessità.';

  @override
  String get numberAny => 'Qualsiasi';

  @override
  String get numberEasy => 'Facile';

  @override
  String get numberIntermediate => 'Intermedio';

  @override
  String get numberHard => 'Difficile';

  @override
  String get numberVeryHard => 'Molto difficile';

  @override
  String get numberHardest => 'Il più difficile';

  @override
  String complexityRange(int from, int to) {
    return 'Complessità $from–$to';
  }

  @override
  String complexityValue(int value) {
    return 'complessità $value';
  }

  @override
  String get hardestDesc =>
      'Non presente nell’elenco delle soluzioni semplici note';

  @override
  String get anyDesc =>
      'Qualsiasi numero; il badge ti dice quanto è difficile.';

  @override
  String numbersCount(int count) {
    return '$count numeri';
  }

  @override
  String get noneForTools => 'Nessuno con questi strumenti';

  @override
  String numberBonus(int points) {
    return 'Bonus: +$points punti';
  }

  @override
  String get modeBest => 'Soluzione migliore';

  @override
  String get modeBestDesc =>
      'Risolvi con i segni più economici. Più ti avvicini alla soluzione più semplice, più punti ottieni (fino a 10).';

  @override
  String bestTarget(int target) {
    return 'Obiettivo: complessità $target';
  }

  @override
  String bestCurrent(int value) {
    return 'La tua: $value';
  }

  @override
  String get costLabel => 'Costo di ogni segno';

  @override
  String get bestOptimal => 'Soluzione ottimale!';

  @override
  String bestResult(int value, int target) {
    return 'La tua complessità è $value; la migliore possibile è $target.';
  }

  @override
  String get tryImprove => 'Prova a migliorare';
}
