import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Chuva de confete desenhada num único CustomPainter. Dispara de novo
/// sempre que [trigger] muda (e não no primeiro build).
class ConfettiBurst extends StatefulWidget {
  const ConfettiBurst({super.key, required this.trigger, required this.active});

  final int trigger;
  final bool active;

  @override
  State<ConfettiBurst> createState() => _ConfettiBurstState();
}

class _Piece {
  _Piece(math.Random r, this.color)
      : x = r.nextDouble(),
        vx = (r.nextDouble() - 0.5) * 0.6,
        vy = -0.4 - r.nextDouble() * 0.7,
        spin = (r.nextDouble() - 0.5) * 14,
        size = 6 + r.nextDouble() * 7;

  final double x;
  final double vx;
  final double vy;
  final double spin;
  final double size;
  final Color color;
}

class _ConfettiBurstState extends State<ConfettiBurst> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );
  List<_Piece> _pieces = const [];

  @override
  void didUpdateWidget(covariant ConfettiBurst oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.active && widget.trigger != oldWidget.trigger) _fire();
  }

  void _fire() {
    if (MediaQuery.of(context).disableAnimations) return;
    final scheme = Theme.of(context).colorScheme;
    final colors = [scheme.primary, scheme.secondary, scheme.tertiary, Colors.amber, Colors.pinkAccent];
    final r = math.Random();
    _pieces = List.generate(70, (i) => _Piece(r, colors[i % colors.length]));
    _controller.forward(from: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) => _controller.isAnimating
            ? CustomPaint(
                size: Size.infinite,
                painter: _ConfettiPainter(_pieces, _controller.value),
              )
            : const SizedBox.shrink(),
      ),
    );
  }
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter(this.pieces, this.t);

  final List<_Piece> pieces;
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    final fade = t < 0.7 ? 1.0 : (1 - (t - 0.7) / 0.3);
    for (final p in pieces) {
      // Sobe a partir do meio da tela e cai com gravidade.
      final x = (p.x + p.vx * t) * size.width;
      final y = size.height * (0.45 + p.vy * t + 1.1 * t * t);
      paint.color = p.color.withValues(alpha: fade.clamp(0.0, 1.0));
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(p.spin * t);
      canvas.drawRect(Rect.fromCenter(center: Offset.zero, width: p.size, height: p.size * 0.5), paint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter old) => old.t != t;
}

/// Balança o filho para os lados quando [trigger] muda (erro na verificação).
class ShakeOnChange extends StatelessWidget {
  const ShakeOnChange({super.key, required this.trigger, required this.child});

  final int trigger;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (trigger == 0 || MediaQuery.of(context).disableAnimations) return child;
    return TweenAnimationBuilder<double>(
      key: ValueKey(trigger),
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 420),
      builder: (context, t, child) => Transform.translate(
        offset: Offset(math.sin(t * math.pi * 6) * (1 - t) * 12, 0),
        child: child,
      ),
      child: child,
    );
  }
}
