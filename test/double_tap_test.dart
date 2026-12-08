import 'package:emplake/models/difficulty.dart';
import 'package:emplake/models/puzzle_state.dart';
import 'package:emplake/widgets/forge_board.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('double-tapping a placed sign removes it', (tester) async {
    final removed = <(SlotId, int)>[];
    final puzzle = PuzzleState(
      digits: const [8, 9, 4, 3],
      difficulty: Difficulty.intermediate,
      mids: const ['=(', '-', ')+'],
    );
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Center(
          child: SizedBox(
            width: 600,
            child: ForgeBoard(
              puzzle: puzzle,
              resetKey: 0,
              onSelect: (_) {},
              onDrop: (_, __, ___) {},
              onRemove: (slot, i) => removed.add((slot, i)),
            ),
          ),
        ),
      ),
    ));
    await tester.pumpAndSettle();

    final paren = find.text('(');
    expect(paren, findsOneWidget);
    await tester.tap(paren, kind: PointerDeviceKind.mouse);
    await tester.pump(const Duration(milliseconds: 60));
    await tester.tap(paren, kind: PointerDeviceKind.mouse);
    await tester.pumpAndSettle();

    expect(removed, [(SlotId.mid0, 1)]);
  });
}
