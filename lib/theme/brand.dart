import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Identidade "Lousa e giz".
/// - Escuro: lousa verde com moldura de madeira e giz colorido.
/// - Claro: papel quadriculado, tinta azul de caneta e margem vermelha.
/// Cada paleta (Lousa, Mar, Brasa…) troca as cores, mas mantém o desenho.
@immutable
class BrandColors extends ThemeExtension<BrandColors> {
  const BrandColors({
    required this.board,
    required this.gridLine,
    required this.marginLine,
    required this.frame,
    required this.onFrame,
    required this.tile,
    required this.onTile,
    required this.tileEdge,
    required this.chalkWhite,
    required this.chalkYellow,
    required this.chalkPink,
    required this.chalkBlue,
    required this.chalkGreen,
    required this.isBoard,
  });

  /// Cor de fundo da página (lousa ou papel).
  final Color board;

  /// Linhas do quadriculado (papel) ou manchas de giz (lousa).
  final Color gridLine;

  /// Margem vermelha do caderno.
  final Color marginLine;

  /// Moldura: AppBar e barra de navegação (madeira / capa do caderno).
  final Color frame;
  final Color onFrame;

  /// Peça de dígito: plaquinha de giz (escuro) ou etiqueta de papel (claro).
  final Color tile;
  final Color onTile;
  final Color tileEdge;

  /// Gizes coloridos (no claro viram lápis de cor).
  final Color chalkWhite;
  final Color chalkYellow;
  final Color chalkPink;
  final Color chalkBlue;
  final Color chalkGreen;

  /// true no tema escuro (lousa), false no claro (papel).
  final bool isBoard;

  static BrandColors of(BuildContext context) =>
      Theme.of(context).extension<BrandColors>() ??
      BrandColors.derive(Theme.of(context).colorScheme);

  /// Lousa verde clássica (paleta padrão do app).
  static const chalkboardDark = BrandColors(
    board: Color(0xFF1F3B33),
    gridLine: Color(0x14FFFFFF),
    marginLine: Color(0x00000000),
    frame: Color(0xFF6B4A2E),
    onFrame: Color(0xFFF6EBD9),
    tile: Color(0xFF29493F),
    onTile: Color(0xFFF4F1E6),
    tileEdge: Color(0x66F4F1E6),
    chalkWhite: Color(0xFFF4F1E6),
    chalkYellow: Color(0xFFF3D36B),
    chalkPink: Color(0xFFF09AAE),
    chalkBlue: Color(0xFF8CC4EE),
    chalkGreen: Color(0xFFA6DBA0),
    isBoard: true,
  );

  /// Caderno quadriculado (paleta padrão, tema claro).
  static const notebookLight = BrandColors(
    board: Color(0xFFFBFAF4),
    gridLine: Color(0xFFDCE6F2),
    marginLine: Color(0x66D9534F),
    frame: Color(0xFF24478F),
    onFrame: Color(0xFFFFFFFF),
    tile: Color(0xFFFFFFFF),
    onTile: Color(0xFF1C3D80),
    tileEdge: Color(0xFF9DB4DA),
    chalkWhite: Color(0xFF1C3D80),
    chalkYellow: Color(0xFFFFE59A),
    chalkPink: Color(0xFFFFC9D3),
    chalkBlue: Color(0xFFCFE3FA),
    chalkGreen: Color(0xFFD3EFCF),
    isBoard: false,
  );

