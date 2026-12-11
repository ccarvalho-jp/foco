import 'package:flutter_test/flutter_test.dart';
import 'package:foco/domain/models/enums.dart';
import 'package:foco/domain/models/pomodoro_session.dart';

void main() {
  final DateTime start = DateTime.utc(2026, 12, 10, 12);

  PomodoroSession session({
    required PomodoroStatus status,
    int accumulatedSeconds = 0,
    DateTime? lastResumedAt,
  }) {
    return PomodoroSession(
      phase: PomodoroPhase.focus,
      status: status,
      plannedMinutes: 25,
      phaseStartedAt: start,
      lastResumedAt: lastResumedAt,
      accumulatedSeconds: accumulatedSeconds,
    );
  }

  test('running: remaining = planned - accumulated - elapsed', () {
    final PomodoroSession s = session(
      status: PomodoroStatus.running,
      accumulatedSeconds: 300, // 5 min
      lastResumedAt: start,
    );
    // 10 minutes later.
    final Duration remaining = s.remaining(
      start.add(const Duration(minutes: 10)),
    );
    expect(remaining, const Duration(minutes: 10)); // 25 - 5 - 10
  });

  test('paused: elapsed since resume is not counted', () {
    final PomodoroSession s = session(
      status: PomodoroStatus.paused,
      accumulatedSeconds: 600, // 10 min
    );
    expect(
      s.remaining(start.add(const Duration(hours: 2))),
      const Duration(minutes: 15),
    );
  });

  test('remaining never goes negative', () {
    final PomodoroSession s = session(
      status: PomodoroStatus.running,
      lastResumedAt: start,
    );
    expect(s.remaining(start.add(const Duration(hours: 1))), Duration.zero);
  });
}
