import 'enums.dart';

/// RN3.5 — persisted state of the single active Pomodoro session.
class PomodoroSession {
  const PomodoroSession({
    this.disciplineId,
    required this.phase,
    required this.status,
    required this.plannedMinutes,
    required this.phaseStartedAt,
    this.lastResumedAt,
    this.accumulatedSeconds = 0,
  });

  final String? disciplineId;
  final PomodoroPhase phase;
  final PomodoroStatus status;
  final int plannedMinutes;
  final DateTime phaseStartedAt;
  final DateTime? lastResumedAt;
  final int accumulatedSeconds;

  bool get isRunning => status == PomodoroStatus.running;

  /// Remaining time of the current phase, computed from the wall clock so it
  /// survives backgrounding and process death.
  Duration remaining(DateTime now) {
    final Duration planned = Duration(minutes: plannedMinutes);
    final Duration used = status == PomodoroStatus.running
        ? Duration(seconds: accumulatedSeconds) +
              now.difference(lastResumedAt ?? now)
        : Duration(seconds: accumulatedSeconds);
    final Duration remaining = planned - used;
    return remaining.isNegative ? Duration.zero : remaining;
  }
}
