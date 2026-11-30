import 'package:emplake/models/difficulty.dart';
import 'package:emplake/models/puzzle_state.dart';
import 'package:emplake/models/user_progress.dart';
import 'package:emplake/providers/game_provider.dart';
import 'package:emplake/services/latex_converter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('division is rendered as n/m, not \frac or \div', () {
    final latex = expressionToLatex('8÷2=4');
    expect(latex, contains('8/2'));
    expect(latex, isNot(contains(r'\frac')));
    expect(latex, isNot(contains(r'\div')));
  });

  test('guest progress joins the account without double-counting', () {
    const account = UserProgress(score: 5, solved: [1234]);
    const guest = UserProgress(
      score: 4,
      solved: [1234, 5678],
      skipped: {9999},
      solutions: {5678: SavedSolution(expression: '5+6=7+8', difficulty: Difficulty.advanced)},
    );
    final merged = mergeGuestInto(account, guest);
    expect(merged.solved, [1234, 5678]);
    expect(merged.skipped, {9999});
    expect(merged.score, 5 + pointsFor(Difficulty.advanced));
  });

  test('no gap starts selected; a sign tapped first lands in the first gap', () {
    final p = PuzzleState(digits: const [1, 2, 3, 4], difficulty: Difficulty.hard);
    expect(p.selectedSlot, isNull);
    final next = p.stamp('+');
    expect(next.selectedSlot, SlotId.mid0);
    expect(next.displayExpression, '1+234');
  });
}
