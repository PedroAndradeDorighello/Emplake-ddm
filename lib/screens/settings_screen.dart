import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/app_localizations.dart';
import '../providers/settings_provider.dart';
import '../theme/app_theme.dart';
import '../theme/brand.dart';
import '../widgets/account_button.dart';
import '../widgets/chalk_tile.dart';
import '../widgets/language_picker.dart';
import '../widgets/seed_color_wheel.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final s = ref.watch(settingsProvider);
    final n = ref.read(settingsProvider.notifier);
    final brightness = Theme.of(context).brightness;

    String presetName(ThemePreset p) => switch (p) {
          ThemePreset.systemSeed => l10n.presetChalk,
          ThemePreset.ocean => l10n.presetOcean,
          ThemePreset.ember => l10n.presetEmber,
          ThemePreset.forest => l10n.presetForest,
          ThemePreset.slate => l10n.presetSlate,
          ThemePreset.custom => l10n.presetCustom,
        };
    String fontName(AppFontFamily f) => switch (f) {
          AppFontFamily.roboto => l10n.fontRoboto,
          AppFontFamily.garamond => l10n.fontGaramond,
          AppFontFamily.helvetica => l10n.fontHelvetica,
          AppFontFamily.mono => l10n.fontMono,
          AppFontFamily.handwritten => l10n.fontHandwritten,
        };

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settingsTitle),
        actions: const [AccountButton()],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            children: [
              _Section(
                icon: Icons.translate_rounded,
                title: l10n.language,
                child: const Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: LanguagePickerButton(),
                ),
              ),
              _Section(
                icon: Icons.contrast_rounded,
                title: l10n.appearance,
                child: SegmentedButton<ThemeMode>(
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(
                      value: ThemeMode.light,
                      icon: const Icon(Icons.light_mode_rounded),
                      label: Text(l10n.themeLight),
                    ),
                    ButtonSegment(
                      value: ThemeMode.system,
                      icon: const Icon(Icons.brightness_auto_rounded),
                      label: Text(l10n.themeSystem),
                    ),
                    ButtonSegment(
                      value: ThemeMode.dark,
                      icon: const Icon(Icons.dark_mode_rounded),
                      label: Text(l10n.themeDark),
                    ),
                  ],
                  selected: {s.themeMode},
                  onSelectionChanged: (v) => n.setThemeMode(v.first),
                ),
              ),
              _Section(
                icon: Icons.palette_rounded,
                title: l10n.palette,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        for (final p in ThemePreset.values)
                          _PaletteCard(
                            label: presetName(p),
                            selected: s.preset == p,
                            custom: p == ThemePreset.custom,
                            scheme: schemeFor(p, s.seedColor, brightness),
                            preset: p,
                            onTap: () => p == ThemePreset.custom
                                ? n.setSeedColor(s.seedColor)
                                : n.setPreset(p),
                          ),
                      ],
                    ),
                    // A roda só aparece quando "Personalizar" está escolhido.
                    AnimatedSize(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeOutCubic,
                      child: s.preset != ThemePreset.custom
                          ? const SizedBox(width: double.infinity)
                          : Padding(
                              padding: const EdgeInsets.only(top: 16),
                              child: Column(
                                children: [
                                  Text(
                                    l10n.customColorHint,
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.bodySmall,
                                  ),
                                  const SizedBox(height: 12),
                                  SeedColorWheel(
                                    color: s.seedColor,
                                    onChanged: (c) => n.setSeedColor(c, persist: false),
                                    onChangeEnd: n.setSeedColor,
                                  ),
                                ],
                              ),
                            ),
                    ),
                  ],
                ),
              ),
              _Section(
                icon: Icons.font_download_rounded,
                title: l10n.fontFamily,
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    for (final f in AppFontFamily.values)
                      _FontCard(
                        label: fontName(f),
                        style: fontPreviewStyle(f),
                        selected: s.fontFamily == f,
                        onTap: () => n.setFontFamily(f),
                      ),
                  ],
                ),
              ),
              _Section(
                icon: Icons.format_size_rounded,
                title: '${l10n.fontSize}: ${s.fontSize.toStringAsFixed(0)}',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text('A', style: TextStyle(fontSize: 13)),
                        Expanded(
                          child: Slider(
                            min: 12,
                            max: 22,
                            divisions: 10,
                            value: s.fontSize,
                            label: s.fontSize.toStringAsFixed(0),
                            onChanged: n.setFontSize,
                          ),
                        ),
                        const Text('A', style: TextStyle(fontSize: 22)),
                      ],
                    ),
                    // Prévia ao vivo: o app inteiro já usa o tamanho escolhido.
                    Text(l10n.fontSizePreview, style: Theme.of(context).textTheme.bodyLarge),
                  ],
                ),
              ),
              _Section(
                icon: Icons.music_note_rounded,
                title: l10n.sound,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.soundEffects, style: Theme.of(context).textTheme.labelLarge),
                    Row(
                      children: [
                        IconButton.filledTonal(
                          tooltip: s.soundActive ? l10n.soundOff : l10n.soundOn,
                          onPressed: n.toggleSoundMute,
                          icon: Icon(s.soundIcon),
                        ),
                        Expanded(
                          child: Slider(
                            value: s.soundMuted ? 0 : s.soundVolume.clamp(0.0, 1.0),
                            onChanged: n.setSoundVolume,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(l10n.music, style: Theme.of(context).textTheme.labelLarge),
                    Row(
                      children: [
                        IconButton.filledTonal(
                          tooltip: s.musicOn ? l10n.musicOff : l10n.musicOn,
                          onPressed: n.toggleMusic,
                          icon: Icon(s.musicOn ? Icons.music_note_rounded : Icons.music_off_rounded),
                        ),
                        Expanded(
                          child: Slider(
                            value: s.musicOn ? s.musicVolume.clamp(0.0, 1.0) : 0,
                            onChanged: n.setMusicVolume,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Bloco das Configurações: título manuscrito com ícone e o conteúdo num card.
class _Section extends StatelessWidget {
  const _Section({required this.icon, required this.title, required this.child});

  final IconData icon;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final brand = BrandColors.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(icon, color: brand.onTile, size: 22),
                const SizedBox(width: 10),
                Expanded(child: Text(title, style: brandHand(size: 24, color: brand.onTile))),
              ],
            ),
            const SizedBox(height: 10),
            child,
          ],
        ),
      ),
    );
  }
}

/// Miniatura de uma paleta: um pedaço de lousa/papel com "5 − 4 = 1".
class _PaletteCard extends StatelessWidget {
  const _PaletteCard({
    required this.label,
    required this.selected,
    required this.custom,
    required this.scheme,
    required this.preset,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool custom;
  final ColorScheme scheme;
  final ThemePreset preset;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final brand = brandFor(preset, scheme);
    final current = Theme.of(context).colorScheme;
    final ink = brand.chalkWhite;
    Widget op(String g) => Text(g, style: brandHand(size: 18, color: ink));
    return Semantics(
      selected: selected,
      button: true,
      label: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: 132,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected ? current.primary : current.outlineVariant,
              width: selected ? 3 : 1,
            ),
          ),
          child: Column(
            children: [
              Container(
                height: 70,
                decoration: BoxDecoration(
                  color: brand.board,
                  borderRadius: BorderRadius.circular(12),
                  border: Border(top: BorderSide(color: brand.frame, width: 10)),
                ),
                alignment: Alignment.center,
                child: custom && !selected
                    ? Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: SweepGradient(colors: [
                            Colors.red, Colors.yellow, Colors.green, Colors.cyan,
                            Colors.blue, Colors.purple, Colors.red,
                          ]),
                        ),
                      )
                    : Directionality(
                        textDirection: TextDirection.ltr,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ChalkTile(glyph: '5', size: 22, brand: brand),
                            op('−'),
                            ChalkTile(glyph: '4', size: 22, brand: brand),
                            Text('=', style: brandHand(size: 18, color: brand.chalkYellow)),
                            ChalkTile(glyph: '1', size: 22, brand: brand, accent: true),
                          ],
                        ),
                      ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (selected) ...[
                      Icon(Icons.check_circle_rounded, size: 16, color: current.primary),
                      const SizedBox(width: 4),
                    ],
                    Flexible(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontWeight: selected ? FontWeight.w700 : FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Cartão de fonte com prévia "Aa 1+2=3" escrita na própria fonte.
class _FontCard extends StatelessWidget {
  const _FontCard({
    required this.label,
    required this.style,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final TextStyle style;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      selected: selected,
      button: true,
      label: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: 112,
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          decoration: BoxDecoration(
            color: selected ? scheme.primaryContainer : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? scheme.primary : scheme.outlineVariant,
              width: selected ? 3 : 1,
            ),
          ),
          child: Column(
            children: [
              Text('Aa', style: style.copyWith(fontSize: 28, color: scheme.onSurface, height: 1.1)),
              Text('1+2=3', style: style.copyWith(fontSize: 15, color: scheme.onSurfaceVariant)),
              const SizedBox(height: 4),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
