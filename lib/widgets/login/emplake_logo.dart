import 'package:flutter/material.dart';
import '../../theme/brand.dart';
import '../chalk_tile.dart';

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
    final brand = BrandColors.of(context);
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
                    // Mesmas peças de giz do tabuleiro; o resultado em giz amarelo.
                    ? Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2),
                        child: ChalkTile(
                          glyph: _parts[i],
                          size: widget.tileSize * 0.87,
                          accent: i == n - 1,
                        ),
                      )
                    : _OperatorGlyph(
                        glyph: _parts[i],
                        size: widget.tileSize,
                        color: brand.chalkWhite,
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
          style: brandHand(size: size * 0.62, color: color),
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
