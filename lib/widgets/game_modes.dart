import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../l10n/app_localizations.dart';
import '../models/game_mode.dart';
import '../providers/auth_provider.dart';
import '../providers/game_provider.dart';
import '../services/complexity.dart';
import '../services/daily_service.dart';
import '../theme/brand.dart';
import 'custom_loader.dart';

String modeName(AppLocalizations l10n, GameMode m) => switch (m) {
  GameMode.classic => l10n.modeClassic,
  GameMode.daily => l10n.modeDaily,
  GameMode.timeAttack => l10n.modeTimeAttack,
  GameMode.zen => l10n.modeZen,
  GameMode.chosen => l10n.modeChosen,
  GameMode.streak => l10n.modeStreak,
  GameMode.best => l10n.modeBest,
};

String modeDescription(AppLocalizations l10n, GameMode m) => switch (m) {
  GameMode.classic => l10n.modeClassicDesc,
  GameMode.daily => l10n.modeDailyDesc,
  GameMode.timeAttack => l10n.modeTimeAttackDesc,
  GameMode.zen => l10n.modeZenDesc,
  GameMode.chosen => l10n.modeChosenDesc,
  GameMode.streak => l10n.modeStreakDesc,
  GameMode.best => l10n.modeBestDesc,
};

/// Botão "▾ Modo" no topo do jogo.
class ModeButton extends ConsumerWidget {
  const ModeButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final mode = ref.watch(gameProvider.select((g) => g.mode.mode));
    final brand = BrandColors.of(context);
    return ActionChip(
      avatar: Icon(mode.icon, size: 20, color: brand.onTile),
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            modeName(l10n, mode),
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          const Icon(Icons.expand_more_rounded, size: 20),
        ],
      ),
      tooltip: l10n.modeTitle,
      onPressed: () => showModeSheet(context, ref),
    );
  }
}

/// Lista de modos em cartões, com ícone e descrição curta.
Future<void> showModeSheet(BuildContext context, WidgetRef ref) {
  final l10n = AppLocalizations.of(context);
  final current = ref.read(gameProvider).mode.mode;
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    constraints: const BoxConstraints(maxWidth: 640),
    builder: (ctx) {
      final brand = BrandColors.of(ctx);
      final scheme = Theme.of(ctx).colorScheme;
      return SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.modeTitle,
                style: brandHand(size: 28, color: scheme.onSurface),
              ),
              const SizedBox(height: 8),
              for (final m in GameMode.values)
                Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: m == current ? scheme.primary : brand.tileEdge,
                      width: m == current ? 2.5 : 1,
                    ),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    leading: CircleAvatar(
                      backgroundColor: m == GameMode.daily
                          ? brand.chalkYellow
                          : brand.chalkBlue,
                      foregroundColor: brand.inkOn(
                        m == GameMode.daily
                            ? brand.chalkYellow
                            : brand.chalkBlue,
                      ),
                      child: Icon(m.icon),
                    ),
                    title: Text(
                      modeName(l10n, m),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(modeDescription(l10n, m)),
                    trailing: m == current
                        ? Icon(
                            Icons.check_circle_rounded,
                            color: scheme.primary,
                          )
                        : null,
                    onTap: () {
                      Navigator.of(ctx).pop();
                      ref.read(gameProvider.notifier).setMode(m);
                    },
                  ),
                ),
            ],
          ),
        ),
      );
    },
  );
}

String _dayLabel(BuildContext context, String day) {
  final date = DateTime.utc(
    int.parse(day.substring(0, 4)),
    int.parse(day.substring(4, 6)),
    int.parse(day.substring(6)),
  );
  try {
    return DateFormat.MMMd(Localizations.localeOf(context).toLanguageTag())
        .format(date);
  } catch (_) {
    return '${date.day}/${date.month}';
  }
}

/// Faixa abaixo dos níveis com o estado do modo (tempo, sequência…).
class ModeBanner extends StatelessWidget {
  const ModeBanner({super.key, required this.game});

