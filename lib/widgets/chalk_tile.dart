import 'package:flutter/material.dart';

import '../theme/brand.dart';

/// Peça da identidade "Lousa e giz": plaquinha de giz na lousa (escuro) ou
/// etiqueta de papel com tinta azul (claro). Usada nos dígitos do tabuleiro,
/// no logo e nas miniaturas das Configurações.
class ChalkTile extends StatelessWidget {
  const ChalkTile({
    super.key,
    required this.glyph,
    required this.size,
    this.accent = false,
    this.brand,
  });

  final String glyph;
  final double size;

  /// Destaque (giz amarelo): usado no resultado do logo.
  final bool accent;

  /// Força uma paleta (miniaturas das Configurações); senão usa a do tema.
  final BrandColors? brand;

  @override
  Widget build(BuildContext context) {
    final b = brand ?? BrandColors.of(context);
    final background = accent && !b.isBoard ? b.chalkYellow : b.tile;
    final ink = accent && b.isBoard ? b.chalkYellow : (accent ? b.inkOn(b.chalkYellow) : b.onTile);
    return Container(
      width: size,
      height: size * 1.15,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(size * 0.2),
        border: Border.all(color: b.tileEdge, width: size > 40 ? 1.6 : 1),
        boxShadow: b.isBoard
            ? null
            : [
                // Papel: sombra deslocada, como uma etiqueta colada.
                BoxShadow(
                  color: b.onTile.withValues(alpha: 0.18),
                  offset: Offset(size * 0.05, size * 0.06),
                ),
              ],
      ),
      child: FittedBox(
        child: Padding(
          padding: EdgeInsets.all(size * 0.1),
          child: Text(
            glyph,
            style: brandHand(size: size * 0.8, color: ink).copyWith(
              // Giz deixa um leve brilho em volta do traço.
              shadows: b.isBoard ? [Shadow(color: ink.withValues(alpha: 0.45), blurRadius: 3)] : null,
            ),
          ),
        ),
      ),
    );
  }
}
