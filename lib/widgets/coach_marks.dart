import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

class CoachStep {
  const CoachStep({required this.target, required this.title, required this.body});

  final GlobalKey target;
  final String title;
  final String body;
}

/// Tutorial guiado: escurece a tela, recorta um "buraco" em volta do
/// elemento de cada passo e mostra um cartão com o texto.
Future<void> showCoachMarks(BuildContext context, List<CoachStep> steps) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.transparent,
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (ctx, _, __) => _CoachOverlay(steps: steps),
    transitionBuilder: (ctx, anim, _, child) => FadeTransition(opacity: anim, child: child),
  );
}

class _CoachOverlay extends StatefulWidget {
  const _CoachOverlay({required this.steps});

  final List<CoachStep> steps;

  @override
  State<_CoachOverlay> createState() => _CoachOverlayState();
}

class _CoachOverlayState extends State<_CoachOverlay> {
  int _index = 0;
  Timer? _follow;
  Rect? _lastHole;

  @override
  void initState() {
    super.initState();
    // A tela de jogo ainda pode estar se ajeitando (fontes, selo, animação de
    // entrada): o recorte acompanha o elemento enquanto o tutorial está aberto.
    _follow = Timer.periodic(const Duration(milliseconds: 250), (_) {
      if (!mounted) return;
      final hole = _rectOf(widget.steps[_index].target, MediaQuery.sizeOf(context));
      if (hole != _lastHole) setState(() {});
    });
  }

  @override
  void dispose() {
    _follow?.cancel();
    super.dispose();
  }

  Rect _rectOf(GlobalKey key, Size screen) {
    final box = key.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) {
      return Rect.fromCenter(center: screen.center(Offset.zero), width: 0, height: 0);
    }
    final topLeft = box.localToGlobal(Offset.zero);
    return (topLeft & box.size).inflate(8);
  }

  void _next() {
    if (_index < widget.steps.length - 1) {
      setState(() => _index++);
    } else {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final screen = MediaQuery.sizeOf(context);
    final step = widget.steps[_index];
    final hole = _rectOf(step.target, screen);
    _lastHole = hole;
    final last = _index == widget.steps.length - 1;
    // Cartão vai embaixo do alvo se houver espaço; senão, em cima.
    final below = hole.bottom + 220 < screen.height;
    const cardWidth = 360.0;
    final narrow = screen.width < cardWidth + 24;
    // Em tela estreita o cartão ocupa a largura toda (o clamp teria limites invertidos).
    final left = narrow
        ? 12.0
        : (hole.center.dx - cardWidth / 2).clamp(12.0, screen.width - cardWidth - 12).toDouble();

    return Material(
      type: MaterialType.transparency,
      child: Stack(
        children: [
          Positioned.fill(
            child: TweenAnimationBuilder<Rect?>(
              tween: RectTween(end: hole),
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              builder: (context, rect, _) => CustomPaint(
                painter: _HolePainter(rect ?? hole, Colors.black.withValues(alpha: 0.62), scheme.primary),
              ),
            ),
          ),
          Positioned(
            left: left,
            right: narrow ? 12 : null,
            top: below ? hole.bottom + 12 : null,
            bottom: below ? null : screen.height - hole.top + 12,
            width: narrow ? null : cardWidth,
            child: Card(
              // O tema deixa cards translúcidos; aqui o texto precisa de fundo sólido.
              color: scheme.surfaceContainerHigh,
              elevation: 8,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 8, 8),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${_index + 1}/${widget.steps.length} · ${step.title}',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 6),
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 8),
                      child: Text(step.body),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        if (!last)
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: Text(l10n.tutorialSkip),
                          ),
                        const Spacer(),
                        FilledButton(
                          onPressed: _next,
                          child: Text(last ? l10n.tutorialDone : l10n.tutorialNext),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HolePainter extends CustomPainter {
  _HolePainter(this.hole, this.shade, this.ring);

  final Rect hole;
  final Color shade;
  final Color ring;

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(hole, const Radius.circular(14));
    final path = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(Offset.zero & size)
      ..addRRect(rrect);
    canvas.drawPath(path, Paint()..color = shade);
    canvas.drawRRect(
      rrect,
      Paint()
        ..color = ring
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
  }

  @override
  bool shouldRepaint(covariant _HolePainter old) => old.hole != hole || old.shade != shade;
}
