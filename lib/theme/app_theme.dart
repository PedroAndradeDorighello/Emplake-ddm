import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../providers/settings_provider.dart';
import 'brand.dart';

/// Escurece o esquema conforme o brilho da semente. 1 mantém as cores.
ColorScheme applySeedLuminosity(ColorScheme scheme, double value) {
  if (value >= 0.99) return scheme;
  final t = value.clamp(0.0, 1.0);
  Color shade(Color color) => Color.lerp(Colors.black, color, t)!;
  Color ink(Color color) => Color.lerp(Colors.white, color, t)!;
  return scheme.copyWith(
    primary: shade(scheme.primary),
    onPrimary: ink(scheme.onPrimary),
    secondary: shade(scheme.secondary),
    onSecondary: ink(scheme.onSecondary),
    tertiary: shade(scheme.tertiary),
    primaryContainer: shade(scheme.primaryContainer),
    secondaryContainer: shade(scheme.secondaryContainer),
    surface: shade(scheme.surface),
    onSurface: ink(scheme.onSurface),
    onSurfaceVariant: ink(scheme.onSurfaceVariant),
    surfaceContainerLow: shade(scheme.surfaceContainerLow),
    surfaceContainerHighest: shade(scheme.surfaceContainerHighest),
  );
}

/// Paleta "Lousa" feita à mão: giz amarelo sobre lousa verde (escuro) e
/// tinta azul sobre papel (claro).
ColorScheme chalkScheme(Brightness brightness) {
  if (brightness == Brightness.dark) {
    final base = ColorScheme.fromSeed(seedColor: const Color(0xFF3A7D5C), brightness: brightness);
    return base.copyWith(
      // Giz branco nos botões principais; o amarelo fica para destaques
      // (sinal de =, dicas, resultado).
      primary: const Color(0xFFF4F1E6),
      onPrimary: const Color(0xFF1F3B33),
      primaryContainer: const Color(0xFF365F51),
      onPrimaryContainer: const Color(0xFFF4F1E6),
      secondary: const Color(0xFF8CC4EE),
      onSecondary: const Color(0xFF10324A),
      secondaryContainer: const Color(0xFF2D5560),
      onSecondaryContainer: const Color(0xFFE3F1FB),
      tertiary: const Color(0xFFF09AAE),
      onTertiary: const Color(0xFF4A1623),
      tertiaryContainer: const Color(0xFF5A3A45),
      onTertiaryContainer: const Color(0xFFFFE3EA),
      surface: const Color(0xFF1F3B33),
      onSurface: const Color(0xFFF4F1E6),
      onSurfaceVariant: const Color(0xFFCFD8D0),
      surfaceContainerLowest: const Color(0xFF18302A),
      surfaceContainerLow: const Color(0xFF223F37),
      surfaceContainer: const Color(0xFF27463D),
      surfaceContainerHigh: const Color(0xFF2C4D43),
      surfaceContainerHighest: const Color(0xFF33564B),
      outline: const Color(0xFF8FA79C),
      outlineVariant: const Color(0xFF4C6B60),
    );
  }
  final base = ColorScheme.fromSeed(seedColor: const Color(0xFF24478F), brightness: brightness);
  return base.copyWith(
    primary: const Color(0xFF24478F),
    onPrimary: Colors.white,
    primaryContainer: const Color(0xFFDCE6F7),
    onPrimaryContainer: const Color(0xFF13306B),
    secondary: const Color(0xFF2E7D5B),
    secondaryContainer: const Color(0xFFD3EFCF),
    onSecondaryContainer: const Color(0xFF173F2D),
    tertiary: const Color(0xFFC0392B),
    onTertiary: Colors.white,
    tertiaryContainer: const Color(0xFFFFE0D8),
    onTertiaryContainer: const Color(0xFF5C1A12),
    surface: const Color(0xFFFBFAF4),
    onSurface: const Color(0xFF1D2433),
    surfaceContainerLowest: Colors.white,
    surfaceContainerLow: const Color(0xFFF7F6EF),
    surfaceContainer: const Color(0xFFF1F0E8),
    surfaceContainerHigh: const Color(0xFFEBEAE2),
    surfaceContainerHighest: const Color(0xFFE4E3DB),
  );
}

