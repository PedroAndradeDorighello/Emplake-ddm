import 'package:emplake/models/difficulty.dart';
import 'package:emplake/services/expression_evaluator.dart';
import 'package:emplake/services/solvable_by_difficulty.dart';
import 'package:emplake/services/solver.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('slotsOf splits an expression into the five gaps', () {
    expect(slotsOf('5-4=|6-7|'), ['', '-', '=|', '-', '|']);
    expect(slotsOf('12=3×4'), ['', '', '=', '×', '']);
    expect(slotsOf('-(1)=2-3'), ['-(', ')=', '-', '', '']);
  });

  for (final d in Difficulty.values) {
    test('solver answers are accepted by the game evaluator (${d.name})', () {
      final pool = solvableNumbersFor(d).toList()..sort();
      var checked = 0;
      for (var i = 0; i < pool.length; i += 23) {
        final n = pool[i];
        final expr = solveNumber(n, d);
        expect(expr, isNotNull, reason: '$n has no solution');
        // Só sinais entre os dígitos, na ordem original.
        expect(expr!.replaceAll(RegExp(r'[^0-9]'), ''), '$n');
        final result = evaluateExpression(expr, d);
        expect(result.isOk && result.equal, isTrue,
            reason: '$n → $expr (${result.error ?? '${result.left} vs ${result.right}'})');
        checked++;
      }
      expect(checked, greaterThan(50));
    });
  }
}
