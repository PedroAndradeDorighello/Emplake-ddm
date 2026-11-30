import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/app_localizations.dart';
import '../models/difficulty.dart';
import '../providers/auth_provider.dart';
import '../providers/game_provider.dart';
import '../widgets/account_button.dart';
import '../widgets/custom_loader.dart';
import '../widgets/forge_board.dart';
import '../widgets/latex_preview.dart';

class GameScreen extends ConsumerWidget {
  const GameScreen({super.key});

  String _feedback(AppLocalizations l10n, VerifyFeedback f) => switch (f) {
    VerifyFeedback.none => '',
    VerifyFeedback.correct => l10n.correct,
    VerifyFeedback.incorrect => l10n.incorrect,
    VerifyFeedback.invalid => l10n.invalidExpression,
    VerifyFeedback.missingEquals => l10n.missingEquals,
    VerifyFeedback.nonIntegerDivision => l10n.nonIntegerDivision,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final game = ref.watch(gameProvider);
    final notifier = ref.read(gameProvider.notifier);
    final isGuest = ref.watch(authProvider.select((a) => a.isGuest));
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    if (game.loading) {
      return ForgeLoader(message: l10n.loadingProgress);
    }

    final header = <Widget>[
      if (isGuest)
        Container(
          width: double.infinity,
          color: scheme.secondaryContainer.withValues(alpha: 0.5),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(l10n.guestBanner, style: textTheme.bodySmall),
        ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
        child: Row(
          children: [
            Text(l10n.difficulty),
            const Spacer(),
            Text('${l10n.score}: ${game.progress.score}'),
          ],
        ),
      ),
      // Wrap em vez de rolagem horizontal: os 4 níveis ficam sempre visíveis.
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: [
            for (final d in Difficulty.values)
              ChoiceChip(
                label: Text(switch (d) {
                  Difficulty.easy => l10n.easy,
                  Difficulty.intermediate => l10n.intermediate,
                  Difficulty.advanced => l10n.advanced,
                  Difficulty.hard => l10n.hard,
                }),
                selected: game.puzzle.difficulty == d,
                onSelected: (_) => notifier.setDifficulty(d),
              ),
          ],
        ),
      ),
      const SizedBox(height: 16),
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
        child: ForgeBoard(
          puzzle: game.puzzle,
          resetKey: game.resetAnim,
          locked: game.locked,
          onSelect: notifier.selectSlot,
          onDrop: notifier.drop,
          onRemove: notifier.removePlaced,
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
      AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: game.feedback == VerifyFeedback.none
            ? const SizedBox(height: 8)
            : Padding(
                key: ValueKey(game.feedback),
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
                        _feedback(l10n, game.feedback),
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
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(l10n.operatorsForLevel),
        ),
      ),
    ];

    final palette = AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: game.locked ? 0.4 : 1,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: OperatorStamps(
          operators: game.puzzle.difficulty.operators,
          enabled: !game.locked,
          onStamp: notifier.stamp,
        ),
      ),
    );

    final compactButton = OutlinedButton.styleFrom(
      padding: const EdgeInsets.symmetric(horizontal: 8),
    );

    final actions = SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        child: game.locked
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
                  IconButton.outlined(
                    tooltip: l10n.undo,
                    onPressed: game.canUndo ? notifier.undo : null,
                    icon: const Icon(Icons.undo),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: notifier.clearOps,
                      style: compactButton,
                      child: _FitLabel(l10n.clear),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: notifier.skip,
                      style: compactButton,
                      child: _FitLabel(l10n.skip),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 2,
                    child: FilledButton(
                      onPressed: notifier.verify,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                      child: _FitLabel(l10n.verify),
                    ),
                  ),
                ],
              ),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: const [AccountButton()],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: LayoutBuilder(
            builder: (context, constraints) {
              // Telas baixas (celular deitado, janela pequena): tudo rola junto,
              // em vez de estourar a coluna. Os botões ficam sempre visíveis.
              if (constraints.maxHeight < 620) {
                return Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            ...header,
                            Padding(
                              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                              child: palette,
                            ),
                          ],
                        ),
                      ),
                    ),
                    actions,
                  ],
                );
              }
              return Column(
                children: [
                  ...header,
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: palette,
                    ),
                  ),
                  actions,
                ],
              );
            },
          ),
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
