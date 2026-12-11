import '../../core/time/local_date.dart';
import '../models/study_session.dart';
import '../models/weekly_stats.dart';
import 'streak.dart';

/// RN3.6/RN3.9 — pure aggregation for the Progress screen. Everything is
/// recomputed from the source (sessions/tasks); nothing is stored as a number.
abstract final class WeeklyStatsService {
  static WeeklyStats compute({
    required List<StudySession> sessionsInWindow,
    required int completedTasks,
    required Set<String> allSessionLocalDates,
    required LocalDate today,
    int? goalMinutes,
  }) {
    final Map<String?, int> byDiscipline = <String?, int>{};
    for (final StudySession session in sessionsInWindow) {
      byDiscipline.update(
        session.disciplineId,
        (int value) => value + session.minutes,
        ifAbsent: () => session.minutes,
      );
    }

    final List<DisciplineMinutes> minutes =
        byDiscipline.entries
            .map(
              (MapEntry<String?, int> entry) => DisciplineMinutes(
                disciplineId: entry.key,
                minutes: entry.value,
              ),
            )
            .toList()
          ..sort((DisciplineMinutes a, DisciplineMinutes b) {
            final int byMinutes = b.minutes.compareTo(a.minutes);
            if (byMinutes != 0) {
              return byMinutes;
            }
            return (a.disciplineId ?? '').compareTo(b.disciplineId ?? '');
          });

    return WeeklyStats(
      minutesByDiscipline: minutes,
      completedTasks: completedTasks,
      streakDays: computeStreak(allSessionLocalDates, today),
      goalMinutes: goalMinutes,
    );
  }
}