/// Esquema de cores de uma paleta (também usado nas miniaturas das Configurações).
ColorScheme schemeFor(ThemePreset preset, Color customSeed, Brightness brightness) {
  if (preset == ThemePreset.systemSeed) return chalkScheme(brightness);
  if (preset == ThemePreset.custom) {
    final hsv = HSVColor.fromColor(customSeed);
    final scheme = ColorScheme.fromSeed(
      seedColor: hsv.withValue(1).toColor(),
      brightness: brightness,
      // "Fidelity" mantém a cor escolhida reconhecível nos botões.
      dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
    );
    return applySeedLuminosity(scheme, hsv.value);
  }
  return ColorScheme.fromSeed(seedColor: presetSeed(preset), brightness: brightness);
}

Color presetSeed(ThemePreset p) => switch (p) {
      ThemePreset.ocean => const Color(0xFF0D7377),
      ThemePreset.ember => const Color(0xFFB85C38),
      ThemePreset.forest => const Color(0xFF2D6A4F),
      ThemePreset.slate => const Color(0xFF4A5568),
      ThemePreset.systemSeed => const Color(0xFF2F5D50),
      ThemePreset.custom => const Color(0xFF2F5D50),
    };

BrandColors brandFor(ThemePreset preset, ColorScheme scheme) {
  if (preset == ThemePreset.systemSeed) {
    return scheme.brightness == Brightness.dark ? BrandColors.chalkboardDark : BrandColors.notebookLight;
  }
  return BrandColors.derive(scheme);
}

TextTheme fontTheme(AppFontFamily f, TextTheme base) => switch (f) {
      AppFontFamily.roboto => GoogleFonts.robotoTextTheme(base),
      AppFontFamily.garamond => GoogleFonts.ebGaramondTextTheme(base),
      AppFontFamily.helvetica => GoogleFonts.openSansTextTheme(base),
      AppFontFamily.mono => GoogleFonts.courierPrimeTextTheme(base),
      AppFontFamily.handwritten => GoogleFonts.kalamTextTheme(base),
    };

TextStyle fontPreviewStyle(AppFontFamily f) => switch (f) {
      AppFontFamily.roboto => GoogleFonts.roboto(),
      AppFontFamily.garamond => GoogleFonts.ebGaramond(),
      AppFontFamily.helvetica => GoogleFonts.openSans(),
      AppFontFamily.mono => GoogleFonts.courierPrime(),
      AppFontFamily.handwritten => GoogleFonts.kalam(),
    };

ThemeData buildTheme(SettingsState s, Brightness brightness) {
  final scheme = schemeFor(s.preset, s.seedColor, brightness);
  final brand = brandFor(s.preset, scheme);

  final base = brightness == Brightness.dark
      ? ThemeData.dark(useMaterial3: true)
      : ThemeData.light(useMaterial3: true);
  final textTheme = fontTheme(s.fontFamily, base.textTheme).apply(
    bodyColor: scheme.onSurface,
    displayColor: scheme.onSurface,
  );
  // Peças com borda de giz/caneta: a mesma linha fina em cards e chips.
  final chalkEdge = BorderSide(color: brand.tileEdge, width: 1);

  return base.copyWith(
    colorScheme: scheme,
    textTheme: textTheme,
    extensions: [brand],
    // O fundo (lousa ou papel) é pintado por BrandBackground atrás de tudo.
    scaffoldBackgroundColor: Colors.transparent,
    canvasColor: scheme.surface,
    appBarTheme: AppBarTheme(
      backgroundColor: brand.frame,
      foregroundColor: brand.onFrame,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: brandHand(size: 30, color: brand.onFrame),
    ),
    cardTheme: CardThemeData(
      color: brand.tile.withValues(alpha: brand.isBoard ? 0.88 : 0.94),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18), side: chalkEdge),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: brand.isBoard ? scheme.surfaceContainerHigh : scheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22), side: chalkEdge),
      titleTextStyle: brandHand(size: 26, color: scheme.onSurface),
    ),
    chipTheme: base.chipTheme.copyWith(
      shape: StadiumBorder(side: chalkEdge),
      selectedColor: scheme.primaryContainer,
      backgroundColor: brand.tile.withValues(alpha: 0.7),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        shape: const StadiumBorder(),
        textStyle: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: const StadiumBorder(),
        side: BorderSide(color: scheme.outline),
        backgroundColor: brand.tile.withValues(alpha: 0.6),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: brand.frame,
      contentTextStyle: TextStyle(color: brand.onFrame),
    ),
  );
}
