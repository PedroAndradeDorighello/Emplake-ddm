import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Chave no SharedPreferences: o tutorial já foi visto neste dispositivo.
const kTutorialDoneKey = 'tutorial_done';

/// Cada incremento pede para a tela de jogo mostrar o tutorial
/// (ex.: botão "Ver tutorial" na Ajuda).
final tutorialRequestProvider = StateProvider<int>((ref) => 0);
