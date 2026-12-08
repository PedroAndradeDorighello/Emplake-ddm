import 'package:flutter/material.dart';

import 'difficulty.dart';

/// Modos de jogo. Novos valores sempre no fim (o nome é gravado).
enum GameMode {
  classic,
  daily,
  timeAttack,
  zen,
  chosen,
  streak,
  best;

  IconData get icon => switch (this) {
        GameMode.classic => Icons.grid_view_rounded,
        GameMode.daily => Icons.today_rounded,
        GameMode.timeAttack => Icons.timer_rounded,
        GameMode.zen => Icons.spa_rounded,
        GameMode.chosen => Icons.pin_rounded,
        GameMode.streak => Icons.local_fire_department_rounded,
        GameMode.best => Icons.workspace_premium_rounded,
      };

  /// Modos que podem ser retomados ao reabrir o app.
  bool get resumable =>
      this == GameMode.classic || this == GameMode.zen || this == GameMode.streak || this == GameMode.best;

  /// Dicas permitidas e se custam ponto.
  bool get allowsHints => this != GameMode.timeAttack;
  bool get hintsAreFree => this == GameMode.zen;

  /// O nível de ferramentas é escolhido pelo jogador (fixo no diário e na
  /// melhor solução, que usam as ferramentas da lista do professor).
  bool get choosesDifficulty => this != GameMode.daily && this != GameMode.best;
}

/// Duração do modo contra o relógio.
const kTimeAttackSeconds = 180;

/// Penalidade por dica no desafio diário.
const kDailyHintPenalty = 30;

/// O desafio diário é sempre neste nível, para todo mundo.
const kDailyDifficulty = Difficulty.intermediate;

/// Multiplicador da sequência: ×2 a cada 3 acertos seguidos, até ×4.
int streakMultiplier(int streak) => (1 + streak ~/ 3).clamp(1, 4);

/// "m:ss"
String formatSeconds(int s) => '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}';