  /// Outras paletas: mesmo desenho, cores vindas do esquema gerado.
  factory BrandColors.derive(ColorScheme s) {
    final dark = s.brightness == Brightness.dark;
    Color mix(Color a, Color b, double t) => Color.lerp(a, b, t)!;
    return BrandColors(
      board: dark ? mix(s.surface, s.primary, 0.10) : mix(const Color(0xFFFCFBF7), s.primary, 0.03),
      gridLine: dark ? Colors.white.withValues(alpha: 0.06) : s.primary.withValues(alpha: 0.13),
      marginLine: dark ? Colors.transparent : const Color(0x66D9534F),
      frame: dark ? mix(s.surface, s.primary, 0.35) : s.primary,
      onFrame: dark ? s.onSurface : s.onPrimary,
      tile: dark ? mix(s.surface, s.primary, 0.22) : Colors.white,
      onTile: dark ? s.onSurface : mix(s.primary, Colors.black, 0.25),
      tileEdge: dark ? s.onSurface.withValues(alpha: 0.4) : s.primary.withValues(alpha: 0.45),
      chalkWhite: dark ? s.onSurface : mix(s.primary, Colors.black, 0.25),
      chalkYellow: dark ? const Color(0xFFF3D36B) : const Color(0xFFFFE59A),
      chalkPink: dark ? const Color(0xFFF09AAE) : const Color(0xFFFFC9D3),
      chalkBlue: dark ? const Color(0xFF8CC4EE) : const Color(0xFFCFE3FA),
      chalkGreen: dark ? const Color(0xFFA6DBA0) : const Color(0xFFD3EFCF),
      isBoard: dark,
    );
  }

  /// Texto escrito sobre um giz colorido (o giz claro precisa de tinta escura).
  Color inkOn(Color chalk) =>
      ThemeData.estimateBrightnessForColor(chalk) == Brightness.dark ? Colors.white : const Color(0xFF1D2B27);

  @override
  BrandColors copyWith() => this;

  @override
  BrandColors lerp(ThemeExtension<BrandColors>? other, double t) {
    if (other is! BrandColors) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return BrandColors(
      board: l(board, other.board),
      gridLine: l(gridLine, other.gridLine),
      marginLine: l(marginLine, other.marginLine),
      frame: l(frame, other.frame),
      onFrame: l(onFrame, other.onFrame),
      tile: l(tile, other.tile),
      onTile: l(onTile, other.onTile),
      tileEdge: l(tileEdge, other.tileEdge),
      chalkWhite: l(chalkWhite, other.chalkWhite),
      chalkYellow: l(chalkYellow, other.chalkYellow),
      chalkPink: l(chalkPink, other.chalkPink),
      chalkBlue: l(chalkBlue, other.chalkBlue),
      chalkGreen: l(chalkGreen, other.chalkGreen),
      isBoard: t < 0.5 ? isBoard : other.isBoard,
    );
  }
}

/// Letra de giz/caneta (Kalam: dígitos bem distintos, o 9 não parece "q") usada nos títulos, dígitos e sinais (identidade fixa,
/// independente da fonte escolhida para o texto corrido).
TextStyle brandHand({double? size, Color? color, FontWeight weight = FontWeight.w700}) =>
    GoogleFonts.kalam(fontSize: size, color: color, fontWeight: weight, height: 1.15);

/// Fundo da página: quadriculado com margem (claro) ou lousa com pó de giz (escuro).
class BrandBackground extends StatelessWidget {
  const BrandBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final brand = BrandColors.of(context);
    return CustomPaint(
      painter: _BoardPainter(brand),
      child: child,
    );
  }
}

class _BoardPainter extends CustomPainter {
  _BoardPainter(this.brand);

  final BrandColors brand;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = brand.board);
    if (brand.isBoard) {
      // Pó de giz: manchas largas e suaves, sempre nas mesmas posições.
      final smudge = Paint()
        ..color = brand.gridLine
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 60);
      const spots = [
        Offset(0.18, 0.22), Offset(0.72, 0.15), Offset(0.45, 0.55),
        Offset(0.85, 0.7), Offset(0.15, 0.82),
      ];
      for (var i = 0; i < spots.length; i++) {
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(spots[i].dx * size.width, spots[i].dy * size.height),
            width: 260 + 40.0 * i,
            height: 90 + 10.0 * i,
          ),
          smudge,
        );
      }
      return;
    }
    // Papel quadriculado de 24 px com margem vermelha à esquerda.
    final grid = Paint()
      ..color = brand.gridLine
      ..strokeWidth = 1;
    const step = 24.0;
    for (var x = step; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (var y = step; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }
    if (size.width > 480) {
      canvas.drawLine(
        const Offset(48, 0),
        Offset(48, size.height),
        Paint()
          ..color = brand.marginLine
          ..strokeWidth = 1.5,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _BoardPainter old) => old.brand != brand;
}
