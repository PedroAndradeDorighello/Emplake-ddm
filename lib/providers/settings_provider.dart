import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/progress_repository.dart';
import '../services/sound_service.dart';
import 'auth_provider.dart';

/// Novos valores sempre no fim: o índice é gravado no SharedPreferences.
enum AppFontFamily { roboto, garamond, helvetica, mono, handwritten }

/// `systemSeed` é a paleta padrão "Lousa" (identidade do app). O nome fica
/// por compatibilidade com o que já está gravado.
enum ThemePreset { systemSeed, ocean, ember, forest, slate, custom }

class SettingsState {
  const SettingsState({
    this.themeMode = ThemeMode.system,
    this.fontSize = 16,
    this.fontFamily = AppFontFamily.roboto,
    this.seedColor = const Color(0xFF0D7377),
    this.preset = ThemePreset.systemSeed,
    this.schemeVariant = DynamicSchemeVariant.tonalSpot,
    this.soundMuted = true,
    this.soundVolume = 0,
    this.musicOn = false,
    this.musicVolume = 0.5,
    this.locale = const Locale('pt'),
  });

  final ThemeMode themeMode;
  final double fontSize;
  final AppFontFamily fontFamily;
  final Color seedColor;
  final ThemePreset preset;
  final DynamicSchemeVariant schemeVariant;
  final bool soundMuted;
  final double soundVolume;

  /// Música de fundo: desligada até o usuário ligar (som é opcional).
  final bool musicOn;
  final double musicVolume;
  final Locale locale;

  bool get soundActive => !soundMuted && soundVolume > 0.001;

  IconData get soundIcon {
    if (soundMuted || soundVolume <= 0.001) return Icons.volume_off;
    if (soundVolume < 0.45) return Icons.volume_down;
    return Icons.volume_up;
  }

  Color get effectiveSeed => switch (preset) {
        ThemePreset.ocean => const Color(0xFF0D7377),
        ThemePreset.ember => const Color(0xFFB85C38),
        ThemePreset.forest => const Color(0xFF2D6A4F),
        ThemePreset.slate => const Color(0xFF4A5568),
        ThemePreset.systemSeed => const Color(0xFF6750A4),
        ThemePreset.custom => seedColor,
      };

  SettingsState copyWith({
    ThemeMode? themeMode,
    double? fontSize,
    AppFontFamily? fontFamily,
    Color? seedColor,
    ThemePreset? preset,
    DynamicSchemeVariant? schemeVariant,
    bool? soundMuted,
    double? soundVolume,
    bool? musicOn,
    double? musicVolume,
    Locale? locale,
  }) {
    return SettingsState(
      themeMode: themeMode ?? this.themeMode,
      fontSize: fontSize ?? this.fontSize,
      fontFamily: fontFamily ?? this.fontFamily,
      seedColor: seedColor ?? this.seedColor,
      preset: preset ?? this.preset,
      schemeVariant: schemeVariant ?? this.schemeVariant,
      soundMuted: soundMuted ?? this.soundMuted,
      soundVolume: soundVolume ?? this.soundVolume,
      musicOn: musicOn ?? this.musicOn,
      musicVolume: musicVolume ?? this.musicVolume,
      locale: locale ?? this.locale,
    );
  }
}

/// Campos de tema, fonte, idioma e última tela gravados em `users/{uid}`.
Map<String, dynamic> profileFields(SettingsState s, {String? lastRoute}) => {
      'themeMode': s.themeMode.name,
      'fontSize': s.fontSize,
      'fontFamily': s.fontFamily.name,
      'seedColor': s.seedColor.toARGB32(),
      'preset': s.preset.name,
      'scheme': s.schemeVariant.name,
      'locale': s.locale.languageCode,
      'soundVolume': s.soundVolume,
      'soundMuted': s.soundMuted,
      'musicOn': s.musicOn,
      'musicVolume': s.musicVolume,
      'lastRoute': ?lastRoute,
    };

T? _enumByName<T extends Enum>(List<T> values, Object? raw) {
  if (raw is! String) return null;
  for (final value in values) {
    if (value.name == raw) return value;
  }
  return null;
}

SettingsState applyProfile(SettingsState base, Map<String, dynamic> map) {
  final lang = map['locale'];
  return base.copyWith(
    themeMode: _enumByName(ThemeMode.values, map['themeMode']),
    fontSize: (map['fontSize'] as num?)?.toDouble(),
    fontFamily: _enumByName(AppFontFamily.values, map['fontFamily']),
    seedColor: map['seedColor'] is num ? Color((map['seedColor'] as num).toInt()) : null,
    preset: _enumByName(ThemePreset.values, map['preset']),
    schemeVariant: _enumByName(DynamicSchemeVariant.values, map['scheme']),
    soundVolume: (map['soundVolume'] as num?)?.toDouble(),
    soundMuted: map['soundMuted'] as bool?,
    musicOn: map['musicOn'] as bool?,
    musicVolume: (map['musicVolume'] as num?)?.toDouble(),
    locale: lang is String && lang.isNotEmpty ? Locale(lang) : null,
  );
}

String? profileLastRoute(Map<String, dynamic> map) {
  final route = map['lastRoute'];
  if (route is! String || route == '/login' || !route.startsWith('/')) return null;
  return route;
}

