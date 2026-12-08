import '../models/difficulty.dart';
import '../models/number_level.dart';
import 'number_complexity_table.dart';

/// Custo de cada sinal, igual ao da lista do professor (o ajuste reproduz
/// exatamente as 9676 complexidades do arquivo allSolutions-9676-rank.txt):
///   + − (inclusive o menos unário) = 1
///   × ÷ = 2
///   ** ! √ ∛ = 3, e cada par de parênteses = 3
/// |x|, ⌊x⌋ e ⌈x⌉ não aparecem nas fórmulas do professor; custam como um par
/// de parênteses (3).
int expressionComplexity(String expr) {
  var total = 0;
  var bars = 0;
  var i = 0;
  while (i < expr.length) {
    if (expr.startsWith('**', i)) {
      total += 3;
      i += 2;
      continue;
    }
    switch (expr[i]) {
      case '+':
      case '-':
        total += 1;
      case '×':
      case '÷':
        total += 2;
      case '!':
      case '√':
      case '∛':
      case '(':
      case '⌊':
      case '⌈':
        total += 3;
      case '|':
        bars++;
    }
    i++;
  }
  return total + (bars ~/ 2 + bars % 2) * 3;
}

/// Ferramentas do modo "Melhor solução": as mesmas usadas na lista do professor.
const kBestDifficulty = Difficulty.intermediate;

/// Complexidade mínima conhecida (null = fora do modo).
int? optimalComplexity(int n) {
  if (kOptimalMismatch.contains(n)) return null;
  return complexityOf(n);
}

/// Números jogáveis no modo "Melhor solução" para o nível de número pedido.
Set<int> bestPool(NumberLevel level) => {
      for (final n in poolFor(kBestDifficulty, level))
        if (optimalComplexity(n) != null) n,
    };

final Map<NumberLevel, int> _bestSizes = {};
int bestPoolSize(NumberLevel level) => _bestSizes.putIfAbsent(level, () => bestPool(level).length);

/// Pontos: 10 × (ótima ÷ sua), arredondado (1–10), menos 2 por dica.
int bestPoints({required int optimal, required int yours, required int hints}) {
  final base = yours <= 0 ? 10 : (10 * optimal / yours).round().clamp(1, 10);
  return (base - 2 * hints).clamp(0, 10);
}
