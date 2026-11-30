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
      'Tocca uno spazio per selezionarlo, poi tocca un segno. Puoi anche trascinare i segni negli spazi. Trascina un segno fuori dal tabellone per rimuoverlo.';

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
      'Ricevi quattro cifre in quest\'ordine. Metti dei segni negli spazi prima della prima cifra, tra le cifre e dopo l\'ultima, finché i due lati di = non sono uguali.\n\n• Tocca uno spazio per selezionarlo (si illumina), poi tocca un segno per inserirlo lì. Oppure trascina un segno direttamente in uno spazio.\n• L\'espressione parte vuota. L\'= non è al centro: mettilo dove l\'uguaglianza ha senso.\n• Uno spazio vuoto unisce le cifre. 3 e 4 affiancati formano 34.\n• Per rimuovere un segno, trascinalo fuori dall\'espressione. Annulla toglie l\'ultima modifica.\n• Facile aggiunge radice quadrata, radice cubica, fattoriale, potenza, valore assoluto, parte intera inferiore e superiore. Solo questo livello consente una divisione non intera.\n• Intermedio toglie le parti intere. Avanzato tiene radice quadrata, fattoriale e valore assoluto. Difficile tiene +, −, ×, ÷, parentesi e valore assoluto.\n• Salta cambia il numero. Quelli già risolti non ricompaiono.\n• Puoi giocare senza account. Accedi dalla scheda Account per salvare i progressi nel cloud.';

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
}
