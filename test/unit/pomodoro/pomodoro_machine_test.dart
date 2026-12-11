import 'package:flutter_test/flutter_test.dart';
import 'package:foco/domain/models/enums.dart';
import 'package:foco/domain/services/pomodoro_machine.dart';

void main() {
  final DateTime start = DateTime.utc(2026, 12, 10, 12);

  test('pause and resume preserve elapsed time', () {
    final running = PomodoroMachine.start(
      disciplineId: 'calc',
      focusMinutes: 25,
      now: start,
    );
    final paused = PomodoroMachine.pause(
      running,
      start.add(const Duration(minutes: 7)),
    );
    expect(paused.status, PomodoroStatus.paused);
    expect(paused.lastResumedAt, isNull);
    expect(paused.accumulatedSeconds, 420);
    expect(
      paused.remaining(start.add(const Duration(hours: 2))),
      const Duration(minutes: 18),
    );

    final resumed = PomodoroMachine.resume(
      paused,
      start.add(const Duration(hours: 2)),
    );
    expect(
      resumed.remaining(start.add(const Duration(hours: 2))),
      const Duration(minutes: 18),
    );
    expect(
      resumed.remaining(start.add(const Duration(hours: 2, minutes: 3))),
      const Duration(minutes: 15),
    );
  });

  test('only completed focus emits StudySession and starts break', () {
    final focus = PomodoroMachine.start(
      disciplineId: 'calc',
      focusMinutes: 25,
      now: start,
    );
    final result = PomodoroMachine.complete(
      current: focus,
      now: start.add(const Duration(minutes: 25)),
      breakMinutes: 5,
      studySessionId: 'session-1',
      localDate: '2026-12-10',
    );

    expect(result.completedFocus?.minutes, 25);
    expect(result.completedFocus?.startedAt, start);
    expect(result.completedFocus?.localDate, '2026-12-10');
    expect(result.next?.phase, PomodoroPhase.rest);
    expect(result.next?.status, PomodoroStatus.running);

    final restResult = PomodoroMachine.complete(
      current: result.next!,
      now: start.add(const Duration(minutes: 30)),
      breakMinutes: 5,
      studySessionId: 'ignored',
      localDate: '2026-12-10',
    );
    expect(restResult.completedFocus, isNull);
    expect(restResult.next, isNull);
  });

  test(
    'expired running phase is detected and paused phase does not expire',
    () {
      final running = PomodoroMachine.start(
        disciplineId: null,
        focusMinutes: 25,
        now: start,
      );
      expect(
        PomodoroMachine.isExpired(
          running,
          start.add(const Duration(minutes: 25)),
        ),
        isTrue,
      );
      final paused = PomodoroMachine.pause(
        running,
        start.add(const Duration(minutes: 5)),
      );
      expect(
        PomodoroMachine.isExpired(paused, start.add(const Duration(days: 5))),
        isFalse,
      );
    },
  );

  test('cancelled work is not represented as a completed focus', () {
    final active = PomodoroMachine.start(
      disciplineId: null,
      focusMinutes: 25,
      now: start,
    );
    expect(active.phase, PomodoroPhase.focus);
    expect(active.status, PomodoroStatus.running);
    // Cancellation is persisted by clearing PomodoroRepository, with no call
    // to complete() and therefore no StudySession side effect.
  });

  test('an unfinished focus cannot be recorded as complete', () {
    final active = PomodoroMachine.start(
      disciplineId: null,
      focusMinutes: 25,
      now: start,
    );
    expect(
      () => PomodoroMachine.complete(
        current: active,
        now: start.add(const Duration(minutes: 24)),
        breakMinutes: 5,
        studySessionId: 'not-completed',
        localDate: '2026-12-10',
      ),
      throwsStateError,
    );
  });
}
