// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get teamMembers => 'Pedro & Parceiro';

  @override
  String get loginSubtitle => 'Monte equações verdadeiras com quatro dígitos';

  @override
  String get signInEmail => 'Entrar com e-mail';

  @override
  String get signIn => 'Entrar';

  @override
  String get register => 'Registrar';

  @override
  String get orSignInWith => 'Ou entre com';

  @override
  String get signInGoogle => 'Entrar com Google';

  @override
  String get signOut => 'Sair';

  @override
  String get continueAsGuest => 'Jogar sem conta';

  @override
  String get authFieldsRequired => 'Informe e-mail e senha.';

  @override
  String get passwordTooShort => 'A senha precisa ter pelo menos 6 caracteres.';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Senha';

  @override
  String get language => 'Idioma';

  @override
  String get navGame => 'Jogar';

  @override
  String get navProgress => 'Progresso';

  @override
  String get navHelp => 'Ajuda';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get difficulty => 'Dificuldade';

  @override
  String get easy => 'Fácil';

  @override
  String get intermediate => 'Intermediário';

  @override
  String get advanced => 'Avançado';

  @override
  String get hard => 'Difícil';

  @override
  String get verify => 'Verificar';

  @override
  String get skip => 'Pular';

  @override
  String get clear => 'Limpar';

  @override
  String get nextPuzzle => 'Avançar';

  @override
  String get showSolutionSteps => 'Ver resolução';

  @override
  String get hideSolutionSteps => 'Ocultar resolução';

  @override
  String get correct => 'Correto! A equação é verdadeira.';

  @override
  String get incorrect => 'Não é igual. Tente de novo.';

  @override
  String get nonIntegerDivision =>
      'Divisão não inteira só é permitida no nível Fácil.';

  @override
  String get invalidExpression => 'Expressão inválida.';

  @override
  String get missingEquals => 'Coloque exatamente um sinal de igual (=).';

  @override
  String get selectSlot =>
      'Toque num espaço para selecioná-lo e depois toque num sinal. Você também pode arrastar os sinais até os espaços. Para remover um sinal, toque duas vezes nele ou arraste-o para fora.';

  @override
  String get latexPreview => 'Prévia LaTeX';

  @override
  String get copyLatex => 'Copiar LaTeX';

  @override
  String get latexCopied => 'LaTeX copiado';

  @override
  String get score => 'Pontuação';

  @override
  String get solvedCount => 'Resolvidos';

  @override
  String get skippedCount => 'Pulados';

  @override
  String get noSolvedYet => 'Nenhum desafio resolvido ainda.';

  @override
  String get yourSolution => 'Sua solução';

  @override
  String get noSolutionSaved => 'Não há solução salva para este número.';

  @override
  String get tapSolvedHint =>
      'Toque em um número resolvido para ver a solução.';

  @override
  String get loadingProgress => 'Carregando seu progresso…';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get themeMode => 'Tema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String get fontSize => 'Tamanho da fonte';

  @override
  String get fontFamily => 'Fonte';

  @override
  String get seedColor => 'Cor semente';

  @override
  String get presetTheme => 'Temas prontos';

  @override
  String get schemeStyle => 'Estilo de cor';

  @override
  String get moreThemeOptions => 'Mais opções de tema';

  @override
  String get schemeTonalSpot => 'Tonal';

  @override
  String get schemeFidelity => 'Fidelidade';

  @override
  String get schemeMonochrome => 'Monocromático';

  @override
  String get schemeNeutral => 'Neutro';

  @override
  String get schemeVibrant => 'Vibrante';

  @override
  String get schemeExpressive => 'Expressivo';

  @override
  String get schemeContent => 'Conteúdo';

  @override
  String get schemeRainbow => 'Arco-íris';

  @override
  String get schemeFruitSalad => 'Salada de frutas';

  @override
  String get sound => 'Som';

  @override
  String get soundOn => 'Ligado';

  @override
  String get soundOff => 'Desligado';

  @override
  String get soundVolume => 'Volume';

  @override
  String get helpTitle => 'Como jogar';

  @override
  String get helpBody =>
      'Você recebe quatro dígitos nesta ordem. Coloque sinais nos espaços antes do primeiro, entre eles e depois do último, até os dois lados do = ficarem iguais.\n\n• Toque num espaço para selecioná-lo (ele fica destacado) e depois toque num sinal para colocá-lo ali. Ou arraste o sinal direto para o espaço.\n• A expressão começa sem sinais. O = não vem no meio: coloque-o onde a igualdade fizer sentido.\n• Um espaço vazio junta os dígitos. 3 e 4 lado a lado formam 34.\n• Para remover um sinal, arraste-o para fora da expressão. Desfazer volta a última alteração.\n• Fácil traz raiz quadrada, raiz cúbica, fatorial, potência, módulo, chão e teto. Só nesse nível a divisão pode não ser inteira.\n• Intermediário tira chão e teto. Avançado fica com raiz quadrada, fatorial e módulo. Difícil fica com +, −, ×, ÷, parênteses e módulo.\n• Pular troca o número. Os que você já resolveu não aparecem de novo.\n• Dá para jogar sem conta. Entre pela aba Conta para salvar o progresso na nuvem.\n• Travou? A lâmpada dá até 3 dicas; cada uma custa 1 ponto naquele número.\n• No computador você pode digitar os sinais, usar ← → para escolher o espaço, Backspace para apagar, Ctrl+Z para desfazer e Enter para verificar.\n• Há dois níveis: Ferramentas (quais sinais você pode usar) e Número (o quanto o número é difícil, pela lista de complexidade do professor). Todo número mostra um selo com a dificuldade, e os mais difíceis dão pontos extras.\n• Toque duas vezes num sinal da equação para removê-lo.\n• Modo Melhor solução: cada sinal tem um custo (+ − 1; × ÷ 2; ** ! √ ∛ e parênteses 3). Quanto menor o total, mais perto da solução mais simples e mais pontos você ganha.';

  @override
  String get operatorsForLevel => 'Operadores deste nível';

  @override
  String get puzzleNumber => 'Número';

  @override
  String get guestBanner =>
      'Jogando como convidado — o progresso fica neste dispositivo e passa para a sua conta quando você entrar.';

  @override
  String get firebaseMissing =>
      'Firebase não configurado. Usando modo convidado offline.';

  @override
  String get fontRoboto => 'Roboto';

  @override
  String get fontGaramond => 'Garamond';

  @override
  String get fontHelvetica => 'Estilo Helvetica';

  @override
  String get fontMono => 'Courier';

  @override
  String get presetOcean => 'Forja oceânica';

  @override
  String get presetEmber => 'Brasa';

  @override
  String get presetForest => 'Floresta';

  @override
  String get presetSlate => 'Ardósia';

  @override
  String get presetCustom => 'Semente custom';

  @override
  String get navAccount => 'Conta';

  @override
  String get accountTitle => 'Conta';

  @override
  String get signedInAs => 'Conectado como';

  @override
  String get guestAccount => 'Convidado';

  @override
  String get guestAccountBody =>
      'Você está jogando sem conta. Entre para salvar o progresso na nuvem e continuar em qualquer dispositivo.';

  @override
  String get signInOrRegister => 'Entrar ou criar conta';

  @override
  String get signOutConfirmTitle => 'Sair da conta?';

  @override
  String get signOutConfirmBody =>
      'Seu progresso está salvo na nuvem. Depois de sair, você continua jogando como convidado.';

  @override
  String get cancel => 'Cancelar';

  @override
  String get undo => 'Desfazer';

  @override
  String get back => 'Voltar';

  @override
  String get chooseLanguage => 'Escolher idioma';

  @override
  String get signInMethod => 'Forma de login';

  @override
  String get methodGoogle => 'Google';

  @override
  String get methodEmail => 'E-mail e senha';

  @override
  String get loginOptional =>
      'Entrar é opcional. Crie uma conta para guardar seu progresso na nuvem.';

  @override
  String notEqualValues(String left, String right) {
    return 'Ainda não é igual: o lado esquerdo dá $left e o direito dá $right.';
  }

  @override
  String get errorDivByZero => 'Não é permitido dividir por zero.';

  @override
  String get errorNegativeRoot => 'Há uma raiz quadrada de número negativo.';

  @override
  String get errorFactorial =>
      'O fatorial (!) só vale para números inteiros de 0 a 20.';

  @override
  String get errorUnbalanced =>
      'Confira os parênteses e as barras |: todo que abre precisa fechar.';

  @override
  String get errorMissingNumber => 'Falta um número ao lado de algum sinal.';

  @override
  String get hint => 'Dica';

  @override
  String hintTitle(int level, int total) {
    return 'Dica $level de $total';
  }

  @override
  String get moreHint => 'Mais uma dica';

  @override
  String get hintCostNote => 'Cada dica custa 1 ponto neste número.';

  @override
  String get hintNoMore =>
      'Esta é a solução completa. Monte-a e toque em Verificar.';

  @override
  String get hintUnavailable => 'Não há dica para este número.';

  @override
  String pointsGained(int points) {
    return '+$points pontos';
  }

  @override
  String get tutorialStep1Title => 'Seus quatro dígitos';

  @override
  String get tutorialStep1Body =>
      'Os dígitos ficam sempre nesta ordem. Você só coloca sinais nos espaços entre eles.';

  @override
  String get tutorialStep2Title => 'Escolha um espaço e um sinal';

  @override
  String get tutorialStep2Body =>
      'Toque num espaço (ele acende) e toque num sinal abaixo. Você também pode arrastar o sinal direto para o espaço.';

  @override
  String get tutorialStep3Title => 'Deixe a equação verdadeira';

  @override
  String get tutorialStep3Body =>
      'Coloque um = de modo que os dois lados tenham o mesmo valor e toque em Verificar. Travou? Peça uma dica ou pule.';

  @override
  String get tutorialNext => 'Próximo';

  @override
  String get tutorialDone => 'Vamos jogar!';

  @override
  String get tutorialSkip => 'Pular tutorial';

  @override
  String get showTutorial => 'Ver tutorial';

  @override
  String get progressByLevel => 'Resolvidos por nível';

  @override
  String progressLevelCount(int solved, int total) {
    return '$solved de $total';
  }

  @override
  String get progressMapTitle => 'Mapa dos números 1000–9999';

  @override
  String get progressMapHint =>
      'Cada quadrado é um número. Toque num que você resolveu para ver a sua solução.';

  @override
  String get legendNotYet => 'Ainda não';

  @override
  String get appearance => 'Aparência';

  @override
  String get palette => 'Paleta';

  @override
  String get presetChalk => 'Lousa';

  @override
  String get fontHandwritten => 'Manuscrita';

  @override
  String get customColorHint =>
      'Arraste na roda para escolher sua cor. A barra abaixo define o quanto ela é escura.';

  @override
  String get fontSizePreview => 'É assim que o texto vai ficar.';

  @override
  String get soundEffects => 'Efeitos sonoros';

  @override
  String get music => 'Música';

  @override
  String get musicOn => 'Ligar música';

  @override
  String get musicOff => 'Desligar música';

  @override
  String get modeTitle => 'Modo de jogo';

  @override
  String get modeClassic => 'Clássico';

  @override
  String get modeClassicDesc =>
      'Números aleatórios no seu nível. Pontos a cada solução.';

  @override
  String get modeDaily => 'Desafio diário';

  @override
  String get modeDailyDesc =>
      'O mesmo número para todo mundo hoje. Resolva rápido para subir no ranking.';

  @override
  String get modeTimeAttack => 'Contra o relógio';

  @override
  String get modeTimeAttackDesc =>
      '3 minutos: resolva o máximo de números que conseguir.';

  @override
  String get modeZen => 'Zen';

  @override
  String get modeZenDesc =>
      'Sem pontos, sem pressa e com dicas livres. Só para praticar.';

  @override
  String get modeChosen => 'Número escolhido';

  @override
  String get modeChosenDesc =>
      'Digite qualquer número de 1000 a 9999 e tente resolver.';

  @override
  String get modeStreak => 'Sequência';

  @override
  String get modeStreakDesc =>
      'Acerte seguido, sem pular nem pedir dica: a cada 3 acertos os pontos se multiplicam.';

  @override
  String get timeLeft => 'Tempo restante';

  @override
  String runSolved(int count) {
    return 'Resolvidos: $count';
  }

  @override
  String get timeUp => 'Acabou o tempo!';

  @override
  String timeAttackResult(int count) {
    return 'Você resolveu $count números em 3 minutos.';
  }

  @override
  String bestRun(int count) {
    return 'Recorde: $count';
  }

  @override
  String get playAgain => 'Jogar de novo';

  @override
  String get backToClassic => 'Voltar ao clássico';

  @override
  String streakLabel(int count, int mult) {
    return 'Sequência $count · ×$mult';
  }

  @override
  String streakBest(int count) {
    return 'Melhor: $count';
  }

  @override
  String get zenLabel => 'Modo zen: sem pontos e com dicas livres.';

  @override
  String dailyLabel(String date) {
    return 'Desafio diário · $date';
  }

  @override
  String dailyTimer(String time) {
    return 'Tempo: $time';
  }

  @override
  String get dailyDoneTitle => 'Desafio concluído!';

  @override
  String dailyDoneBody(String time) {
    return 'Seu tempo hoje: $time. Volte amanhã para um número novo.';
  }

  @override
  String get dailyRanking => 'Ranking de hoje';

  @override
  String get dailyEmpty => 'Ninguém resolveu ainda. Seja o primeiro!';

  @override
  String get dailyGuest => 'Entre na sua conta para aparecer no ranking.';

  @override
  String get dailyHintPenalty => 'Cada dica soma 30 s ao seu tempo.';

  @override
  String get rankingError =>
      'Não foi possível carregar o ranking. Verifique sua conexão.';

  @override
  String get dailyYou => 'você';

  @override
  String get chosenTitle => 'Escolha um número';

  @override
  String get chosenField => 'Número de 1000 a 9999';

  @override
  String get chosenInvalid => 'Digite um número de 1000 a 9999.';

  @override
  String get chosenUnsolvable =>
      'Esse número não tem solução neste nível. Tente um nível mais fácil.';

  @override
  String get chosenPlay => 'Jogar';

  @override
  String get chosenAgain => 'Escolher outro';

  @override
  String get alreadySolvedNoPoints =>
      'Você já tinha resolvido este número, então não há pontos novos.';

  @override
  String pointsMultiplier(int points, int mult) {
    return '+$points pontos (×$mult)';
  }

  @override
  String get hintsOff => 'Sem dicas neste modo.';

  @override
  String get toolsLevel => 'Ferramentas';

  @override
  String get numberLevelTitle => 'Número';

  @override
  String get toolsLevelHelp => 'Quais sinais você pode usar.';

  @override
  String get numberLevelHelp =>
      'O quanto o número em si é difícil, pela complexidade dele.';

  @override
  String get numberAny => 'Qualquer';

  @override
  String get numberEasy => 'Fácil';

  @override
  String get numberIntermediate => 'Intermediário';

  @override
  String get numberHard => 'Difícil';

  @override
  String get numberVeryHard => 'Muito difícil';

  @override
  String get numberHardest => 'Dificílimo';

  @override
  String complexityRange(int from, int to) {
    return 'Complexidade $from–$to';
  }

  @override
  String complexityValue(int value) {
    return 'complexidade $value';
  }

  @override
  String get hardestDesc => 'Fora da lista de soluções simples conhecidas';

  @override
  String get anyDesc => 'Qualquer número; o selo avisa a dificuldade.';

  @override
  String numbersCount(int count) {
    return '$count números';
  }

  @override
  String get noneForTools => 'Nenhum com estas ferramentas';

  @override
  String numberBonus(int points) {
    return 'Bônus: +$points pontos';
  }

  @override
  String get modeBest => 'Melhor solução';

  @override
  String get modeBestDesc =>
      'Resolva gastando os sinais mais baratos. Quanto mais perto da solução mais simples, mais pontos (até 10).';

  @override
  String bestTarget(int target) {
    return 'Meta: complexidade $target';
  }

  @override
  String bestCurrent(int value) {
    return 'A sua: $value';
  }

  @override
  String get costLabel => 'Custo de cada sinal';

  @override
  String get bestOptimal => 'Solução ótima!';

  @override
  String bestResult(int value, int target) {
    return 'Sua complexidade é $value; a melhor possível é $target.';
  }

  @override
  String get tryImprove => 'Tentar melhorar';
}
