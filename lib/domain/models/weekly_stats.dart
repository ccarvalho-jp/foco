/// Minutes studied in one discipline (or "Sem disciplina" when id is null)
/// within the current week.
class DisciplineMinutes {
  const DisciplineMinutes({this.disciplineId, required this.minutes});

  final String? disciplineId;
  final int minutes;
}

/// RN3.9 — weekly aggregates shown on the Progress screen.
class WeeklyStats {
  const WeeklyStats({
    required this.minutesByDiscipline,
    required this.completedTasks,
    required this.streakDays,
    this.goalMinutes,
  });

  final List<DisciplineMinutes> minutesByDiscipline;
  final int completedTasks;
  final int streakDays;
  final int? goalMinutes;

  int get totalMinutes => minutesByDiscipline.fold(
    0,
    (int sum, DisciplineMinutes m) => sum + m.minutes,
  );

  /// 0..1 progress toward the weekly goal, or null when no goal is set.
  double? get goalProgress {
    final int? goal = goalMinutes;
    if (goal == null || goal <= 0) {
      return null;
    }
    return totalMinutes / goal;
  }
}
