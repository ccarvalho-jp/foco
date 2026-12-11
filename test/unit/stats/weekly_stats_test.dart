import 'package:flutter_test/flutter_test.dart';
import 'package:foco/core/time/local_date.dart';
import 'package:foco/domain/models/study_session.dart';
import 'package:foco/domain/services/weekly_stats_service.dart';

StudySession _session(String? disciplineId, int minutes, String localDate) {
  return StudySession(
    id: 's-$localDate-$disciplineId-$minutes',
    disciplineId: disciplineId,
    startedAt: DateTime.utc(2026, 12, 10, 10),
    endedAt: DateTime.utc(2026, 12, 10, 10, minutes),
    minutes: minutes,
    localDate: localDate,
    createdAt: DateTime.utc(2026, 12, 10, 10),
  );
}

void main() {
  final LocalDate today = const LocalDate(2026, 12, 10);

  test(
    'sums minutes per discipline and sorts desc; null is "Sem disciplina"',
    () {
      final stats = WeeklyStatsService.compute(
        sessionsInWindow: <StudySession>[
          _session('d1', 25, '2026-12-10'),
          _session('d1', 25, '2026-12-09'),
          _session(null, 30, '2026-12-08'),
          _session('d2', 20, '2026-12-08'),
        ],
        completedTasks: 2,
        allSessionLocalDates: <String>{'2026-12-10'},
        today: today,
        goalMinutes: 120,
      );

      expect(stats.totalMinutes, 100);
      expect(stats.completedTasks, 2);
      expect(stats.streakDays, 1);
      expect(stats.minutesByDiscipline.first.disciplineId, 'd1');
      expect(stats.minutesByDiscipline.first.minutes, 50);
      // 'Sem disciplina' (null) with 30 minutes sorts before d2 (20).
      expect(stats.minutesByDiscipline[1].disciplineId, isNull);
      expect(stats.minutesByDiscipline[1].minutes, 30);
      expect(stats.minutesByDiscipline.last.disciplineId, 'd2');
      expect(stats.minutesByDiscipline.last.minutes, 20);
    },
  );

  test('goalProgress is null without a goal and ratio with one', () {
    final noGoal = WeeklyStatsService.compute(
      sessionsInWindow: <StudySession>[],
      completedTasks: 0,
      allSessionLocalDates: <String>{},
      today: today,
    );
    expect(noGoal.goalProgress, isNull);

    final withGoal = WeeklyStatsService.compute(
      sessionsInWindow: <StudySession>[_session('d1', 30, '2026-12-10')],
      completedTasks: 0,
      allSessionLocalDates: <String>{'2026-12-10'},
      today: today,
      goalMinutes: 60,
    );
    expect(withGoal.goalProgress, closeTo(0.5, 0.0001));
  });
}
