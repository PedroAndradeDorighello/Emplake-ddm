import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Campo sutil de símbolos matemáticos flutuando atrás da tela de login.
///
/// Tudo é desenhado por um único [CustomPainter] guiado por um único
/// [AnimationController]; nenhum símbolo vira widget. O posicionamento é
/// pseudoaleatório com semente fixa, então o padrão é sempre o mesmo.
class MathSymbolBackground extends StatefulWidget {
  const MathSymbolBackground({
    super.key,
    this.symbolCount = 36,
    this.seed = 7,
    this.period = const Duration(seconds: 60),
  });

  final int symbolCount;
  final int seed;

  /// Duração de um ciclo completo; o movimento fecha o laço sem saltos.
  final Duration period;

  @override
  State<MathSymbolBackground> createState() => _MathSymbolBackgroundState();
}

class _MathSymbolBackgroundState extends State<MathSymbolBackground>
    with SingleTickerProviderStateMixin {
  static const _glyphs = [
    '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', //
    '+', '−', '×', '÷', '=', '√', '!', '(', ')', '^', '%', 'π',
  ];

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.period,
  );

  late List<_Symbol> _symbols = _generate();
  List<TextPainter> _painters = const [];
  List<Color>? _paintersPalette;

  List<_Symbol> _generate() {
    final rnd = math.Random(widget.seed);
    return List.generate(widget.symbolCount, (i) {
      // Números inteiros de ciclos garantem que t=0 e t=1 coincidam.
      final cycles = 1 + rnd.nextInt(2);
      return _Symbol(
        glyphIndex: rnd.nextInt(_glyphs.length),
        x: rnd.nextDouble(),
        y: rnd.nextDouble(),
        size: 18 + rnd.nextDouble() * 30,
        driftX: 12 + rnd.nextDouble() * 28,
        driftY: 12 + rnd.nextDouble() * 28,
        cyclesX: cycles,
        cyclesY: 1 + rnd.nextInt(2),
        phase: rnd.nextDouble(),
        angle: (rnd.nextDouble() - 0.5) * math.pi / 2,
        spin: (rnd.nextBool() ? 1 : -1) * (rnd.nextDouble() * 0.5),
        alpha: 0.05 + rnd.nextDouble() * 0.08,
        accent: rnd.nextInt(3),
      );
    });
  }

  @override
  void didUpdateWidget(MathSymbolBackground oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.period != widget.period) {
      _controller.duration = widget.period;
    }
    if (oldWidget.seed != widget.seed ||
        oldWidget.symbolCount != widget.symbolCount) {
      _symbols = _generate();
      _paintersPalette = null;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  /// Mede cada símbolo uma única vez (por paleta) em vez de a cada quadro.
  void _ensurePainters(List<Color> palette) {
    if (_painters.length == _symbols.length &&
        _paintersPalette != null &&
        listEquals(_paintersPalette, palette)) {
      return;
    }
    for (final p in _painters) {
      p.dispose();
    }
    _painters = [
      for (final s in _symbols)
        TextPainter(
          text: TextSpan(
            text: _glyphs[s.glyphIndex],
            style: TextStyle(
              color: palette[s.accent].withValues(alpha: s.alpha),
              fontSize: s.size,
              fontWeight: FontWeight.w800,
              height: 1,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout(),
    ];
    _paintersPalette = palette;
  }

  @override
  void dispose() {
    _controller.dispose();
    for (final p in _painters) {
      p.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    _ensurePainters([scheme.primary, scheme.tertiary, scheme.onSurface]);
    return IgnorePointer(
      child: ExcludeSemantics(
        child: RepaintBoundary(
          child: CustomPaint(
            size: Size.infinite,
            painter: _MathSymbolPainter(
              animation: _controller,
              symbols: _symbols,
              painters: _painters,
            ),
          ),
        ),
      ),
    );
  }
}

class _Symbol {
  const _Symbol({
    required this.glyphIndex,
    required this.x,
    required this.y,
    required this.size,
    required this.driftX,
    required this.driftY,
    required this.cyclesX,
    required this.cyclesY,
    required this.phase,
    required this.angle,
    required this.spin,
    required this.alpha,
    required this.accent,
  });

  final int glyphIndex;
  final double x, y; // posição base, fração da área
  final double size;
  final double driftX, driftY; // amplitude em px
  final int cyclesX, cyclesY;
  final double phase;
  final double angle; // rotação base (rad)
  final double spin; // amplitude da oscilação de rotação (rad)
  final double alpha;
  final int accent;
}

class _MathSymbolPainter extends CustomPainter {
  _MathSymbolPainter({
    required this.animation,
    required this.symbols,
    required this.painters,
  }) : super(repaint: animation);

  final Animation<double> animation;
  final List<_Symbol> symbols;
  final List<TextPainter> painters;

  static const _twoPi = math.pi * 2;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty || painters.length != symbols.length) return;
    final t = animation.value;
    for (var i = 0; i < symbols.length; i++) {
      final s = symbols[i];
      final tp = painters[i];
      final a = _twoPi * (s.phase + t * s.cyclesX);
      final b = _twoPi * (s.phase * 1.7 + t * s.cyclesY);
      final dx = s.x * size.width + math.sin(a) * s.driftX;
      final dy = s.y * size.height + math.cos(b) * s.driftY;
      final rot = s.angle + math.sin(a) * s.spin;

      canvas.save();
      canvas.translate(dx, dy);
      canvas.rotate(rot);
      tp.paint(canvas, Offset(-tp.width / 2, -tp.height / 2));
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_MathSymbolPainter old) =>
      old.symbols != symbols || old.painters != painters;
}
