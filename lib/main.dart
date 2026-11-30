import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import 'package:firebase_ui_localizations/firebase_ui_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/languages.dart';
import 'core/localization_fallback.dart';
import 'firebase_options.dart';
import 'l10n/app_localizations.dart';
import 'providers/auth_provider.dart';
import 'providers/settings_provider.dart';
import 'router/app_router.dart';
import 'screens/login_screen.dart';
import 'services/progress_repository.dart';
import 'services/sound_service.dart';
import 'theme/app_theme.dart';
import 'theme/brand.dart';
import 'theme/screen_scale.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  var firebaseReady = false;
  try {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    FirebaseUIAuth.configureProviders(emplakeAuthProviders());
    firebaseReady = true;
  } catch (_) {
    firebaseReady = false;
  }

  final localRepo = LocalProgressRepository(prefs);
  final ProgressRepository progressRepo = firebaseReady
      ? FirestoreProgressRepository(FirebaseFirestore.instance, localRepo)
      : localRepo;

  runApp(
    ProviderScope(
      overrides: [
        sharedPrefsProvider.overrideWithValue(prefs),
        firebaseReadyProvider.overrideWithValue(firebaseReady),
        progressRepositoryProvider.overrideWithValue(progressRepo),
      ],
      child: const EmplakeApp(),
    ),
  );
}

class EmplakeApp extends ConsumerWidget {
  const EmplakeApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final router = ref.watch(routerProvider);
    ref.listen(authProvider, (previous, next) {
      if (next.isGuest) {
        ref.read(settingsProvider.notifier).resetSoundToMute();
        return;
      }
      if (previous?.uid == next.uid) return;
      final uid = next.uid;
      Future<void>(() async {
        final route = await ref.read(settingsProvider.notifier).pullProfile(uid);
        if (route != null) ref.read(routerProvider).go(route);
      });
    });
    void syncSound(SettingsState s) {
      final sound = ref.read(soundServiceProvider);
      sound.apply(enabled: s.soundActive, volume: s.soundVolume);
      sound.applyMusic(enabled: s.musicOn, volume: s.musicVolume);
    }

    ref.listen(settingsProvider, (previous, next) {
      if (previous?.soundMuted == next.soundMuted &&
          previous?.soundVolume == next.soundVolume &&
          previous?.musicOn == next.musicOn &&
          previous?.musicVolume == next.musicVolume) {
        return;
      }
      syncSound(next);
    });
    final sound = ref.read(soundServiceProvider);
    if (sound.enabled != settings.soundActive ||
        sound.volume != settings.soundVolume ||
        sound.musicEnabled != (settings.musicOn && settings.musicVolume > 0.001)) {
      Future.microtask(() => syncSound(settings));
    }

    return MaterialApp.router(
      title: 'Emplake',
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      locale: settings.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        // Firebase UI não traduz todos os 23 idiomas: os que faltam caem no inglês.
        FirebaseUILocalizationDelegate(null, true),
        // Material/Cupertino não conhecem javanês (jv): usam inglês para os
        // rótulos internos (OK, Cancelar…). Os textos do app vêm do AppLocalizations.
        FallbackLocalizationsDelegate(GlobalMaterialLocalizations.delegate),
        FallbackLocalizationsDelegate(GlobalCupertinoLocalizations.delegate),
        FallbackLocalizationsDelegate(GlobalWidgetsLocalizations.delegate),
      ],
      themeMode: settings.themeMode,
      theme: buildTheme(settings, Brightness.light),
      darkTheme: buildTheme(settings, Brightness.dark),
      builder: (context, child) {
        final scale = ScreenScale.of(context);
        final user = settings.fontSize / 16;
        final media = MediaQuery.of(context);
        // Lousa (escuro) ou papel quadriculado (claro) atrás de todas as telas.
        // Primeiro toque na tela: libera a música se o navegador a bloqueou.
        Widget app = Listener(
          onPointerDown: (_) => ref.read(soundServiceProvider).resumeMusicIfPending(),
          child: BrandBackground(child: child ?? const SizedBox.shrink()),
        );
        // Panjabi ocidental (shahmukhi) é RTL, mas o Flutter trata "pa" como LTR.
        if (languageFor(settings.locale).rtl &&
            Directionality.of(context) == TextDirection.ltr) {
          app = Directionality(textDirection: TextDirection.rtl, child: app);
        }
        return MediaQuery(
          data: media.copyWith(
            textScaler: TextScaler.linear(user * scale.text),
          ),
          child: app,
        );
      },
    );
  }
}