  final GameViewState game;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final brand = BrandColors.of(context);
    final m = game.mode;
    final Widget? content = switch (m.mode) {
      GameMode.classic => null,
      GameMode.zen => Text(l10n.zenLabel),
      GameMode.chosen => null,
      GameMode.streak => Row(
        children: [
          Icon(
            Icons.local_fire_department_rounded,
            color: m.streak > 0 ? Colors.deepOrange : null,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              l10n.streakLabel(m.streak, streakMultiplier(m.streak)),
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          Text(l10n.streakBest(m.bestStreak)),
        ],
      ),
      GameMode.best => _BestBanner(game: game),
      GameMode.timeAttack => Row(
        children: [
          Icon(
            Icons.timer_rounded,
            color: m.timeLeft <= 15 ? Colors.redAccent : null,
          ),
          const SizedBox(width: 6),
          // Relógio grande, em letra de giz; fica vermelho nos últimos 15 s.
          Text(
            formatSeconds(m.timeLeft),
            style: brandHand(
              size: 30,
              color: m.timeLeft <= 15 ? Colors.redAccent : brand.onTile,
            ),
          ),
          const Spacer(),
          Text(
            l10n.runSolved(m.runSolved),
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(width: 12),
          Text(l10n.bestRun(m.bestRun)),
        ],
      ),
      GameMode.daily => Row(
        children: [
          Icon(Icons.today_rounded, color: brand.onTile),
          const SizedBox(width: 6),
          Expanded(
            child: Text(l10n.dailyLabel(_dayLabel(context, m.dailyDay!))),
          ),
          Text(
            l10n.dailyTimer(
              formatSeconds(
                m.dailyResult ??
                    m.dailyElapsed + game.hintLevel * kDailyHintPenalty,
              ),
            ),
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    };
    if (content == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      child: Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: content,
        ),
      ),
    );
  }
}

/// Melhor solução: meta (complexidade mínima), a sua ao vivo e o custo dos sinais.
class _BestBanner extends StatelessWidget {
  const _BestBanner({required this.game});

  final GameViewState game;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final brand = BrandColors.of(context);
    final target = optimalComplexity(game.puzzle.number);
    final expr = game.puzzle.displayExpression;
    final yours = expressionComplexity(expr);
    final reached = target != null && expr.contains('=') && yours <= target;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.workspace_premium_rounded, color: brand.onTile),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                target == null ? '—' : l10n.bestTarget(target),
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
            // Complexidade da fórmula sendo montada, atualizada a cada sinal.
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: brandHand(
                size: 22,
                color: reached ? Colors.green.shade600 : brand.onTile,
              ),
              child: Text(l10n.bestCurrent(yours)),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          '${l10n.costLabel}: + − 1 · × ÷ 2 · ** ! √ ∛ ( ) 3',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

/// Fim do contra o relógio: quantos resolveu e recorde.
class RunResultCard extends ConsumerWidget {
  const RunResultCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final m = ref.watch(gameProvider.select((g) => g.mode));
    final n = ref.read(gameProvider.notifier);
    return _ResultCard(
      icon: Icons.timer_off_rounded,
      title: l10n.timeUp,
      body: '${l10n.timeAttackResult(m.runSolved)}\n${l10n.bestRun(m.bestRun)}',
      actions: [
        OutlinedButton(
          onPressed: () => n.setMode(GameMode.classic),
          child: Text(l10n.backToClassic),
        ),
        FilledButton.icon(
          onPressed: n.restartRun,
          icon: const Icon(Icons.replay_rounded),
          label: Text(l10n.playAgain),
        ),
      ],
    );
  }
}

/// Desafio diário concluído: tempo e ranking do dia.
class DailyDoneCard extends ConsumerWidget {
  const DailyDoneCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final m = ref.watch(gameProvider.select((g) => g.mode));
    final n = ref.read(gameProvider.notifier);
    return _ResultCard(
      icon: Icons.emoji_events_rounded,
      title: l10n.dailyDoneTitle,
      body: l10n.dailyDoneBody(formatSeconds(m.dailyResult ?? 0)),
      extra: DailyRanking(day: m.dailyDay!),
      actions: [
        FilledButton(
          onPressed: () => n.setMode(GameMode.classic),
          child: Text(l10n.backToClassic),
        ),
      ],
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({
    required this.icon,
    required this.title,
    required this.body,
    required this.actions,
    this.extra,
  });

  final IconData icon;
  final String title;
  final String body;
  final List<Widget> actions;
  final Widget? extra;

  @override
  Widget build(BuildContext context) {
    final brand = BrandColors.of(context);
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 40, color: brand.onTile),
            const SizedBox(height: 4),
            Text(
              title,
              style: brandHand(size: 30, color: brand.onTile),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(body, textAlign: TextAlign.center),
            if (extra != null) ...[const SizedBox(height: 12), extra!],
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: actions,
            ),
          ],
        ),
      ),
    );
  }
}

