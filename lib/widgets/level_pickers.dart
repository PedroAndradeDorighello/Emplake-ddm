import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/app_localizations.dart';
import '../models/difficulty.dart';
import '../models/game_mode.dart';
import '../models/number_level.dart';
import '../providers/game_provider.dart';
import '../services/complexity.dart';
import '../theme/brand.dart';

String toolsName(AppLocalizations l10n, Difficulty d) => switch (d) {
      Difficulty.easy => l10n.easy,
      Difficulty.intermediate => l10n.intermediate,
      Difficulty.advanced => l10n.advanced,
      Difficulty.hard => l10n.hard,
    };

String numberLevelName(AppLocalizations l10n, NumberLevel l) => switch (l) {
      NumberLevel.any => l10n.numberAny,
      NumberLevel.easy => l10n.numberEasy,
      NumberLevel.intermediate => l10n.numberIntermediate,
      NumberLevel.hard => l10n.numberHard,
      NumberLevel.veryHard => l10n.numberVeryHard,
      NumberLevel.hardest => l10n.numberHardest,
    };

/// Os dois níveis lado a lado: Ferramentas (sinais) e Número (dificuldade).
class LevelPickers extends ConsumerWidget {
  const LevelPickers({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final game = ref.watch(gameProvider);
    final mode = game.mode.mode;
    // Diário: ferramentas e número fixos. Número escolhido: o jogador digita.
    final showTools = mode.choosesDifficulty;
    final showNumber = mode != GameMode.daily && mode != GameMode.chosen;
    if (!showTools && !showNumber) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          if (showTools)
            Expanded(
              child: _PickerPill(
                icon: Icons.construction_rounded,
                label: l10n.toolsLevel,
                value: toolsName(l10n, game.puzzle.difficulty),
                onTap: () => _showToolsSheet(context, ref),
              ),
            ),
          if (showTools && showNumber) const SizedBox(width: 10),
          if (showNumber)
            Expanded(
              child: _PickerPill(
                icon: game.numberLevel.icon,
                iconColor: game.numberLevel.color,
                label: l10n.numberLevelTitle,
                value: numberLevelName(l10n, game.numberLevel),
                onTap: () => _showNumberSheet(context, ref),
              ),
            ),
        ],
      ),
    );
  }
}

class _PickerPill extends StatelessWidget {
  const _PickerPill({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
    this.iconColor,
  });

  final IconData icon;
  final Color? iconColor;
  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final brand = BrandColors.of(context);
    final theme = Theme.of(context);
    return Semantics(
      button: true,
      label: '$label: $value',
      child: Material(
        color: brand.tile.withValues(alpha: 0.85),
        shape: StadiumBorder(side: BorderSide(color: brand.tileEdge)),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 6, 8, 6),
            child: Row(
              children: [
                Icon(icon, size: 22, color: iconColor ?? brand.onTile),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(label, style: theme.textTheme.labelSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                      Text(
                        value,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.expand_more_rounded),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> _showToolsSheet(BuildContext context, WidgetRef ref) {
  final l10n = AppLocalizations.of(context);
  final current = ref.read(gameProvider).puzzle.difficulty;
  return _levelSheet(
    context,
    title: l10n.toolsLevel,
    subtitle: l10n.toolsLevelHelp,
    children: [
      for (final d in Difficulty.values)
        _SheetOption(
          selected: d == current,
          leading: const Icon(Icons.construction_rounded),
          title: toolsName(l10n, d),
          // Os próprios sinais, sem tradução: mostram o que muda de um nível a outro.
          subtitle: d.operators.where((o) => o != '=').join('  '),
          onTap: () => ref.read(gameProvider.notifier).setDifficulty(d),
        ),
    ],
  );
}

Future<void> _showNumberSheet(BuildContext context, WidgetRef ref) {
  final l10n = AppLocalizations.of(context);
  final game = ref.read(gameProvider);
  final tools = game.puzzle.difficulty;
  return _levelSheet(
    context,
    title: l10n.numberLevelTitle,
    subtitle: l10n.numberLevelHelp,
    children: [
      for (final level in NumberLevel.values)
        Builder(builder: (context) {
          final count = game.mode.mode == GameMode.best ? bestPoolSize(level) : poolSize(tools, level);
          final range = level.range;
          final desc = [
            if (level == NumberLevel.any) l10n.anyDesc,
            if (range != null) l10n.complexityRange(range.$1, range.$2),
            if (level == NumberLevel.hardest) l10n.hardestDesc,
            if (level.bonus > 0) l10n.numberBonus(level.bonus),
            count == 0 ? l10n.noneForTools : l10n.numbersCount(count),
          ].join(' · ');
          return _SheetOption(
            selected: level == game.numberLevel,
            enabled: count > 0,
            leading: Icon(level.icon, color: count > 0 ? level.color : null),
            title: numberLevelName(l10n, level),
            subtitle: desc,
            onTap: () => ref.read(gameProvider.notifier).setNumberLevel(level),
          );
        }),
    ],
  );
}

Future<void> _levelSheet(
  BuildContext context, {
  required String title,
  required String subtitle,
  required List<Widget> children,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    constraints: const BoxConstraints(maxWidth: 640),
    builder: (ctx) => SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: brandHand(size: 28, color: Theme.of(ctx).colorScheme.onSurface)),
            Text(subtitle),
            const SizedBox(height: 10),
            ...children,
          ],
        ),
      ),
    ),
  );
}

class _SheetOption extends StatelessWidget {
  const _SheetOption({
    required this.selected,
    required this.leading,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.enabled = true,
  });

  final bool selected;
  final bool enabled;
  final Widget leading;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final brand = BrandColors.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: selected ? scheme.primary : brand.tileEdge, width: selected ? 2.5 : 1),
      ),
      child: ListTile(
        enabled: enabled,
        leading: leading,
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(subtitle),
        trailing: selected ? Icon(Icons.check_circle_rounded, color: scheme.primary) : null,
        onTap: enabled
            ? () {
                Navigator.of(context).pop();
                onTap();
              }
            : null,
      ),
    );
  }
}

/// Selo com a dificuldade do número em jogo (ex.: "Difícil · complexidade 13").
class NumberDifficultyBadge extends StatelessWidget {
  const NumberDifficultyBadge({super.key, required this.number});

  final int number;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final level = NumberLevel.of(number);
    final complexity = complexityOf(number);
    final text = complexity == null
        ? numberLevelName(l10n, level)
        : '${numberLevelName(l10n, level)} · ${l10n.complexityValue(complexity)}';
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      child: Container(
        key: ValueKey(number),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: level.color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: level.color, width: 1.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(level.icon, size: 18, color: level.color),
            const SizedBox(width: 6),
            Text(text, style: TextStyle(fontWeight: FontWeight.w700, color: level.color)),
          ],
        ),
      ),
    );
  }
}
