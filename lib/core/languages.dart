import 'package:flutter/widgets.dart';

/// Idioma suportado: código, bandeira e nome no próprio idioma (endônimo).
class AppLanguage {
  const AppLanguage(this.code, this.flag, this.nativeName, {this.rtl = false});

  final String code;
  final String flag;
  final String nativeName;

  /// Árabe, urdu e panjabi ocidental (shahmukhi) são escritos da direita
  /// para a esquerda.
  final bool rtl;

  Locale get locale => Locale(code);
}

/// Ordem alfabética pelo nome em inglês, como no enunciado.
const kAppLanguages = <AppLanguage>[
  AppLanguage('ar', '🇸🇦', 'العربية', rtl: true),
  AppLanguage('bn', '🇧🇩', 'বাংলা'),
  AppLanguage('zh', '🇨🇳', '中文'),
  AppLanguage('de', '🇩🇪', 'Deutsch'),
  AppLanguage('en', '🇺🇸', 'English'),
  AppLanguage('fil', '🇵🇭', 'Filipino'),
  AppLanguage('fr', '🇫🇷', 'Français'),
  AppLanguage('hi', '🇮🇳', 'हिन्दी'),
  AppLanguage('id', '🇮🇩', 'Bahasa Indonesia'),
  AppLanguage('it', '🇮🇹', 'Italiano'),
  AppLanguage('jv', '🇮🇩', 'Basa Jawa'),
  AppLanguage('ja', '🇯🇵', '日本語'),
  AppLanguage('ko', '🇰🇷', '한국어'),
  AppLanguage('ml', '🇮🇳', 'മലയാളം'),
  AppLanguage('pa', '🇵🇰', 'پنجابی', rtl: true),
  AppLanguage('pl', '🇵🇱', 'Polski'),
  AppLanguage('pt', '🇧🇷', 'Português'),
  AppLanguage('ru', '🇷🇺', 'Русский'),
  AppLanguage('es', '🇪🇸', 'Español'),
  AppLanguage('ta', '🇮🇳', 'தமிழ்'),
  AppLanguage('tr', '🇹🇷', 'Türkçe'),
  AppLanguage('ur', '🇵🇰', 'اردو', rtl: true),
  AppLanguage('vi', '🇻🇳', 'Tiếng Việt'),
];

AppLanguage languageFor(Locale locale) => kAppLanguages.firstWhere(
      (l) => l.code == locale.languageCode,
      orElse: () => kAppLanguages.firstWhere((l) => l.code == 'en'),
    );
