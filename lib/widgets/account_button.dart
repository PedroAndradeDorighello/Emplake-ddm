import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';

/// Avatar no canto da AppBar que leva à página de Conta.
class AccountButton extends ConsumerWidget {
  const AccountButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final auth = ref.watch(authProvider);
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 8),
      child: IconButton(
        tooltip: l10n.navAccount,
        onPressed: () => context.go('/account'),
        icon: AccountAvatar(session: auth, radius: 16),
      ),
    );
  }
}

class AccountAvatar extends StatelessWidget {
  const AccountAvatar({super.key, required this.session, this.radius = 20});

  final AuthSession session;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final photo = session.photoUrl;
    final name = session.displayName ?? session.email ?? '';
    return CircleAvatar(
      radius: radius,
      backgroundColor: session.isGuest ? scheme.surfaceContainerHighest : scheme.primaryContainer,
      foregroundImage: photo == null ? null : NetworkImage(photo),
      child: session.isGuest || name.isEmpty
          ? Icon(Icons.person_outline, size: radius * 1.2, color: scheme.onSurfaceVariant)
          : Text(
              name.characters.first.toUpperCase(),
              style: TextStyle(
                fontSize: radius * 0.9,
                fontWeight: FontWeight.w700,
                color: scheme.onPrimaryContainer,
              ),
            ),
    );
  }
}