class SettingsNotifier extends StateNotifier<SettingsState> {
  SettingsNotifier(this._ref, this._prefs) : super(const SettingsState()) {
    _load();
  }

  final Ref _ref;
  final SharedPreferences _prefs;

  void _load() {
    final mode = ThemeMode.values[_prefs.getInt('themeMode') ?? 0];
    final fontSize = _prefs.getDouble('fontSize') ?? 16;
    final font = AppFontFamily.values[_prefs.getInt('fontFamily') ?? 0];
    final seed = Color(_prefs.getInt('seedColor') ?? 0xFF0D7377);
    final preset = ThemePreset.values[_prefs.getInt('preset') ?? 0];
    final scheme = _enumByName(DynamicSchemeVariant.values, _prefs.getString('scheme')) ??
        DynamicSchemeVariant.tonalSpot;
    final lang = _prefs.getString('locale') ?? 'pt';
    // Som não volta do SharedPreferences: só do Firebase após login.
    state = SettingsState(
      themeMode: mode,
      fontSize: fontSize,
      fontFamily: font,
      seedColor: seed,
      preset: preset,
      schemeVariant: scheme,
      soundMuted: true,
      soundVolume: 0,
      locale: Locale(lang),
    );
  }

  Future<void> _writeLocal() async {
    await _prefs.setInt('themeMode', state.themeMode.index);
    await _prefs.setDouble('fontSize', state.fontSize);
    await _prefs.setInt('fontFamily', state.fontFamily.index);
    await _prefs.setInt('seedColor', state.seedColor.toARGB32());
    await _prefs.setInt('preset', state.preset.index);
    await _prefs.setString('scheme', state.schemeVariant.name);
    await _prefs.setString('locale', state.locale.languageCode);
  }

  Future<void> _persist() async {
    await _writeLocal();
    final auth = _ref.read(authProvider);
    if (auth.isGuest) return;
    await _ref.read(progressRepositoryProvider).mergeProfile(
          auth.uid,
          profileFields(state, lastRoute: _prefs.getString('last_route')),
        );
  }

  /// Mudo local (convidado / saída). Não sobe ao Firebase.
  Future<void> resetSoundToMute() async {
    if (state.soundMuted && state.soundVolume <= 0.001 && !state.musicOn) return;
    state = state.copyWith(soundMuted: true, soundVolume: 0, musicOn: false);
    await _writeLocal();
  }

  /// Aplica o perfil da nuvem. Devolve a última tela, se houver.
  Future<String?> pullProfile(String uid) async {
    final map = await _ref.read(progressRepositoryProvider).readProfile(uid);
    if (map == null) {
      await resetSoundToMute();
      return null;
    }
    // Sem campos de som no perfil → permanece mudo.
    final hasSound = map.containsKey('soundVolume') || map.containsKey('soundMuted');
    var next = applyProfile(state, map);
    if (!hasSound) {
      next = next.copyWith(soundMuted: true, soundVolume: 0);
    } else if (!map.containsKey('soundMuted')) {
      next = next.copyWith(soundMuted: next.soundVolume <= 0.001);
    }
    state = next;
    await _writeLocal();
    final route = profileLastRoute(map);
    if (route != null) await _prefs.setString('last_route', route);
    return route;
  }

  void _click() => _ref.read(soundServiceProvider).playClick();

  void setThemeMode(ThemeMode m) {
    _click();
    state = state.copyWith(themeMode: m);
    _persist();
  }

  void setFontSize(double v) {
    state = state.copyWith(fontSize: v);
    _persist();
  }

  void setFontFamily(AppFontFamily f) {
    _click();
    state = state.copyWith(fontFamily: f);
    _persist();
  }

  void setSeedColor(Color c, {bool persist = true}) {
    state = state.copyWith(seedColor: c, preset: ThemePreset.custom);
    if (persist) _persist();
  }

  void setPreset(ThemePreset p) {
    _click();
    state = state.copyWith(preset: p);
    _persist();
  }

  void setScheme(DynamicSchemeVariant variant) {
    state = state.copyWith(schemeVariant: variant);
    _persist();
  }

  void toggleSoundMute() {
    if (state.soundMuted || state.soundVolume <= 0.001) {
      state = state.copyWith(
        soundMuted: false,
        soundVolume: state.soundVolume <= 0.001 ? 0.6 : state.soundVolume,
      );
    } else {
      state = state.copyWith(soundMuted: true);
    }
    _persist();
  }

  void toggleMusic() {
    state = state.copyWith(musicOn: !state.musicOn);
    _persist();
  }

  void setMusicVolume(double v) {
    final volume = v.clamp(0.0, 1.0);
    state = state.copyWith(musicVolume: volume, musicOn: volume > 0.001);
    _persist();
  }

  void setSoundVolume(double v) {
    final volume = v.clamp(0.0, 1.0);
    state = state.copyWith(
      soundVolume: volume,
      soundMuted: volume <= 0.001,
    );
    _persist();
  }

  void setLocale(Locale l) {
    _click();
    state = state.copyWith(locale: l);
    _persist();
  }
}

final sharedPrefsProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('override in main');
});

final settingsProvider =
    StateNotifierProvider<SettingsNotifier, SettingsState>((ref) {
  return SettingsNotifier(ref, ref.watch(sharedPrefsProvider));
});
