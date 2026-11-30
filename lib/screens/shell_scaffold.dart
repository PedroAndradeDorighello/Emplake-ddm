import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/settings_provider.dart';
import '../providers/tutorial_provider.dart';
import '../router/app_router.dart';
import '../services/progress_repository.dart';
import '../services/sound_service.dart';
import '../theme/brand.dart';
import '../theme/screen_scale.dart';
import '../widgets/help_dialog.dart';

const _routes = ['/play', '/progress', null, '/account', '/settings'];
const _helpIndex = 2;

class ShellScaffold extends ConsumerStatefulWidget {
  const ShellScaffold({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<ShellScaffold> createState() => _ShellScaffoldState();
}

class _ShellScaffoldState extends ConsumerState<ShellScaffold> {
  // Sem ValueKey(index): a barra é a mesma instância e anima a curva.
  final _navKey = GlobalKey<CurvedNavigationBarState>();

  int _indexFor(String loc) {
    for (var i = 0; i < _routes.length; i++) {
      final r = _routes[i];
      if (r != null && loc.startsWith(r)) return i;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final loc = GoRouterState.of(context).uri.toString();
    final index = _indexFor(loc);
    final prefs = ref.watch(sharedPrefsProvider);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (prefs.getString('last_route') == loc) return;
      await persistRoute(prefs, loc);
      final auth = ref.read(authProvider);
      if (auth.isGuest || loc == '/login') return;
      await ref.read(progressRepositoryProvider).mergeProfile(auth.uid, {'lastRoute': loc});
    });

    final brand = BrandColors.of(context);
    // Ícones sólidos na cor da moldura (madeira da lousa / capa do caderno).
    Widget item(IconData icon, String label) => Semantics(
          label: label,
          button: true,
          child: Tooltip(
            message: label,
            child: Icon(icon, color: brand.onFrame, size: 26),
          ),
        );

    return Scaffold(
      body: widget.child,
      bottomNavigationBar: CurvedNavigationBar(
        key: _navKey,
        index: index,
        height: ScreenScale.of(context).compact ? 52 : 64,
        backgroundColor: Colors.transparent,
        color: brand.frame,
        buttonBackgroundColor: brand.frame,
        animationDuration: const Duration(milliseconds: 280),
        items: [
          item(Icons.sports_esports_rounded, l10n.navGame),
          item(Icons.emoji_events_rounded, l10n.navProgress),
          item(Icons.help_rounded, l10n.navHelp),
          item(Icons.account_circle_rounded, l10n.navAccount),
          item(Icons.settings_rounded, l10n.navSettings),
        ],
        onTap: (i) async {
          ref.read(soundServiceProvider).playClick();
          if (i != _helpIndex) {
            context.go(_routes[i]!);
            return;
          }
          final wantsTutorial = await showHelpDialog(context);
          // Ajuda é um diálogo, não uma página: a bolha volta para a aba atual.
          if (!mounted) return;
          if (wantsTutorial) {
            // O tutorial aponta para peças da tela de jogo.
            this.context.go('/play');
            ref.read(tutorialRequestProvider.notifier).state++;
            _navKey.currentState?.setPage(0);
            return;
          }
          final current = _indexFor(GoRouterState.of(this.context).uri.toString());
          _navKey.currentState?.setPage(current);
        },
      ),
    );
  }
}
