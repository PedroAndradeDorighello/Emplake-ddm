import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../models/difficulty.dart';
import '../../models/user_progress.dart';
import '../../services/solvable_by_difficulty.dart';

/// Conta quantos números resolvidos pertencem a cada nível.
/// Usa o nível salvo na solução; sem solução salva → fácil.
Map<Difficulty, int> solvedPerLevel(UserProgress progress) {
  final counts = {for (final d in Difficulty.values) d: 0};
  for (final n in progress.solved.toSet()) {
    final d = progress.solutions[n]?.difficulty ?? Difficulty.easy;
    counts[d] = counts[d]! + 1;
  }
  return counts;
}

String levelLabel(AppLocalizations l10n, Difficulty d) => switch (d) {
  Difficulty.easy => l10n.easy,
  Difficulty.intermediate => l10n.intermediate,
  Difficulty.advanced => l10n.advanced,
  Difficulty.hard => l10n.hard,
};

/// Quatro anéis animados (um por nível) com resolvidos / resolvíveis.
class LevelRings extends StatelessWidget {
  const LevelRings({super.key, required this.progress, this.columns = 4});

  final UserProgress progress;

  /// 4 = uma linha; 2 = grade 2×2 (layout lado a lado com o mapa).
  final int columns;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final counts = solvedPerLevel(progress);
    const spacing = 12.0;

    return LayoutBuilder(
      builder: (context, constraints) {
        final cols = columns.clamp(1, 4);
        final itemWidth = (constraints.maxWidth - spacing * (cols - 1)) / cols;
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final d in Difficulty.values)
              SizedBox(
                width: itemWidth,
                child: _LevelRing(
                  label: levelLabel(l10n, d),
                  solved: counts[d]!,
                  total: solvableNumbersFor(d).length,
                  countText: l10n.progressLevelCount(
                    counts[d]!,
                    solvableNumbersFor(d).length,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _LevelRing extends StatelessWidget {
  const _LevelRing({
    required this.label,
    required this.solved,
    required this.total,
    required this.countText,
  });

  final String label;
  final int solved;
  final int total;
  final String countText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final fraction = total == 0 ? 0.0 : (solved / total).clamp(0.0, 1.0);
    final percent = fraction * 100;
    final percentText = solved == 0
        ? '0%'
        : percent < 1
        ? '<1%'
        : '${percent.round()}%';

    return LayoutBuilder(
      builder: (context, constraints) {
        final size = math.min(constraints.maxWidth, 120.0);
        final stroke = (size * 0.09).clamp(5.0, 11.0);
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox.square(
              dimension: size,
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: fraction),
                duration: const Duration(milliseconds: 1100),
                curve: Curves.easeOutCubic,
                builder: (context, value, _) {
                  return CustomPaint(
                    painter: _RingPainter(
                      value: value,
                      // Garante um traço visível quando há pelo menos 1.
                      minVisible: solved > 0 ? 0.015 : 0,
                      track: scheme.surfaceContainerHighest,
                      color: scheme.primary,
                      stroke: stroke,
                    ),
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.all(stroke + 2),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '$solved',
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: scheme.onSurface,
                                ),
                              ),
                              Text(
                                percentText,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelLarge,
            ),
            Text(
              countText,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.value,
    required this.minVisible,
    required this.track,
    required this.color,
    required this.stroke,
  });

  final double value;
  final double minVisible;
  final Color track;
  final Color color;
  final double stroke;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final arcRect = rect.deflate(stroke / 2);
    final trackPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..color = track;
    canvas.drawArc(arcRect, 0, math.pi * 2, false, trackPaint);

    final shown = value <= 0 ? 0.0 : math.max(value, minVisible);
    if (shown <= 0) return;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = color;
    canvas.drawArc(arcRect, -math.pi / 2, math.pi * 2 * shown, false, paint);
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.value != value ||
      old.minVisible != minVisible ||
      old.track != track ||
      old.color != color ||
      old.stroke != stroke;
}
