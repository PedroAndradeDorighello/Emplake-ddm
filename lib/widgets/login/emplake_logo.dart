import 'package:flutter/material.dart';

/// Marca do Emplake: uma pequena equação em "fichas" (3 + 4 = 7), montada só
/// com widgets, que entra com um leve escalonamento.
///
/// A equação é sempre lida da esquerda para a direita, mesmo em RTL.
class EmplakeLogo extends StatefulWidget {
  const EmplakeLogo({super.key, this.tileSize = 44});

  final double tileSize;

  @override
  State<EmplakeLogo> createState() => _EmplakeLogoState();
}

class _EmplakeLogoState extends State<EmplakeLogo>
    with SingleTickerProviderStateMixin {
  static const _parts = ['3', '+', '4', '=', '7'];

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );
  late final List<CurvedAnimation> _steps = [
    for (var i = 0; i < _parts.length; i++)
      CurvedAnimation(
        parent: _controller,
        curve: Interval(
          i / (_parts.length + 2),
          (i + 3) / (_parts.length + 2),
          curve: Curves.easeOutBack,
        ),
      ),
  ];
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    for (final a in _steps) {
      a.dispose();
    }
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final n = _parts.length;
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Semantics(
        label: '3 + 4 = 7',
        excludeSemantics: true,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < n; i++)
              _Staggered(
                animation: _steps[i],
                child: _isDigit(_parts[i])
                    ? _DigitTile(
                        glyph: _parts[i],
                        size: widget.tileSize,
                        // O resultado ganha a cor de destaque.
                        background: i == n - 1
                            ? scheme.tertiaryContainer
                            : scheme.primaryContainer,
                        foreground: i == n - 1
                            ? scheme.onTertiaryContainer
                            : scheme.onPrimaryContainer,
                      )
                    : _OperatorGlyph(
                        glyph: _parts[i],
                        size: widget.tileSize,
                        color: scheme.primary,
                      ),
              ),
          ],
        ),
      ),
    );
  }

  static bool _isDigit(String s) => '0123456789'.contains(s);
}

class _Staggered extends AnimatedWidget {
  const _Staggered({required Animation<double> animation, required this.child})
    : super(listenable: animation);

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final v = (listenable as Animation<double>).value;
    return Opacity(
      opacity: v.clamp(0.0, 1.0),
      child: Transform.translate(
        offset: Offset(0, (1 - v) * 14),
        child: Transform.scale(scale: 0.7 + 0.3 * v, child: child),
      ),
    );
  }
}

class _DigitTile extends StatelessWidget {
  const _DigitTile({
    required this.glyph,
    required this.size,
    required this.background,
    required this.foreground,
  });

  final String glyph;
  final double size;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(size * 0.28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        glyph,
        style: TextStyle(
          fontSize: size * 0.55,
          fontWeight: FontWeight.w900,
          color: foreground,
          height: 1,
        ),
      ),
    );
  }
}

class _OperatorGlyph extends StatelessWidget {
  const _OperatorGlyph({
    required this.glyph,
    required this.size,
    required this.color,
  });

  final String glyph;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size * 0.62,
      height: size,
      child: Center(
        child: Text(
          glyph,
          style: TextStyle(
            fontSize: size * 0.5,
            fontWeight: FontWeight.w800,
            color: color,
            height: 1,
          ),
        ),
      ),
    );
  }
}

/// Cartão discreto com os nomes dos integrantes da equipe.
class TeamCard extends StatelessWidget {
  const TeamCard({super.key, required this.names});

  final String names;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: scheme.surfaceContainerHighest.withValues(alpha: 0.7),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 16, 12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: scheme.secondaryContainer,
              foregroundColor: scheme.onSecondaryContainer,
              child: const Icon(Icons.groups_rounded, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                names,
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
