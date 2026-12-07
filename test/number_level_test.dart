import 'package:emplake/models/difficulty.dart';
import 'package:emplake/models/number_level.dart';
import 'package:emplake/services/puzzle_generator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('complexity matches the examples in the professor’s list', () {
    expect(complexityOf(7565), 12); // 7 * 5! = 6! + 5!
    expect(complexityOf(7566), 2); // 7 + 5 = 6 + 6
    expect(complexityOf(7567), 7);
    expect(complexityOf(7568), 2);
    expect(complexityOf(9998), 3);
    expect(complexityOf(999), isNull); // fora do jogo
  });

  test('levels follow the professor’s bands', () {
    expect(NumberLevel.of(7566), NumberLevel.easy); // 2
    expect(NumberLevel.of(7567), NumberLevel.intermediate); // 7
    expect(NumberLevel.of(7565), NumberLevel.hard); // 12
  });

  test('numbers 1000–9999 split into the five bands', () {
    final counts = <NumberLevel, int>{};
    for (var n = 1000; n <= 9999; n++) {
      counts.update(NumberLevel.of(n), (c) => c + 1, ifAbsent: () => 1);
    }
    expect(counts[NumberLevel.easy], 6608);
    expect(counts[NumberLevel.intermediate], 1815);
    expect(counts[NumberLevel.hard], 233);
    expect(counts[NumberLevel.veryHard], 25);
    expect(counts[NumberLevel.hardest], 319);
  });

  test('some tool + number combinations have no numbers', () {
    expect(poolSize(Difficulty.hard, NumberLevel.veryHard), 0);
    expect(poolSize(Difficulty.easy, NumberLevel.veryHard), 25);
    expect(poolSize(Difficulty.easy, NumberLevel.any), 9000);
  });

  test('random numbers respect the chosen number level', () {
    for (final level in [NumberLevel.hard, NumberLevel.veryHard, NumberLevel.hardest]) {
      for (var i = 0; i < 20; i++) {
        final n = nextPuzzleNumber(
          solved: const [],
          skipped: const [],
          difficulty: Difficulty.intermediate,
          numberLevel: level,
        );
        expect(NumberLevel.of(n), level);
      }
    }
  });
}
