import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/app_localizations.dart';
import '../models/difficulty.dart';
import '../models/game_mode.dart';
import '../providers/auth_provider.dart';
import '../providers/game_provider.dart';
import '../providers/settings_provider.dart';
import '../providers/tutorial_provider.dart';
import '../services/complexity.dart';
import '../theme/brand.dart';
import '../widgets/account_button.dart';
import '../widgets/celebration.dart';
import '../widgets/coach_marks.dart';
import '../widgets/custom_loader.dart';
import '../widgets/forge_board.dart';
import '../widgets/game_modes.dart';
import '../widgets/hint_card.dart';
import '../widgets/level_pickers.dart';
import '../widgets/latex_preview.dart';

/// Número legível: inteiro sem casas, senão até 4 casas sem zeros à direita.
String formatValue(double? v) {
  if (v == null) return '?';
  if ((v - v.roundToDouble()).abs() < 1e-9) return v.round().toString();
  return v.toStringAsFixed(4).replaceFirst(RegExp(r'0+$'), '');
}

class GameScreen extends ConsumerStatefulWidget {
  const GameScreen({super.key});

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends ConsumerState<GameScreen> {
  final _boardKey = GlobalKey();
  final _paletteKey = GlobalKey();
  final _verifyKey = GlobalKey();
  final _focus = FocusNode(debugLabel: 'game-keys');
  bool _tutorialChecked = false;

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  String _feedback(AppLocalizations l10n, GameViewState game) =>
      switch (game.feedback) {
        VerifyFeedback.none => '',
        VerifyFeedback.correct => _correctText(l10n, game),
        VerifyFeedback.incorrect => l10n.notEqualValues(
          formatValue(game.leftValue),
          formatValue(game.rightValue),
        ),
        VerifyFeedback.invalid => l10n.invalidExpression,
        VerifyFeedback.missingEquals => l10n.missingEquals,
        VerifyFeedback.nonIntegerDivision => l10n.nonIntegerDivision,
        VerifyFeedback.divByZero => l10n.errorDivByZero,
        VerifyFeedback.negativeRoot => l10n.errorNegativeRoot,
        VerifyFeedback.badFactorial => l10n.errorFactorial,
        VerifyFeedback.unbalanced => l10n.errorUnbalanced,
        VerifyFeedback.missingNumber => l10n.errorMissingNumber,
      };

  /// Mensagem de acerto conforme o modo.
  String _correctText(AppLocalizations l10n, GameViewState game) {
    final m = game.mode;
    return switch (m.mode) {
      GameMode.zen => l10n.correct,
      GameMode.daily =>
        '${l10n.correct} ${l10n.dailyTimer(formatSeconds(m.dailyResult ?? 0))}',
      GameMode.chosen when game.alreadySolved =>
        '${l10n.correct} ${l10n.alreadySolvedNoPoints}',
      GameMode.streak when game.lastMultiplier > 1 =>
        '${l10n.correct} ${l10n.pointsMultiplier(game.lastPoints, game.lastMultiplier)}',
      GameMode.best => _bestText(l10n, game),
      _ => '${l10n.correct} ${l10n.pointsGained(game.lastPoints)}',
    };
  }

  String _bestText(AppLocalizations l10n, GameViewState game) {
    final target = optimalComplexity(game.puzzle.number);
    final yours = game.lastComplexity;
    if (target == null || yours == null)
      return '${l10n.correct} ${l10n.pointsGained(game.lastPoints)}';
    if (yours <= target)
      return '${l10n.bestOptimal} ${l10n.pointsGained(game.lastPoints)}';
    return '${l10n.correct} ${l10n.bestResult(yours, target)} ${l10n.pointsGained(game.lastPoints)}';
  }

  Future<void> _showTutorial() async {
    final l10n = AppLocalizations.of(context);
    await showCoachMarks(context, [
      CoachStep(
        target: _boardKey,
        title: l10n.tutorialStep1Title,
        body: l10n.tutorialStep1Body,
      ),
      CoachStep(
        target: _paletteKey,
        title: l10n.tutorialStep2Title,
        body: l10n.tutorialStep2Body,
      ),
      CoachStep(
        target: _verifyKey,
        title: l10n.tutorialStep3Title,
        body: l10n.tutorialStep3Body,
      ),
    ]);
    await ref.read(sharedPrefsProvider).setBool(kTutorialDoneKey, true);
    if (mounted) _focus.requestFocus();
  }

  /// Na primeira vez que o jogo aparece neste dispositivo, mostra o tutorial.
  void _maybeFirstTutorial() {
    if (_tutorialChecked) return;
    _tutorialChecked = true;
    if (ref.read(sharedPrefsProvider).getBool(kTutorialDoneKey) ?? false)
      return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _showTutorial();
    });
  }

  /// Atalhos no computador: digitar sinais, setas, Backspace, Ctrl+Z, Enter.
  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent)
      return KeyEventResult.ignored;
    final game = ref.read(gameProvider);
    final n = ref.read(gameProvider.notifier);
    final key = event.logicalKey;
    final ctrl =
        HardwareKeyboard.instance.isControlPressed ||
        HardwareKeyboard.instance.isMetaPressed;

    if (key == LogicalKeyboardKey.enter ||
        key == LogicalKeyboardKey.numpadEnter) {
      game.locked ? n.advance() : n.verify();
      return KeyEventResult.handled;
    }
    if (ctrl && key == LogicalKeyboardKey.keyZ) {
      n.undo();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.backspace ||
        key == LogicalKeyboardKey.delete) {
      n.backspace();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowLeft) {
      n.moveSelection(-1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowRight) {
      n.moveSelection(1);
      return KeyEventResult.handled;
    }
    // `character` pode vir vazio (alguns teclados/IMEs): cai para a tecla lógica,
    // cujo id é o próprio código do caractere para teclas imprimíveis.
    final numpad = {
      LogicalKeyboardKey.numpadAdd: '+',
      LogicalKeyboardKey.numpadSubtract: '-',
      LogicalKeyboardKey.numpadMultiply: '*',
      LogicalKeyboardKey.numpadDivide: '/',
      LogicalKeyboardKey.numpadEqual: '=',
      LogicalKeyboardKey.numpadParenLeft: '(',
      LogicalKeyboardKey.numpadParenRight: ')',
    };
    final ch =
        event.character ??
        numpad[key] ??
        (key.keyId < 0x80 ? String.fromCharCode(key.keyId) : null);
    final op = switch (ch) {
      '+' => '+',
      '-' => '-',
      '*' || 'x' || 'X' => '×',
      '/' || ':' => '÷',
      '(' => '(',
      ')' => ')',
      '|' => '|',
      '=' => '=',
      '!' => '!',
      '^' => '**',
      _ => null,
    };
    if (op != null && !ctrl && game.puzzle.difficulty.operators.contains(op)) {
      n.stamp(op);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final game = ref.watch(gameProvider);
    final notifier = ref.read(gameProvider.notifier);
    final isGuest = ref.watch(authProvider.select((a) => a.isGuest));
    final scheme = Theme.of(context).colorScheme;
    final brand = BrandColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    ref.listen(tutorialRequestProvider, (_, __) => _showTutorial());
    // Modo "Número escolhido": pede o número quando o jogo sinaliza.
    ref.listen(gameProvider.select((g) => g.mode.wantsPick), (prev, next) {
      if (next && prev != true) showChosenDialog(context, ref);
    });
    final mode = game.mode;

    if (game.loading) {
      return ForgeLoader(message: l10n.loadingProgress);
    }
    _maybeFirstTutorial();

    final guestBanner = isGuest
        ? Container(
            width: double.infinity,
            color: scheme.secondaryContainer.withValues(alpha: 0.5),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(l10n.guestBanner, style: textTheme.bodySmall),
          )
        : null;

    final levelPicker = Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            children: [
              const ModeButton(),
              const Spacer(),
              Text('${l10n.score}: '),
              // Pontuação sobe contando quando você acerta.
              TweenAnimationBuilder<int>(
                tween: IntTween(end: game.progress.score),
                duration: const Duration(milliseconds: 700),
                builder: (context, v, _) => Text(
                  '$v',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: scheme.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
        // Dois níveis independentes: Ferramentas (sinais) e Número (dificuldade).
        const LevelPickers(),
        ModeBanner(game: game),
      ],
    );

    final feedbackText = _feedback(l10n, game);
    final boardArea = <Widget>[
      const SizedBox(height: 12),
      // Selo com a dificuldade do número em jogo.
      Center(child: NumberDifficultyBadge(number: game.puzzle.number)),
      const SizedBox(height: 8),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Text(
          l10n.selectSlot,
          style: textTheme.bodySmall,
          textAlign: TextAlign.center,
        ),
      ),
      const SizedBox(height: 12),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: ShakeOnChange(
          trigger: game.failCount,
          child: KeyedSubtree(
            key: _boardKey,
            child: ForgeBoard(
              puzzle: game.puzzle,
              resetKey: game.resetAnim,
              locked: game.frozen,
              onSelect: notifier.selectSlot,
              onHoverSelect: (id) => notifier.selectSlot(id, silent: true),
              onDrop: notifier.drop,
              onRemove: notifier.removePlaced,
            ),
          ),
        ),
      ),
      const SizedBox(height: 8),
      // A fórmula é lida da esquerda para a direita em qualquer idioma.
      Directionality(
        textDirection: TextDirection.ltr,
        child: LatexPreview(
          expression: game.puzzle.displayExpression,
          difficulty: game.puzzle.difficulty,
          canShowSteps: game.locked,
        ),
      ),
      if (game.hintLevel > 0 && game.hintSolution != null && !game.locked)
        HintCard(
          solution: game.hintSolution!,
          digits: game.puzzle.digits,
          level: game.hintLevel,
          onMore: notifier.requestHint,
          note: switch (mode.mode) {
            GameMode.daily => l10n.dailyHintPenalty,
            GameMode.zen => '',
            _ => null,
          },
        ),
      if (game.hintMissing)
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: Text(l10n.hintUnavailable, style: textTheme.bodySmall),
        ),
      AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: game.feedback == VerifyFeedback.none
            ? const SizedBox(height: 8)
            : Padding(
                key: ValueKey('${game.feedback}-${game.failCount}'),
                padding: const EdgeInsets.all(12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      game.locked ? Icons.check_circle : Icons.error_outline,
                      color: game.locked ? scheme.primary : scheme.error,
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        feedbackText,
                        style: TextStyle(
                          color: game.locked ? scheme.primary : scheme.error,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    ];

    // Fim do tempo / desafio do dia feito: o resultado ocupa o lugar dos sinais.
    final Widget palette = mode.timeUp
        ? const RunResultCard()
        : mode.dailyDone
        ? const DailyDoneCard()
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
                child: Text(l10n.operatorsForLevel),
              ),
              AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: game.frozen ? 0.4 : 1,
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: KeyedSubtree(
                    key: _paletteKey,
                    child: OperatorStamps(
                      operators: game.puzzle.difficulty.operators,
                      enabled: !game.frozen,
                      onStamp: notifier.stamp,
                    ),
                  ),
                ),
              ),
            ],
          );

    final compactButton = OutlinedButton.styleFrom(
      padding: const EdgeInsets.symmetric(horizontal: 8),
    );
    final actions = SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        child: mode.timeUp || mode.dailyDone
            ? const SizedBox.shrink()
            : game.locked && mode.mode == GameMode.best
            // Melhor solução: dá para voltar e baixar a complexidade do mesmo número.
            ? Row(
                children: [
                  if ((game.lastComplexity ?? 0) >
                      (optimalComplexity(game.puzzle.number) ?? 0)) ...[
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: notifier.improve,
                        icon: const Icon(Icons.trending_down_rounded),
                        label: _FitLabel(l10n.tryImprove),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: notifier.advance,
                      icon: const Icon(Icons.arrow_forward),
                      label: _FitLabel(l10n.nextPuzzle),
                    ),
                  ),
                ],
              )
            : game.locked
            ? SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: scheme.tertiary,
                    foregroundColor: scheme.onTertiary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: notifier.advance,
                  icon: const Icon(Icons.arrow_forward),
                  label: Text(l10n.nextPuzzle),
                ),
              )
            : Row(
                children: [
                  // Ícones sólidos com cores explícitas: legíveis em lousa e papel.
                  IconButton.outlined(
                    tooltip: l10n.undo,
                    style: IconButton.styleFrom(
                      foregroundColor: brand.onTile,
                      backgroundColor: brand.tile,
                      side: BorderSide(color: brand.tileEdge, width: 1.5),
                    ),
                    onPressed: game.canUndo ? notifier.undo : null,
                    icon: const Icon(Icons.undo_rounded),
                  ),
                  const SizedBox(width: 4),
                  if (mode.mode.allowsHints)
                    IconButton.filled(
                      tooltip: l10n.hint,
                      style: IconButton.styleFrom(
                        backgroundColor: brand.chalkYellow,
                        foregroundColor: brand.inkOn(brand.chalkYellow),
                      ),
                      onPressed: game.hintLevel < kMaxHints && !game.hintMissing
                          ? notifier.requestHint
                          : null,
                      icon: const Icon(Icons.lightbulb_rounded),
                    ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      style: compactButton,
                      onPressed: notifier.clearOps,
                      child: _FitLabel(l10n.clear),
                    ),
                  ),
                  if (mode.mode != GameMode.daily) ...[
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton(
                        style: compactButton,
                        onPressed: notifier.skip,
                        child: _FitLabel(
                          mode.mode == GameMode.chosen
                              ? l10n.chosenAgain
                              : l10n.skip,
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 2,
                    child: FilledButton(
                      key: _verifyKey,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                      onPressed: notifier.verify,
                      child: _FitLabel(l10n.verify),
                    ),
                  ),
                ],
              ),
      ),
    );

    final body = LayoutBuilder(
      builder: (context, constraints) {
        // Desktop largo: tabuleiro à esquerda, sinais e botões à direita.
        if (constraints.maxWidth >= 1000 && constraints.maxHeight >= 520) {
          return Column(
            children: [
              ?guestBanner,
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1280),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 3,
                          child: SingleChildScrollView(
                            child: Column(
                              children: [levelPicker, ...boardArea],
                            ),
                          ),
                        ),
                        const VerticalDivider(width: 1),
                        Expanded(
                          flex: 2,
                          child: Column(
                            children: [
                              Expanded(
                                child: SingleChildScrollView(
                                  padding: const EdgeInsets.fromLTRB(
                                    16,
                                    24,
                                    16,
                                    16,
                                  ),
                                  child: palette,
                                ),
                              ),
                              actions,
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        }
        final content = [?guestBanner, levelPicker, ...boardArea];
        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: constraints.maxHeight < 620
                // Telas baixas (celular deitado, janela pequena): tudo rola junto.
                ? Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              ...content,
                              Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  16,
                                  0,
                                  16,
                                  16,
                                ),
                                child: palette,
                              ),
                            ],
                          ),
                        ),
                      ),
                      actions,
                    ],
                  )
                : Column(
                    children: [
                      ...content,
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                          child: palette,
                        ),
                      ),
                      actions,
                    ],
                  ),
          ),
        );
      },
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          // Atalho para ligar/desligar a música sem sair do jogo.
          Consumer(
            builder: (context, ref, _) {
              final musicOn = ref.watch(
                settingsProvider.select((s) => s.musicOn),
              );
              return IconButton(
                tooltip: musicOn ? l10n.musicOff : l10n.musicOn,
                onPressed: ref.read(settingsProvider.notifier).toggleMusic,
                icon: Icon(
                  musicOn ? Icons.music_note_rounded : Icons.music_off_rounded,
                ),
              );
            },
          ),
          const AccountButton(),
        ],
      ),
      body: Focus(
        focusNode: _focus,
        autofocus: true,
        onKeyEvent: _onKey,
        child: Stack(
          children: [
            Positioned.fill(child: body),
            Positioned.fill(
              child: ConfettiBurst(
                trigger: game.locked
                    ? game.resetAnim * 10000 + game.puzzle.number
                    : -1,
                active: game.locked,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Rótulo de botão que encolhe em vez de ser cortado (idiomas com palavras longas).
class _FitLabel extends StatelessWidget {
  const _FitLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return FittedBox(fit: BoxFit.scaleDown, child: Text(text, maxLines: 1));
  }
}
