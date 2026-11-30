import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import 'package:firebase_ui_oauth_google/firebase_ui_oauth_google.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/team.dart';
import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/settings_provider.dart';
import '../widgets/language_picker.dart';
import '../widgets/login/emplake_logo.dart';
import '../widgets/login/math_symbol_background.dart';

const _googleWebClientId =
    '726124199747-g6glgjqjhskv6ch1ht8saec4pi0a99ip.apps.googleusercontent.com';

List<AuthProvider> emplakeAuthProviders() => [
  EmailAuthProvider(),
  GoogleProvider(clientId: _googleWebClientId),
];

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  void _goPlay(BuildContext context) {
    if (context.mounted) context.go('/play');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final firebaseReady = ref.watch(firebaseReadyProvider);
    final scheme = Theme.of(context).colorScheme;
    final wide = MediaQuery.sizeOf(context).width >= 720;

    void onGuest() {
      ref.read(authProvider.notifier).continueAsGuest();
      _goPlay(context);
    }

    final authCard = Card(
      margin: EdgeInsets.zero,
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      color: scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: EdgeInsets.all(wide ? 24 : 18),
        child: _AuthPane(
          settings: settings,
          firebaseReady: firebaseReady,
          onGuest: onGuest,
          onSignedIn: () => _goPlay(context),
        ),
      ),
    );

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                // Véu leve: deixa a lousa/papel da identidade aparecer por baixo.
                colors: [
                  scheme.primary.withValues(alpha: 0.10),
                  Colors.transparent,
                  scheme.tertiary.withValues(alpha: 0.08),
                ],
              ),
            ),
          ),
          const MathSymbolBackground(),
          SafeArea(
            child: wide
                ? Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(32),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 920),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const Expanded(child: _BrandPane()),
                            const SizedBox(width: 40),
                            Expanded(child: authCard),
                          ],
                        ),
                      ),
                    ),
                  )
                : Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 460),
                      child: ListView(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 24,
                        ),
                        children: [
                          const _BrandPane(),
                          const SizedBox(height: 24),
                          authCard,
                        ],
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _BrandPane extends StatelessWidget {
  const _BrandPane();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const EmplakeLogo(),
          const SizedBox(height: 16),
          Text(
            l10n.appTitle,
            style: textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.w900,
              color: scheme.primary,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.loginSubtitle,
            style: textTheme.bodyLarge?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),
          const TeamCard(names: kTeamDisplay),
        ],
      ),
    );
  }
}

class _AuthPane extends ConsumerWidget {
  const _AuthPane({
    required this.settings,
    required this.firebaseReady,
    required this.onGuest,
    required this.onSignedIn,
  });

  final SettingsState settings;
  final bool firebaseReady;
  final VoidCallback onGuest;
  final VoidCallback onSignedIn;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.language, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        const Align(
          alignment: AlignmentDirectional.centerStart,
          child: LanguagePickerButton(),
        ),
        const SizedBox(height: 20),
        // Login é opcional: o caminho mais curto até o jogo fica em destaque.
        FilledButton.icon(
          onPressed: onGuest,
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
          icon: const Icon(Icons.play_arrow_rounded),
          label: Text(l10n.continueAsGuest),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.loginOptional,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 16),
          child: Divider(),
        ),
        if (!firebaseReady) ...[
          Text(
            l10n.firebaseMissing,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ] else
          FirebaseUIActions(
            actions: [
              AuthStateChangeAction<SignedIn>((context, state) => onSignedIn()),
              AuthStateChangeAction<UserCreated>(
                (context, state) => onSignedIn(),
              ),
            ],
            child: LoginView(
              action: AuthAction.signIn,
              providers: FirebaseUIAuth.providersFor(Firebase.app()),
              showTitle: false,
              showAuthActionSwitch: true,
              showPasswordVisibilityToggle: true,
            ),
          ),
      ],
    );
  }
}
