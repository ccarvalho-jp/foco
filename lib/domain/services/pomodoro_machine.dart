import '../models/enums.dart';
import '../models/pomodoro_session.dart';
import '../models/study_session.dart';

/// Pure state transitions for a single Pomodoro (RN3.5).
abstract final class PomodoroMachine {
  static PomodoroSession start({
    required String? disciplineId,
    required int focusMinutes,
    required DateTime now,
  }) {
    _validateMinutes(focusMinutes);
    return PomodoroSession(
      disciplineId: disciplineId,
      phase: PomodoroPhase.focus,
      status: PomodoroStatus.running,
      plannedMinutes: focusMinutes,
      phaseStartedAt: now.toUtc(),
      lastResumedAt: now.toUtc(),
    );
  }

  static PomodoroSession pause(PomodoroSession current, DateTime now) {
    _requireRunning(current);
    final int elapsed = now.difference(current.lastResumedAt!).inSeconds;
    return _with(
      current,
      status: PomodoroStatus.paused,
      clearLastResumedAt: true,
      accumulatedSeconds:
          current.accumulatedSeconds + elapsed.clamp(0, 1 << 31).toInt(),
    );
  }

  static PomodoroSession resume(PomodoroSession current, DateTime now) {
    if (current.status != PomodoroStatus.paused) {
      throw StateError('Only a paused Pomodoro can resume.');
    }
    return _with(
      current,
      status: PomodoroStatus.running,
      lastResumedAt: now.toUtc(),
    );
  }

  /// Completes the current phase. Only a completed focus produces a study row;
  /// completing a break returns null to clear the active session.
  static ({PomodoroSession? next, StudySession? completedFocus}) complete({
    required PomodoroSession current,
    required DateTime now,
    required int breakMinutes,
    required String studySessionId,
    required String localDate,
  }) {
    if (!isExpired(current, now)) {
      throw StateError('A Pomodoro phase must finish before it is completed.');
    }
    if (current.phase == PomodoroPhase.rest) {
      return (next: null, completedFocus: null);
    }
    _validateMinutes(breakMinutes);
    final DateTime instant = now.toUtc();
    final StudySession completed = StudySession(
      id: studySessionId,
      disciplineId: current.disciplineId,
      startedAt: current.phaseStartedAt.toUtc(),
      endedAt: instant,
      minutes: current.plannedMinutes,
      localDate: localDate,
      createdAt: instant,
    );
    final PomodoroSession rest = PomodoroSession(
      disciplineId: current.disciplineId,
      phase: PomodoroPhase.rest,
      status: PomodoroStatus.running,
      plannedMinutes: breakMinutes,
      phaseStartedAt: instant,
      lastResumedAt: instant,
    );
    return (next: rest, completedFocus: completed);
  }

  /// Recovery keeps a live session if time remains. Expired focus is completed
  /// through [complete], expired break ends the Pomodoro.
  static bool isExpired(PomodoroSession session, DateTime now) =>
      session.remaining(now).inSeconds <= 0;

  static PomodoroSession _with(
    PomodoroSession current, {
    PomodoroStatus? status,
    DateTime? lastResumedAt,
    bool clearLastResumedAt = false,
    int? accumulatedSeconds,
  }) => PomodoroSession(
    disciplineId: current.disciplineId,
    phase: current.phase,
    status: status ?? current.status,
    plannedMinutes: current.plannedMinutes,
    phaseStartedAt: current.phaseStartedAt,
    lastResumedAt: clearLastResumedAt
        ? null
        : (lastResumedAt ?? current.lastResumedAt),
    accumulatedSeconds: accumulatedSeconds ?? current.accumulatedSeconds,
  );

  static void _requireRunning(PomodoroSession session) {
    if (session.status != PomodoroStatus.running ||
        session.lastResumedAt == null) {
      throw StateError('Only a running Pomodoro can pause.');
    }
  }

  static void _validateMinutes(int minutes) {
    if (minutes < 1 || minutes > 180) {
      throw RangeError.range(minutes, 1, 180, 'minutes');
    }
  }
}