/// Top 10 do dia, lido do Firestore com FutureBuilder.
class DailyRanking extends ConsumerStatefulWidget {
  const DailyRanking({super.key, required this.day});

  final String day;

  @override
  ConsumerState<DailyRanking> createState() => _DailyRankingState();
}

class _DailyRankingState extends ConsumerState<DailyRanking> {
  late Future<List<DailyEntry>> _future;

  @override
  void initState() {
    super.initState();
    // Pequena espera: dá tempo do próprio resultado chegar ao servidor.
    _future = Future.delayed(
      const Duration(milliseconds: 800),
      () => ref.read(dailyServiceProvider).leaderboard(widget.day),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isGuest = ref.watch(authProvider.select((a) => a.isGuest));
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.dailyRanking, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 6),
        FutureBuilder<List<DailyEntry>>(
          future: _future,
          builder: (context, snap) {
            if (snap.connectionState != ConnectionState.done) {
              return const SizedBox(height: 90, child: ForgeLoader());
            }
            if (snap.hasError)
              return Text(
                l10n.rankingError,
                style: TextStyle(color: scheme.error),
              );
            final entries = snap.data ?? const [];
            if (entries.isEmpty) return Text(l10n.dailyEmpty);
            return Column(
              children: [
                for (var i = 0; i < entries.length; i++)
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      radius: 14,
                      backgroundColor: i < 3
                          ? [
                              Colors.amber,
                              Colors.blueGrey.shade200,
                              Colors.brown.shade300,
                            ][i]
                          : scheme.surfaceContainerHighest,
                      child: Text(
                        '${i + 1}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    title: Text(
                      entries[i].isMe
                          ? '${entries[i].name} (${l10n.dailyYou})'
                          : entries[i].name,
                      style: TextStyle(
                        fontWeight: entries[i].isMe
                            ? FontWeight.w800
                            : FontWeight.w500,
                      ),
                    ),
                    trailing: Text(
                      formatSeconds(entries[i].seconds),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
              ],
            );
          },
        ),
        if (isGuest)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              l10n.dailyGuest,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
      ],
    );
  }
}

/// Pede o número (1000–9999) e valida no nível atual.
Future<void> showChosenDialog(BuildContext context, WidgetRef ref) async {
  final l10n = AppLocalizations.of(context);
  final controller = TextEditingController();
  String? error;
  final notifier = ref.read(gameProvider.notifier);
  final played = await showDialog<bool>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) {
        void submit() {
          final n = int.tryParse(controller.text) ?? 0;
          final result = notifier.playChosen(n);
          if (result == ChosenResult.ok) {
            Navigator.of(ctx).pop(true);
            return;
          }
          setState(
            () => error = result == ChosenResult.outOfRange
                ? l10n.chosenInvalid
                : l10n.chosenUnsolvable,
          );
        }

        return AlertDialog(
          title: Text(l10n.chosenTitle),
          content: TextField(
            controller: controller,
            autofocus: true,
            keyboardType: TextInputType.number,
            maxLength: 4,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            textAlign: TextAlign.center,
            style: brandHand(size: 40),
            decoration: InputDecoration(
              hintText: '1234',
              helperText: l10n.chosenField,
              errorText: error,
              errorMaxLines: 3,
            ),
            onSubmitted: (_) => submit(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(l10n.cancel),
            ),
            FilledButton(onPressed: submit, child: Text(l10n.chosenPlay)),
          ],
        );
      },
    ),
  );
  controller.dispose();
  if (played != true) notifier.cancelPick();
}
