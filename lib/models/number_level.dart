import 'package:flutter/material.dart';

import '../services/number_complexity_table.dart';
import '../services/solvable_by_difficulty.dart';
import 'difficulty.dart';

/// Complexidade do número segundo a lista do professor (null = fora da lista).
int? complexityOf(int n) {
  if (n < 1000 || n > 9999) return null;
  final c = kComplexityTable.codeUnitAt(n - 1000) - 64;
  return c <= 0 ? null : c;
}

/// Dificuldade do número (independente das ferramentas/operadores):
/// 1–6 fácil, 7–11 intermediário, 12–15 difícil, 16–17 muito difícil,
/// fora da lista do professor = dificílimo. [any] = sem filtro.
enum NumberLevel {
  any,
  easy,
  intermediate,
  hard,
  veryHard,
  hardest;

  static NumberLevel of(int n) {
    final c = complexityOf(n);
    if (c == null) return NumberLevel.hardest;
    if (c <= 6) return NumberLevel.easy;
    if (c <= 11) return NumberLevel.intermediate;
    if (c <= 15) return NumberLevel.hard;
    return NumberLevel.veryHard;
  }

  bool contains(int n) => this == NumberLevel.any || NumberLevel.of(n) == this;

  /// Faixa de complexidade (null no "qualquer" e no "dificílimo").
  (int, int)? get range => switch (this) {
        NumberLevel.easy => (1, 6),
        NumberLevel.intermediate => (7, 11),
        NumberLevel.hard => (12, 15),
        NumberLevel.veryHard => (16, 17),
        _ => null,
      };

  /// Pontos extras por resolver um número mais difícil.
  int get bonus => switch (this) {
        NumberLevel.any || NumberLevel.easy => 0,
        NumberLevel.intermediate => 1,
        NumberLevel.hard => 2,
        NumberLevel.veryHard => 3,
        NumberLevel.hardest => 4,
      };

  Color get color => switch (this) {
        NumberLevel.any => Colors.blueGrey,
        NumberLevel.easy => const Color(0xFF3E9B5B),
        NumberLevel.intermediate => const Color(0xFF2F7FC1),
        NumberLevel.hard => const Color(0xFFE08A1E),
        NumberLevel.veryHard => const Color(0xFFD64545),
        NumberLevel.hardest => const Color(0xFF8E44AD),
      };

  IconData get icon => switch (this) {
        NumberLevel.any => Icons.shuffle_rounded,
        NumberLevel.easy => Icons.sentiment_satisfied_rounded,
        NumberLevel.intermediate => Icons.trending_up_rounded,
        NumberLevel.hard => Icons.local_fire_department_rounded,
        NumberLevel.veryHard => Icons.whatshot_rounded,
        NumberLevel.hardest => Icons.psychology_rounded,
      };
}

/// Números que existem com estas ferramentas e esta dificuldade de número.
Set<int> poolFor(Difficulty tools, NumberLevel level) {
  final base = solvableNumbersFor(tools);
  if (level == NumberLevel.any) return base;
  return {for (final n in base) if (NumberLevel.of(n) == level) n};
}

final Map<(Difficulty, NumberLevel), int> _sizes = {};

/// Quantidade de números na combinação (com cache; usada nos menus).
int poolSize(Difficulty tools, NumberLevel level) =>
    _sizes.putIfAbsent((tools, level), () => poolFor(tools, level).length);
