import 'package:emplake/models/difficulty.dart';
import 'package:emplake/models/number_level.dart';
import 'package:emplake/services/complexity.dart';
import 'package:emplake/services/expression_evaluator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('complexity uses the professor’s costs (examples from his e-mail)', () {
    expect(expressionComplexity('7+5=6+6'), 2);
    expect(expressionComplexity('7=(-5+6)×7'), 7);
    expect(expressionComplexity('7×5!=6!+5!'), 12);
    expect(expressionComplexity('7=5-6+8'), 2);
    expect(expressionComplexity('|6-7|'), 4); // barras custam como parênteses
  });

  test('points get closer to 10 as the solution gets simpler', () {
    expect(bestPoints(optimal: 4, yours: 4, hints: 0), 10);
    expect(bestPoints(optimal: 4, yours: 8, hints: 0), 5);
    expect(bestPoints(optimal: 2, yours: 40, hints: 0), 1); // sempre ao menos 1
    expect(bestPoints(optimal: 4, yours: 4, hints: 2), 6); // −2 por dica
  });

  test('best mode excludes numbers without a valid known optimum', () {
    final pool = bestPool(NumberLevel.any);
    expect(pool.contains(3101), isFalse); // 3**1**0: convenção diferente
    expect(pool.every((n) => NumberLevel.of(n) != NumberLevel.hardest), isTrue);
    expect(bestPoolSize(NumberLevel.hardest), 0);
    expect(optimalComplexity(7565), 12);
  });

  test('factorial binds tighter than power (0!**2**5 = 1)', () {
    final r = evaluateExpression('1=0!**2**5', Difficulty.intermediate);
    expect(r.isOk && r.equal, isTrue);
  });
}
