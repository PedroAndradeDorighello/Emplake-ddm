// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get teamMembers => 'Pedro & Compañero';

  @override
  String get loginSubtitle => 'Forma igualdades verdaderas con cuatro dígitos';

  @override
  String get signInEmail => 'Iniciar sesión con correo';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get register => 'Registrarse';

  @override
  String get orSignInWith => 'O inicia sesión con';

  @override
  String get signInGoogle => 'Iniciar sesión con Google';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get continueAsGuest => 'Jugar sin cuenta';

  @override
  String get authFieldsRequired => 'Introduce correo y contraseña.';

  @override
  String get passwordTooShort =>
      'La contraseña debe tener al menos 6 caracteres.';

  @override
  String get email => 'Correo';

  @override
  String get password => 'Contraseña';

  @override
  String get language => 'Idioma';

  @override
  String get navGame => 'Jugar';

  @override
  String get navProgress => 'Progreso';

  @override
  String get navHelp => 'Ayuda';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get difficulty => 'Dificultad';

  @override
  String get easy => 'Fácil';

  @override
  String get intermediate => 'Intermedio';

  @override
  String get advanced => 'Avanzado';

  @override
  String get hard => 'Difícil';

  @override
  String get verify => 'Comprobar';

  @override
  String get skip => 'Saltar';

  @override
  String get clear => 'Borrar';

  @override
  String get nextPuzzle => 'Siguiente';

  @override
  String get showSolutionSteps => 'Ver pasos';

  @override
  String get hideSolutionSteps => 'Ocultar pasos';

  @override
  String get correct => '¡Correcto! La igualdad es verdadera.';

  @override
  String get incorrect => 'No es igual. Inténtalo de nuevo.';

  @override
  String get nonIntegerDivision =>
      'La división no entera solo se permite en Fácil.';

  @override
  String get invalidExpression => 'Expresión no válida.';

  @override
  String get missingEquals => 'Coloca exactamente un signo igual (=).';

  @override
  String get selectSlot =>
      'Toca un hueco para seleccionarlo y luego toca un signo. También puedes arrastrar los signos a los huecos. Para quitar un signo, tócalo dos veces o arrástralo fuera del tablero.';

  @override
  String get latexPreview => 'Vista previa LaTeX';

  @override
  String get copyLatex => 'Copiar LaTeX';

  @override
  String get latexCopied => 'LaTeX copiado';

  @override
  String get score => 'Puntuación';

  @override
  String get solvedCount => 'Resueltos';

  @override
  String get skippedCount => 'Saltados';

  @override
  String get noSolvedYet => 'Aún no has resuelto ningún reto.';

  @override
  String get yourSolution => 'Tu solución';

  @override
  String get noSolutionSaved => 'No hay solución guardada para este número.';

  @override
  String get tapSolvedHint => 'Toca un número resuelto para ver tu solución.';

  @override
  String get loadingProgress => 'Cargando tu progreso…';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get themeMode => 'Tema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get fontSize => 'Tamaño de letra';

  @override
  String get fontFamily => 'Fuente';

  @override
  String get seedColor => 'Color base';

  @override
  String get presetTheme => 'Temas predefinidos';

  @override
  String get schemeStyle => 'Estilo de color';

  @override
  String get moreThemeOptions => 'Más opciones de tema';

  @override
  String get schemeTonalSpot => 'Tonal';

  @override
  String get schemeFidelity => 'Fidelidad';

  @override
  String get schemeMonochrome => 'Monocromo';

  @override
  String get schemeNeutral => 'Neutro';

  @override
  String get schemeVibrant => 'Vibrante';

  @override
  String get schemeExpressive => 'Expresivo';

  @override
  String get schemeContent => 'Contenido';

  @override
  String get schemeRainbow => 'Arcoíris';

  @override
  String get schemeFruitSalad => 'Macedonia';

  @override
  String get sound => 'Sonido';

  @override
  String get soundOn => 'Activado';

  @override
  String get soundOff => 'Desactivado';

  @override
  String get soundVolume => 'Volumen';

  @override
  String get helpTitle => 'Cómo jugar';

  @override
  String get helpBody =>
      'Recibes cuatro dígitos en este orden. Coloca signos en los huecos antes del primer dígito, entre ellos y después del último, hasta que los dos lados del = sean iguales.\n\n• Toca un hueco para seleccionarlo (se ilumina) y luego toca un signo para ponerlo ahí. O arrastra un signo directamente a un hueco.\n• La expresión empieza vacía. El = no va en el medio: ponlo donde la igualdad tenga sentido.\n• Un hueco vacío une los dígitos. 3 y 4 juntos forman 34.\n• Para quitar un signo, arrástralo fuera de la expresión. Deshacer revierte tu último cambio.\n• Fácil añade raíz cuadrada, raíz cúbica, factorial, potencia, valor absoluto, suelo y techo. Solo este nivel permite una división no entera.\n• Intermedio quita suelo y techo. Avanzado mantiene raíz cuadrada, factorial y valor absoluto. Difícil mantiene +, −, ×, ÷, paréntesis y valor absoluto.\n• Saltar cambia el número. Los que ya resolviste no vuelven a aparecer.\n• Puedes jugar sin cuenta. Inicia sesión en la pestaña Cuenta para guardar tu progreso en la nube.\n• ¿Atascado? La bombilla da hasta 3 pistas; cada una cuesta 1 punto en ese número.\n• En un ordenador puedes escribir los signos, usar ← → para elegir un hueco, Backspace para borrar, Ctrl+Z para deshacer y Enter para comprobar.\n• Hay dos niveles: Herramientas (qué signos puedes usar) y Número (qué tan difícil es el número, según la lista de complejidad del profesor). Cada número muestra una insignia con su dificultad, y los más difíciles dan puntos extra.\n• Toca dos veces un signo de la ecuación para quitarlo.\n• Modo Mejor solución: cada signo tiene un coste (+ − 1; × ÷ 2; ** ! √ ∛ y paréntesis 3). Cuanto menor sea el total, más cerca estás de la solución más simple y más puntos obtienes.';

  @override
  String get operatorsForLevel => 'Operadores de este nivel';

  @override
  String get puzzleNumber => 'Número';

  @override
  String get guestBanner =>
      'Juegas como invitado — el progreso se guarda en este dispositivo y pasa a tu cuenta al iniciar sesión.';

  @override
  String get firebaseMissing =>
      'Firebase no está configurado. Usando modo invitado sin conexión.';

  @override
  String get fontRoboto => 'Roboto';

  @override
  String get fontGaramond => 'Garamond';

  @override
  String get fontHelvetica => 'Tipo Helvetica';

  @override
  String get fontMono => 'Courier';

  @override
  String get presetOcean => 'Forja oceánica';

  @override
  String get presetEmber => 'Brasa';

  @override
  String get presetForest => 'Bosque';

  @override
  String get presetSlate => 'Pizarra';

  @override
  String get presetCustom => 'Color propio';

  @override
  String get navAccount => 'Cuenta';

  @override
  String get accountTitle => 'Cuenta';

  @override
  String get signedInAs => 'Sesión iniciada como';

  @override
  String get guestAccount => 'Invitado';

  @override
  String get guestAccountBody =>
      'Estás jugando sin cuenta. Inicia sesión para guardar tu progreso en la nube y seguir en cualquier dispositivo.';

  @override
  String get signInOrRegister => 'Iniciar sesión o crear cuenta';

  @override
  String get signOutConfirmTitle => '¿Cerrar sesión?';

  @override
  String get signOutConfirmBody =>
      'Tu progreso está guardado en la nube. Al cerrar sesión seguirás jugando como invitado.';

  @override
  String get cancel => 'Cancelar';

  @override
  String get undo => 'Deshacer';

  @override
  String get back => 'Atrás';

  @override
  String get chooseLanguage => 'Elegir idioma';

  @override
  String get signInMethod => 'Método de inicio de sesión';

  @override
  String get methodGoogle => 'Google';

  @override
  String get methodEmail => 'Correo y contraseña';

  @override
  String get loginOptional =>
      'Iniciar sesión es opcional. Crea una cuenta para guardar tu progreso en la nube.';

  @override
  String notEqualValues(String left, String right) {
    return 'Aún no son iguales: el lado izquierdo da $left y el derecho $right.';
  }

  @override
  String get errorDivByZero => 'No se puede dividir entre cero.';

  @override
  String get errorNegativeRoot =>
      'Hay una raíz cuadrada de un número negativo.';

  @override
  String get errorFactorial =>
      'El factorial (!) solo funciona con números enteros de 0 a 20.';

  @override
  String get errorUnbalanced =>
      'Revisa los paréntesis y las barras |: cada una que se abre debe cerrarse.';

  @override
  String get errorMissingNumber => 'Falta un número junto a un signo.';

  @override
  String get hint => 'Pista';

  @override
  String hintTitle(int level, int total) {
    return 'Pista $level de $total';
  }

  @override
  String get moreHint => 'Otra pista';

  @override
  String get hintCostNote => 'Cada pista cuesta 1 punto en este número.';

  @override
  String get hintNoMore =>
      'Esta es la solución completa. Constrúyela y toca Comprobar.';

  @override
  String get hintUnavailable => 'No hay pistas para este número.';

  @override
  String pointsGained(int points) {
    return '+$points puntos';
  }

  @override
  String get tutorialStep1Title => 'Tus cuatro dígitos';

  @override
  String get tutorialStep1Body =>
      'Estos dígitos siempre quedan en este orden. Solo añades signos en los huecos entre ellos.';

  @override
  String get tutorialStep2Title => 'Elige un hueco y luego un signo';

  @override
  String get tutorialStep2Body =>
      'Toca un hueco (se ilumina) y luego un signo abajo. También puedes arrastrar un signo directamente a un hueco.';

  @override
  String get tutorialStep3Title => 'Hazla verdadera';

  @override
  String get tutorialStep3Body =>
      'Coloca un = para que ambos lados valgan lo mismo y toca Comprobar. ¿Atascado? Usa una pista o salta.';

  @override
  String get tutorialNext => 'Siguiente';

  @override
  String get tutorialDone => '¡A jugar!';

  @override
  String get tutorialSkip => 'Saltar tutorial';

  @override
  String get showTutorial => 'Ver tutorial';

  @override
  String get progressByLevel => 'Resueltos por nivel';

  @override
  String progressLevelCount(int solved, int total) {
    return '$solved de $total';
  }

  @override
  String get progressMapTitle => 'Mapa de números 1000–9999';

  @override
  String get progressMapHint =>
      'Cada casilla es un número. Toca uno resuelto para ver tu solución.';

  @override
  String get legendNotYet => 'Aún no';

  @override
  String get appearance => 'Apariencia';

  @override
  String get palette => 'Paleta';

  @override
  String get presetChalk => 'Pizarra';

  @override
  String get fontHandwritten => 'Manuscrita';

  @override
  String get customColorHint =>
      'Arrastra sobre la rueda para elegir tu color. La barra de abajo define qué tan oscuro es.';

  @override
  String get fontSizePreview => 'Así se verá el texto.';

  @override
  String get soundEffects => 'Efectos de sonido';

  @override
  String get music => 'Música';

  @override
  String get musicOn => 'Activar música';

  @override
  String get musicOff => 'Desactivar música';

  @override
  String get modeTitle => 'Modo de juego';

  @override
  String get modeClassic => 'Clásico';

  @override
  String get modeClassicDesc =>
      'Números aleatorios a tu nivel. Puntos por cada solución.';

  @override
  String get modeDaily => 'Reto diario';

  @override
  String get modeDailyDesc =>
      'El mismo número para todos hoy. Resuélvelo rápido para subir en el ranking.';

  @override
  String get modeTimeAttack => 'Contrarreloj';

  @override
  String get modeTimeAttackDesc =>
      '3 minutos: resuelve todos los números que puedas.';

  @override
  String get modeZen => 'Zen';

  @override
  String get modeZenDesc =>
      'Sin puntos, sin prisa y con pistas libres. Solo para practicar.';

  @override
  String get modeChosen => 'Número elegido';

  @override
  String get modeChosenDesc =>
      'Escribe cualquier número de 1000 a 9999 e intenta resolverlo.';

  @override
  String get modeStreak => 'Racha';

  @override
  String get modeStreakDesc =>
      'Acierta seguido sin saltar ni pedir pistas: cada 3 aciertos seguidos multiplican tus puntos.';

  @override
  String get timeLeft => 'Tiempo restante';

  @override
  String runSolved(int count) {
    return 'Resueltos: $count';
  }

  @override
  String get timeUp => '¡Se acabó el tiempo!';

  @override
  String timeAttackResult(int count) {
    return 'Resolviste $count números en 3 minutos.';
  }

  @override
  String bestRun(int count) {
    return 'Récord: $count';
  }

  @override
  String get playAgain => 'Jugar de nuevo';

  @override
  String get backToClassic => 'Volver al clásico';

  @override
  String streakLabel(int count, int mult) {
    return 'Racha $count · ×$mult';
  }

  @override
  String streakBest(int count) {
    return 'Mejor: $count';
  }

  @override
  String get zenLabel => 'Modo zen: sin puntos y con pistas libres.';

  @override
  String dailyLabel(String date) {
    return 'Reto diario · $date';
  }

  @override
  String dailyTimer(String time) {
    return 'Tiempo: $time';
  }

  @override
  String get dailyDoneTitle => '¡Reto completado!';

  @override
  String dailyDoneBody(String time) {
    return 'Tu tiempo hoy: $time. Vuelve mañana para un número nuevo.';
  }

  @override
  String get dailyRanking => 'Ranking de hoy';

  @override
  String get dailyEmpty => 'Nadie lo ha resuelto aún. ¡Sé el primero!';

  @override
  String get dailyGuest => 'Inicia sesión para entrar en el ranking.';

  @override
  String get dailyHintPenalty => 'Cada pista suma 30 s a tu tiempo.';

  @override
  String get rankingError =>
      'No se pudo cargar el ranking. Revisa tu conexión.';

  @override
  String get dailyYou => 'tú';

  @override
  String get chosenTitle => 'Elige un número';

  @override
  String get chosenField => 'Número de 1000 a 9999';

  @override
  String get chosenInvalid => 'Escribe un número de 1000 a 9999.';

  @override
  String get chosenUnsolvable =>
      'Este número no tiene solución en este nivel. Prueba un nivel más fácil.';

  @override
  String get chosenPlay => 'Jugar';

  @override
  String get chosenAgain => 'Elegir otro';

  @override
  String get alreadySolvedNoPoints =>
      'Ya habías resuelto este número, así que no hay puntos nuevos.';

  @override
  String pointsMultiplier(int points, int mult) {
    return '+$points puntos (×$mult)';
  }

  @override
  String get hintsOff => 'Sin pistas en este modo.';

  @override
  String get toolsLevel => 'Herramientas';

  @override
  String get numberLevelTitle => 'Número';

  @override
  String get toolsLevelHelp => 'Qué signos puedes usar.';

  @override
  String get numberLevelHelp =>
      'Qué tan difícil es el número en sí, según su complejidad.';

  @override
  String get numberAny => 'Cualquiera';

  @override
  String get numberEasy => 'Fácil';

  @override
  String get numberIntermediate => 'Intermedio';

  @override
  String get numberHard => 'Difícil';

  @override
  String get numberVeryHard => 'Muy difícil';

  @override
  String get numberHardest => 'Dificilísimo';

  @override
  String complexityRange(int from, int to) {
    return 'Complejidad $from–$to';
  }

  @override
  String complexityValue(int value) {
    return 'complejidad $value';
  }

  @override
  String get hardestDesc =>
      'Fuera de la lista de soluciones sencillas conocidas';

  @override
  String get anyDesc => 'Cualquier número; la insignia indica su dificultad.';

  @override
  String numbersCount(int count) {
    return '$count números';
  }

  @override
  String get noneForTools => 'Ninguno con estas herramientas';

  @override
  String numberBonus(int points) {
    return 'Bonificación: +$points puntos';
  }

  @override
  String get modeBest => 'Mejor solución';

  @override
  String get modeBestDesc =>
      'Resuelve con los signos más baratos. Cuanto más te acerques a la solución más simple, más puntos (hasta 10).';

  @override
  String bestTarget(int target) {
    return 'Meta: complejidad $target';
  }

  @override
  String bestCurrent(int value) {
    return 'La tuya: $value';
  }

  @override
  String get costLabel => 'Coste de cada signo';

  @override
  String get bestOptimal => '¡Solución óptima!';

  @override
  String bestResult(int value, int target) {
    return 'Tu complejidad es $value; la mejor posible es $target.';
  }

  @override
  String get tryImprove => 'Intenta mejorar';
}
