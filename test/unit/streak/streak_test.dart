import 'package:flutter_test/flutter_test.dart';
import 'package:foco/core/time/local_date.dart';
import 'package:foco/domain/services/streak.dart';

void main() {
  final LocalDate today = const LocalDate(2026, 12, 10); // quinta-feira

  test('no sessions -> streak 0', () {
    expect(computeStreak(<String>{}, today), 0);
  });

  test('counts consecutive days ending today', () {
    final Set<String> days = <String>{
      '2026-12-10',
      '2026-12-09',
      '2026-12-08',
    };
    expect(computeStreak(days, today), 3);
  });

  test('anchors on yesterday when today has no session yet', () {
    final Set<String> days = <String>{
      '2026-12-09',
      '2026-12-08',
    };
    expect(computeStreak(days, today), 2);
  });

  test('a gap breaks the streak', () {
    final Set<String> days = <String>{
      '2026-12-10',
      '2026-12-08',
      '2026-12-07',
    };
    expect(computeStreak(days, today), 1);
  });

  test('crosses month boundary', () {
    final LocalDate firstOfMonth = const LocalDate(2026, 12, 1);
    final Set<String> days = <String>{
      '2026-12-01',
      '2026-11-30',
      '2026-11-29',
    };
    expect(computeStreak(days, firstOfMonth), 3);
  });
}