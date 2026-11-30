import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

/// Mapa de calor dos 9000 números (1000–9999) desenhado num único
/// [CustomPainter]. Cada linha é uma centena (ex.: 4300–4399) e cada
/// coluna os dois últimos dígitos (00–99): 100 colunas × 90 linhas.
class NumberMap extends StatelessWidget {
  const NumberMap({
    super.key,
    required this.solved,
    required this.skipped,
    required this.onSolvedTap,
  });

  final Set<int> solved;
  final Set<int> skipped;
  final ValueChanged<int> onSolvedTap;

  static const int first = 1000;
  static const int columns = 100;
  static const int rows = 90;
  static const double gutter = 34;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final solvedColor = scheme.primary;
    final skippedColor = Color.alphaBlend(
      scheme.tertiary.withValues(alpha: 0.55),
      scheme.surfaceContainerHighest,
    );
    final emptyColor = scheme.surfaceContainerHighest;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(l10n.progressMapTitle, style: theme.textTheme.titleMedium),
        const SizedBox(height: 4),
        Text(l10n.progressMapHint, style: theme.textTheme.bodySmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 16,
          runSpacing: 4,
          children: [
            _LegendItem(color: solvedColor, label: l10n.solvedCount),
            _LegendItem(color: skippedColor, label: l10n.skippedCount),
            _LegendItem(
              color: emptyColor,
              label: l10n.legendNotYet,
              border: scheme.outlineVariant,
            ),
          ],
        ),
        const SizedBox(height: 10),
        // O mapa é sempre LTR (números crescem da esquerda p/ direita).
        Directionality(
          textDirection: TextDirection.ltr,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final cell = (width - gutter) / columns;
              final height = cell * rows;
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapUp: (d) {
                  final n = _hit(d.localPosition, cell);
                  if (n != null) onSolvedTap(n);
                },
                child: MouseRegion(
                  cursor: solved.isEmpty
                      ? MouseCursor.defer
                      : SystemMouseCursors.click,
                  child: RepaintBoundary(
                    child: CustomPaint(
                      size: Size(width, height),
                      painter: _NumberMapPainter(
                        solved: solved,
                        skipped: skipped,
                        cell: cell,
                        solvedColor: solvedColor,
                        skippedColor: skippedColor,
                        emptyColor: emptyColor,
                        gridColor: scheme.surface,
                        labelStyle: theme.textTheme.labelSmall!.copyWith(
                          fontSize: 9,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  /// Converte a posição do toque num número resolvido. Como as células
  /// são pequenas no celular, procura o resolvido mais próximo num raio
  /// de ~10 px quando o toque não cai exatamente num.
  int? _hit(Offset p, double cell) {
    if (cell <= 0) return null;
    final x = p.dx - gutter;
    final y = p.dy;
    if (x < -cell || y < -cell) return null;
    final col = (x / cell).floor().clamp(0, columns - 1);
    final row = (y / cell).floor().clamp(0, rows - 1);
    final exact = first + row * columns + col;
    if (solved.contains(exact)) return exact;

    final radius = math.max(1, (10 / cell).ceil());
    int? best;
    var bestDist = double.infinity;
    for (var dr = -radius; dr <= radius; dr++) {
      for (var dc = -radius; dc <= radius; dc++) {
        final r = row + dr;
        final c = col + dc;
        if (r < 0 || r >= rows || c < 0 || c >= columns) continue;
        final n = first + r * columns + c;
        if (!solved.contains(n)) continue;
        final cx = (c + 0.5) * cell;
        final cy = (r + 0.5) * cell;
        final dist = (Offset(cx, cy) - Offset(x, y)).distance;
        if (dist <= 10 + cell / 2 && dist < bestDist) {
          bestDist = dist;
          best = n;
        }
      }
    }
    return best;
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.color, required this.label, this.border});

  final Color color;
  final String label;
  final Color? border;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
            border: border == null ? null : Border.all(color: border!),
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

class _NumberMapPainter extends CustomPainter {
  _NumberMapPainter({
    required this.solved,
    required this.skipped,
    required this.cell,
    required this.solvedColor,
    required this.skippedColor,
    required this.emptyColor,
    required this.gridColor,
    required this.labelStyle,
  });

  final Set<int> solved;
  final Set<int> skipped;
  final double cell;
  final Color solvedColor;
  final Color skippedColor;
  final Color emptyColor;
  final Color gridColor;
  final TextStyle labelStyle;

  @override
  void paint(Canvas canvas, Size size) {
    const gutter = NumberMap.gutter;
    const cols = NumberMap.columns;
    const rows = NumberMap.rows;
    if (cell <= 0) return;

    // Espaço entre células só quando há pixels sobrando.
    final gap = cell >= 6 ? 1.0 : (cell >= 4 ? 0.5 : 0.0);
    final mapRect = Rect.fromLTWH(gutter, 0, cell * cols, cell * rows);

    // Fundo = "ainda não".
    canvas.drawRRect(
      RRect.fromRectAndRadius(mapRect, const Radius.circular(4)),
      Paint()..color = emptyColor,
    );

    final paint = Paint()..isAntiAlias = false;
    void fill(int n, Color color) {
      final i = n - NumberMap.first;
      if (i < 0 || i >= cols * rows) return;
      final r = i ~/ cols;
      final c = i % cols;
      paint.color = color;
      canvas.drawRect(
        Rect.fromLTWH(
          gutter + c * cell + gap / 2,
          r * cell + gap / 2,
          cell - gap,
          cell - gap,
        ),
        paint,
      );
    }

    for (final n in skipped) {
      if (!solved.contains(n)) fill(n, skippedColor);
    }
    for (final n in solved) {
      fill(n, solvedColor);
    }

    // Separadores a cada milhar + rótulos na margem esquerda.
    final sep = Paint()
      ..color = gridColor
      ..strokeWidth = math.max(1, cell * 0.35);
    for (var r = 10; r < rows; r += 10) {
      final y = r * cell;
      canvas.drawLine(Offset(gutter, y), Offset(mapRect.right, y), sep);
    }
    // Divisória central (x000–x049 | x050–x099) ajuda a localizar colunas.
    final mid = Paint()
      ..color = gridColor.withValues(alpha: 0.6)
      ..strokeWidth = math.max(0.75, cell * 0.2);
    final midX = gutter + 50 * cell;
    canvas.drawLine(Offset(midX, 0), Offset(midX, mapRect.bottom), mid);

    for (var r = 0; r < rows; r += 10) {
      final tp = TextPainter(
        text: TextSpan(
          text: '${NumberMap.first + r * cols}',
          style: labelStyle,
        ),
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: gutter - 4);
      tp.paint(canvas, Offset(gutter - 4 - tp.width, r * cell));
    }
  }

  @override
  bool shouldRepaint(_NumberMapPainter old) =>
      !identical(old.solved, solved) ||
      !identical(old.skipped, skipped) ||
      old.cell != cell ||
      old.solvedColor != solvedColor ||
      old.skippedColor != skippedColor ||
      old.emptyColor != emptyColor ||
      old.gridColor != gridColor ||
      old.labelStyle != labelStyle;
}
