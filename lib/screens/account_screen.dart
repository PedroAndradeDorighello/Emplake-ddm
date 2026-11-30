import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/game_provider.dart';
import '../widgets/account_button.dart';
import '../widgets/language_picker.dart';

class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  Future<void> _confirmSignOut(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.signOutConfirmTitle),
        content: Text(l10n.signOutConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.signOut),
          ),
        ],
      ),
    );
    if (ok == true) await ref.read(authProvider.notifier).signOut();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final auth = ref.watch(authProvider);
    final progress = ref.watch(gameProvider.select((g) => g.progress));
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final title = auth.isGuest
        ? l10n.guestAccount
        : (auth.displayName?.isNotEmpty == true ? auth.displayName! : auth.email ?? '');

    return Scaffold(
      appBar: AppBar(title: Text(l10n.accountTitle)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      AccountAvatar(session: auth, radius: 40),
                      const SizedBox(height: 12),
                      if (!auth.isGuest)
                        Text(l10n.signedInAs, style: theme.textTheme.labelMedium),
                      Text(
                        title,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      if (!auth.isGuest &&
                          auth.email != null &&
                          auth.displayName?.isNotEmpty == true)
                        Text(auth.email!, style: theme.textTheme.bodyMedium),
                      if (!auth.isGuest) ...[
                        const SizedBox(height: 8),
                        Chip(
                          avatar: Icon(auth.usesGoogle ? Icons.g_mobiledata : Icons.mail_outline),
                          label: Text(
                            '${l10n.signInMethod}: '
                            '${auth.usesGoogle ? l10n.methodGoogle : l10n.methodEmail}',
                          ),
                        ),
                      ],
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _Stat(label: l10n.score, value: progress.score),
                          _Stat(label: l10n.solvedCount, value: progress.solved.length),
                          _Stat(label: l10n.skippedCount, value: progress.skipped.length),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              if (auth.isGuest) ...[
                Text(l10n.guestAccountBody, textAlign: TextAlign.center),
                const SizedBox(height: 16),
                if (auth.firebaseReady)
                  FilledButton.icon(
                    onPressed: () => context.go('/login'),
                    icon: const Icon(Icons.login),
                    label: Text(l10n.signInOrRegister),
                  )
                else
                  Text(
                    l10n.firebaseMissing,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: scheme.error),
                  ),
              ] else
                OutlinedButton.icon(
                  onPressed: () => _confirmSignOut(context, ref),
                  icon: const Icon(Icons.logout),
                  label: Text(l10n.signOut),
                ),
              const SizedBox(height: 24),
              Text(l10n.language, style: theme.textTheme.titleSmall),
              const SizedBox(height: 8),
              const Align(
                alignment: AlignmentDirectional.centerStart,
                child: LanguagePickerButton(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});

  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: Column(
        children: [
          TweenAnimationBuilder<int>(
            tween: IntTween(begin: 0, end: value),
            duration: const Duration(milliseconds: 600),
            builder: (context, v, _) => Text(
              '$v',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
                color: theme.colorScheme.primary,
              ),
            ),
          ),
          Text(label, style: theme.textTheme.labelMedium, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
