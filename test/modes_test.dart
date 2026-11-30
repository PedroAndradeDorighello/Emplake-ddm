import 'package:emplake/models/game_mode.dart';
import 'package:emplake/services/daily_service.dart';
import 'package:emplake/services/solvable_by_difficulty.dart';
import 'package:emplake/services/solver.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('daily number is the same for everyone on a day and changes by day', () {
    expect(dailyNumber('20261130'), dailyNumber('20261130'));
    final week = {for (var d = 1; d <= 7; d++) dailyNumber('202612${d.toString().padLeft(2, '0')}')};
    expect(week.length, greaterThan(5));
  });

  test('daily number is always solvable at the daily level (and the solver finds it)', () {
    for (var d = 1; d <= 28; d++) {
      final n = dailyNumber('202602${d.toString().padLeft(2, '0')}');
      expect(isSolvableFor(n, kDailyDifficulty), isTrue);
      expect(solveNumber(n, kDailyDifficulty), isNotNull);
    }
  });

  test('daily key uses UTC so every time zone gets the same challenge', () {
    expect(dailyKey(DateTime.utc(2026, 11, 30, 23, 59)), '20261130');
    expect(dailyKey(DateTime.utc(2026, 12, 1, 0, 1)), '20261201');
  });

  test('streak multiplier grows every 3 solves and caps at x4', () {
    expect([0, 1, 2, 3, 5, 6, 9, 30].map(streakMultiplier), [1, 1, 1, 2, 2, 3, 4, 4]);
  });

  test('seconds are shown as m:ss', () {
    expect(formatSeconds(0), '0:00');
    expect(formatSeconds(75), '1:15');
    expect(formatSeconds(180), '3:00');
  });
}
