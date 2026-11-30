import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../theme/brand.dart';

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
    final brand = BrandColors.of(context);
    final photo = session.photoUrl;
    final name = session.displayName ?? session.email ?? '';
    // Contraste fixo com a moldura: fundo claro e ícone sólido na cor da moldura.
    return CircleAvatar(
      radius: radius,
      backgroundColor: brand.onFrame,
      foregroundImage: photo == null ? null : NetworkImage(photo),
      child: session.isGuest || name.isEmpty
          ? Icon(Icons.person_rounded, size: radius * 1.3, color: brand.frame)
          : Text(
              name.characters.first.toUpperCase(),
              style: brandHand(size: radius * 1.2, color: brand.frame),
            ),
    );
  }
}
