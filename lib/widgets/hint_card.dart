import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';

import '../l10n/app_localizations.dart';
import '../providers/game_provider.dart';
import '../services/latex_converter.dart';
import '../services/solver.dart';

/// Monta a solução com parte dos espaços escondidos por `?`.
/// Nível 1: só o espaço do `=`. Nível 2: mais um espaço. Nível 3: tudo.
String maskedSolution(String solution, List<int> digits, int level) {
  final slots = slotsOf(solution);
  final revealed = <int>{};
  for (var i = 0; i < slots.length; i++) {
    if (slots[i].contains('=')) revealed.add(i);
  }
  if (level >= 2) {
    // Primeiro espaço com sinal que ainda não foi mostrado.
    for (var i = 0; i < slots.length; i++) {
      if (!revealed.contains(i) && slots[i].isNotEmpty) {
        revealed.add(i);
        break;
      }
    }
  }
  if (level >= kMaxHints) {
    revealed.addAll(List.generate(slots.length, (i) => i));
  }
  final b = StringBuffer();
  for (var i = 0; i < slots.length; i++) {
    final isEnd = i == 0 || i == slots.length - 1;
    if (revealed.contains(i)) {
      b.write(slots[i]);
    } else if (!isEnd || slots[i].isNotEmpty) {
      // Pontas vazias não aparecem; vãos entre dígitos escondidos viram `?`.
      b.write('?');
    }
    if (i < digits.length) b.write(digits[i]);
  }
  return b.toString();
}

class HintCard extends StatelessWidget {
  const HintCard({
    super.key,
    required this.solution,
    required this.digits,
    required this.level,
    required this.onMore,
    this.note,
  });

  /// Texto do rodapé no lugar do custo padrão ("" esconde).
  final String? note;

  final String solution;
  final List<int> digits;
  final int level;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final masked = maskedSolution(solution, digits, level);
    final latex = expressionToLatex(masked)
        .replaceAll('?', r'\,{\color{gray}\square}\,');
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      color: scheme.tertiaryContainer,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 8, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.lightbulb,
                  color: scheme.onTertiaryContainer,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.hintTitle(level, kMaxHints),
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: scheme.onTertiaryContainer,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (level < kMaxHints)
                  TextButton.icon(
                    onPressed: onMore,
                    icon: const Icon(Icons.add, size: 18),
                    label: Text(l10n.moreHint),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Directionality(
              textDirection: TextDirection.ltr,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Math.tex(
                  latex,
                  mathStyle: MathStyle.display,
                  textStyle: TextStyle(
                    fontSize: 22,
                    color: scheme.onTertiaryContainer,
                  ),
                  onErrorFallback: (_) => Text(masked),
                ),
              ),
            ),
            const SizedBox(height: 4),
            if (note != '' || level >= kMaxHints)
              Text(
                level < kMaxHints
                    ? (note ?? l10n.hintCostNote)
                    : l10n.hintNoMore,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: scheme.onTertiaryContainer),
              ),
          ],
        ),
      ),
    );
  }
}
