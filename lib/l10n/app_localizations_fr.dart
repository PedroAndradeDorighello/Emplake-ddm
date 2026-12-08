// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get teamMembers => 'Pedro & Partenaire';

  @override
  String get loginSubtitle => 'Formez des égalités vraies avec quatre chiffres';

  @override
  String get signInEmail => 'Se connecter par e-mail';

  @override
  String get signIn => 'Se connecter';

  @override
  String get register => 'S\'inscrire';

  @override
  String get orSignInWith => 'Ou se connecter avec';

  @override
  String get signInGoogle => 'Se connecter avec Google';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get continueAsGuest => 'Jouer sans compte';

  @override
  String get authFieldsRequired => 'Saisissez l\'e-mail et le mot de passe.';

  @override
  String get passwordTooShort =>
      'Le mot de passe doit contenir au moins 6 caractères.';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Mot de passe';

  @override
  String get language => 'Langue';

  @override
  String get navGame => 'Jouer';

  @override
  String get navProgress => 'Progression';

  @override
  String get navHelp => 'Aide';

  @override
  String get navSettings => 'Réglages';

  @override
  String get difficulty => 'Difficulté';

  @override
  String get easy => 'Facile';

  @override
  String get intermediate => 'Intermédiaire';

  @override
  String get advanced => 'Avancé';

  @override
  String get hard => 'Difficile';

  @override
  String get verify => 'Vérifier';

  @override
  String get skip => 'Passer';

  @override
  String get clear => 'Effacer';

  @override
  String get nextPuzzle => 'Suivant';

  @override
  String get showSolutionSteps => 'Voir les étapes';

  @override
  String get hideSolutionSteps => 'Masquer les étapes';

  @override
  String get correct => 'Bravo ! L\'égalité est vraie.';

  @override
  String get incorrect => 'Pas égal. Réessayez.';

  @override
  String get nonIntegerDivision =>
      'La division non entière n\'est autorisée qu\'en Facile.';

  @override
  String get invalidExpression => 'Expression invalide.';

  @override
  String get missingEquals => 'Placez exactement un signe égal (=).';

  @override
  String get selectSlot =>
      'Touchez un espace pour le sélectionner, puis touchez un signe. Vous pouvez aussi faire glisser les signes dans les espaces. Pour retirer un signe, touchez-le deux fois ou faites-le glisser hors du plateau.';

  @override
  String get latexPreview => 'Aperçu LaTeX';

  @override
  String get copyLatex => 'Copier le LaTeX';

  @override
  String get latexCopied => 'LaTeX copié';

  @override
  String get score => 'Score';

  @override
  String get solvedCount => 'Résolus';

  @override
  String get skippedCount => 'Passés';

  @override
  String get noSolvedYet => 'Aucune énigme résolue pour l\'instant.';

  @override
  String get yourSolution => 'Votre solution';

  @override
  String get noSolutionSaved => 'Aucune solution enregistrée pour ce nombre.';

  @override
  String get tapSolvedHint =>
      'Touchez un nombre résolu pour voir votre solution.';

  @override
  String get loadingProgress => 'Chargement de votre progression…';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get themeMode => 'Thème';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get fontSize => 'Taille du texte';

  @override
  String get fontFamily => 'Police';

  @override
  String get seedColor => 'Couleur de base';

  @override
  String get presetTheme => 'Thèmes prédéfinis';

  @override
  String get schemeStyle => 'Style de couleur';

  @override
  String get moreThemeOptions => 'Plus d\'options de thème';

  @override
  String get schemeTonalSpot => 'Tonal';

  @override
  String get schemeFidelity => 'Fidélité';

  @override
  String get schemeMonochrome => 'Monochrome';

  @override
  String get schemeNeutral => 'Neutre';

  @override
  String get schemeVibrant => 'Vif';

  @override
  String get schemeExpressive => 'Expressif';

  @override
  String get schemeContent => 'Contenu';

  @override
  String get schemeRainbow => 'Arc-en-ciel';

  @override
  String get schemeFruitSalad => 'Salade de fruits';

  @override
  String get sound => 'Son';

  @override
  String get soundOn => 'Activé';

  @override
  String get soundOff => 'Désactivé';

  @override
  String get soundVolume => 'Volume';

  @override
  String get helpTitle => 'Comment jouer';

  @override
  String get helpBody =>
      'Vous recevez quatre chiffres dans cet ordre. Placez des signes dans les espaces avant le premier chiffre, entre eux et après le dernier, jusqu\'à ce que les deux côtés du = soient égaux.\n\n• Touchez un espace pour le sélectionner (il s\'illumine), puis touchez un signe pour l\'y placer. Ou faites glisser un signe directement dans un espace.\n• L\'expression commence vide. Le = n\'est pas placé au milieu : mettez-le là où l\'égalité a du sens.\n• Un espace vide accole les chiffres. 3 et 4 côte à côte donnent 34.\n• Pour retirer un signe, faites-le glisser hors de l\'expression. Annuler défait votre dernière modification.\n• Facile ajoute racine carrée, racine cubique, factorielle, puissance, valeur absolue, partie entière inférieure et supérieure. Seul ce niveau autorise une division non entière.\n• Intermédiaire retire les parties entières. Avancé garde racine carrée, factorielle et valeur absolue. Difficile garde +, −, ×, ÷, parenthèses et valeur absolue.\n• Passer change le nombre. Ceux déjà résolus ne reviennent pas.\n• Vous pouvez jouer sans compte. Connectez-vous dans l\'onglet Compte pour sauvegarder votre progression dans le cloud.\n• Bloqué ? L’ampoule donne jusqu’à 3 indices ; chacun coûte 1 point sur ce nombre.\n• Sur ordinateur, vous pouvez taper les signes, utiliser ← → pour choisir un espace, Backspace pour effacer, Ctrl+Z pour annuler et Enter pour vérifier.\n• Il y a deux niveaux : Outils (les signes que vous pouvez utiliser) et Nombre (la difficulté du nombre, d’après la liste de complexité du professeur). Chaque nombre affiche un badge avec sa difficulté, et les nombres plus difficiles rapportent des points bonus.\n• Touchez deux fois un signe dans l’équation pour le retirer.\n• Mode Meilleure solution : chaque signe a un coût (+ − 1 ; × ÷ 2 ; ** ! √ ∛ et parenthèses 3). Plus le total est bas, plus vous êtes proche de la solution la plus simple et plus vous gagnez de points.';

  @override
  String get operatorsForLevel => 'Opérateurs de ce niveau';

  @override
  String get puzzleNumber => 'Nombre';

  @override
  String get guestBanner =>
      'Mode invité — la progression reste sur cet appareil et passe sur votre compte quand vous vous connectez.';

  @override
  String get firebaseMissing =>
      'Firebase n\'est pas configuré. Mode invité hors ligne.';

  @override
  String get fontRoboto => 'Roboto';

  @override
  String get fontGaramond => 'Garamond';

  @override
  String get fontHelvetica => 'Type Helvetica';

  @override
  String get fontMono => 'Courier';

  @override
  String get presetOcean => 'Forge océane';

  @override
  String get presetEmber => 'Braise';

  @override
  String get presetForest => 'Forêt';

  @override
  String get presetSlate => 'Ardoise';

  @override
  String get presetCustom => 'Couleur perso';

  @override
  String get navAccount => 'Compte';

  @override
  String get accountTitle => 'Compte';

  @override
  String get signedInAs => 'Connecté en tant que';

  @override
  String get guestAccount => 'Invité';

  @override
  String get guestAccountBody =>
      'Vous jouez sans compte. Connectez-vous pour sauvegarder votre progression dans le cloud et continuer sur n\'importe quel appareil.';

  @override
  String get signInOrRegister => 'Se connecter ou créer un compte';

  @override
  String get signOutConfirmTitle => 'Se déconnecter ?';

  @override
  String get signOutConfirmBody =>
      'Votre progression est enregistrée dans le cloud. Après la déconnexion, vous continuez en tant qu\'invité.';

  @override
  String get cancel => 'Annuler';

  @override
  String get undo => 'Annuler';

  @override
  String get back => 'Retour';

  @override
  String get chooseLanguage => 'Choisir la langue';

  @override
  String get signInMethod => 'Mode de connexion';

  @override
  String get methodGoogle => 'Google';

  @override
  String get methodEmail => 'E-mail et mot de passe';

  @override
  String get loginOptional =>
      'La connexion est facultative. Créez un compte pour garder votre progression dans le cloud.';

  @override
  String notEqualValues(String left, String right) {
    return 'Pas encore égal : le côté gauche vaut $left et le côté droit $right.';
  }

  @override
  String get errorDivByZero => 'La division par zéro n’est pas autorisée.';

  @override
  String get errorNegativeRoot =>
      'Il y a une racine carrée d’un nombre négatif.';

  @override
  String get errorFactorial =>
      'La factorielle (!) ne s’applique qu’aux nombres entiers de 0 à 20.';

  @override
  String get errorUnbalanced =>
      'Vérifiez les parenthèses et les barres | : chaque ouverture doit être fermée.';

  @override
  String get errorMissingNumber => 'Il manque un nombre à côté d’un signe.';

  @override
  String get hint => 'Indice';

  @override
  String hintTitle(int level, int total) {
    return 'Indice $level sur $total';
  }

  @override
  String get moreHint => 'Un autre indice';

  @override
  String get hintCostNote => 'Chaque indice coûte 1 point sur ce nombre.';

  @override
  String get hintNoMore =>
      'Voici la solution complète. Reproduisez-la et touchez Vérifier.';

  @override
  String get hintUnavailable => 'Aucun indice disponible pour ce nombre.';

  @override
  String pointsGained(int points) {
    return '+$points points';
  }

  @override
  String get tutorialStep1Title => 'Vos quatre chiffres';

  @override
  String get tutorialStep1Body =>
      'Ces chiffres restent toujours dans cet ordre. Vous ajoutez seulement des signes dans les espaces entre eux.';

  @override
  String get tutorialStep2Title => 'Un espace, puis un signe';

  @override
  String get tutorialStep2Body =>
      'Touchez un espace (il s’allume), puis un signe en bas. Vous pouvez aussi glisser un signe directement dans un espace.';

  @override
  String get tutorialStep3Title => 'Rendez-la vraie';

  @override
  String get tutorialStep3Body =>
      'Placez un = pour que les deux côtés aient la même valeur, puis touchez Vérifier. Bloqué ? Utilisez un indice ou passez.';

  @override
  String get tutorialNext => 'Suivant';

  @override
  String get tutorialDone => 'C’est parti !';

  @override
  String get tutorialSkip => 'Passer le tutoriel';

  @override
  String get showTutorial => 'Afficher le tutoriel';

  @override
  String get progressByLevel => 'Résolus par niveau';

  @override
  String progressLevelCount(int solved, int total) {
    return '$solved sur $total';
  }

  @override
  String get progressMapTitle => 'Carte des nombres 1000–9999';

  @override
  String get progressMapHint =>
      'Chaque case est un nombre. Touchez-en un résolu pour voir votre solution.';

  @override
  String get legendNotYet => 'Pas encore';

  @override
  String get appearance => 'Apparence';

  @override
  String get palette => 'Palette';

  @override
  String get presetChalk => 'Tableau noir';

  @override
  String get fontHandwritten => 'Manuscrite';

  @override
  String get customColorHint =>
      'Faites glisser sur la roue pour choisir votre couleur. La barre ci-dessous règle son intensité.';

  @override
  String get fontSizePreview => 'Voici à quoi ressemblera le texte.';

  @override
  String get soundEffects => 'Effets sonores';

  @override
  String get music => 'Musique';

  @override
  String get musicOn => 'Activer la musique';

  @override
  String get musicOff => 'Désactiver la musique';

  @override
  String get modeTitle => 'Mode de jeu';

  @override
  String get modeClassic => 'Classique';

  @override
  String get modeClassicDesc =>
      'Des nombres aléatoires à votre niveau. Des points à chaque solution.';

  @override
  String get modeDaily => 'Défi du jour';

  @override
  String get modeDailyDesc =>
      'Le même nombre pour tout le monde aujourd’hui. Résolvez-le vite pour grimper au classement.';

  @override
  String get modeTimeAttack => 'Contre la montre';

  @override
  String get modeTimeAttackDesc =>
      '3 minutes : résolvez autant de nombres que possible.';

  @override
  String get modeZen => 'Zen';

  @override
  String get modeZenDesc =>
      'Pas de points, pas de pression et des indices libres. Juste pour s’entraîner.';

  @override
  String get modeChosen => 'Nombre au choix';

  @override
  String get modeChosenDesc =>
      'Saisissez un nombre de 1000 à 9999 et essayez de le résoudre.';

  @override
  String get modeStreak => 'Série';

  @override
  String get modeStreakDesc =>
      'Résolvez d’affilée sans passer ni indice : tous les 3 à la suite, vos points sont multipliés.';

  @override
  String get timeLeft => 'Temps restant';

  @override
  String runSolved(int count) {
    return 'Résolus : $count';
  }

  @override
  String get timeUp => 'Temps écoulé !';

  @override
  String timeAttackResult(int count) {
    return 'Vous avez résolu $count nombres en 3 minutes.';
  }

  @override
  String bestRun(int count) {
    return 'Record : $count';
  }

  @override
  String get playAgain => 'Rejouer';

  @override
  String get backToClassic => 'Retour au classique';

  @override
  String streakLabel(int count, int mult) {
    return 'Série $count · ×$mult';
  }

  @override
  String streakBest(int count) {
    return 'Meilleure : $count';
  }

  @override
  String get zenLabel => 'Mode zen : pas de points et indices libres.';

  @override
  String dailyLabel(String date) {
    return 'Défi du jour · $date';
  }

  @override
  String dailyTimer(String time) {
    return 'Temps : $time';
  }

  @override
  String get dailyDoneTitle => 'Défi réussi !';

  @override
  String dailyDoneBody(String time) {
    return 'Votre temps aujourd’hui : $time. Revenez demain pour un nouveau nombre.';
  }

  @override
  String get dailyRanking => 'Classement du jour';

  @override
  String get dailyEmpty => 'Personne ne l’a encore résolu. Soyez le premier !';

  @override
  String get dailyGuest => 'Connectez-vous pour entrer au classement.';

  @override
  String get dailyHintPenalty => 'Chaque indice ajoute 30 s à votre temps.';

  @override
  String get rankingError =>
      'Impossible de charger le classement. Vérifiez votre connexion.';

  @override
  String get dailyYou => 'vous';

  @override
  String get chosenTitle => 'Choisir un nombre';

  @override
  String get chosenField => 'Nombre de 1000 à 9999';

  @override
  String get chosenInvalid => 'Saisissez un nombre de 1000 à 9999.';

  @override
  String get chosenUnsolvable =>
      'Ce nombre n’a pas de solution à ce niveau. Essayez un niveau plus facile.';

  @override
  String get chosenPlay => 'Jouer';

  @override
  String get chosenAgain => 'En choisir un autre';

  @override
  String get alreadySolvedNoPoints =>
      'Vous aviez déjà résolu ce nombre, donc pas de nouveaux points.';

  @override
  String pointsMultiplier(int points, int mult) {
    return '+$points points (×$mult)';
  }

  @override
  String get hintsOff => 'Pas d’indices dans ce mode.';

  @override
  String get toolsLevel => 'Outils';

  @override
  String get numberLevelTitle => 'Nombre';

  @override
  String get toolsLevelHelp => 'Les signes que vous pouvez utiliser.';

  @override
  String get numberLevelHelp =>
      'La difficulté du nombre lui-même, selon sa complexité.';

  @override
  String get numberAny => 'Tous';

  @override
  String get numberEasy => 'Facile';

  @override
  String get numberIntermediate => 'Intermédiaire';

  @override
  String get numberHard => 'Difficile';

  @override
  String get numberVeryHard => 'Très difficile';

  @override
  String get numberHardest => 'Le plus difficile';

  @override
  String complexityRange(int from, int to) {
    return 'Complexité $from–$to';
  }

  @override
  String complexityValue(int value) {
    return 'complexité $value';
  }

  @override
  String get hardestDesc => 'Absent de la liste des solutions simples connues';

  @override
  String get anyDesc =>
      'N’importe quel nombre ; le badge indique sa difficulté.';

  @override
  String numbersCount(int count) {
    return '$count nombres';
  }

  @override
  String get noneForTools => 'Aucun avec ces outils';

  @override
  String numberBonus(int points) {
    return 'Bonus : +$points points';
  }

  @override
  String get modeBest => 'Meilleure solution';

  @override
  String get modeBestDesc =>
      'Résolvez avec les signes les moins chers. Plus vous approchez de la solution la plus simple, plus vous gagnez de points (jusqu’à 10).';

  @override
  String bestTarget(int target) {
    return 'Objectif : complexité $target';
  }

  @override
  String bestCurrent(int value) {
    return 'La vôtre : $value';
  }

  @override
  String get costLabel => 'Coût de chaque signe';

  @override
  String get bestOptimal => 'Solution optimale !';

  @override
  String bestResult(int value, int target) {
    return 'Votre complexité est de $value ; la meilleure possible est $target.';
  }

  @override
  String get tryImprove => 'Essayer d’améliorer';
}
