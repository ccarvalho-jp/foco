import 'dart:async';

import 'package:timezone/timezone.dart' as tz;

import '../../core/clock.dart';
import '../../core/ids.dart';
import '../../core/time/local_date.dart';
import '../../data/repositories/pomodoro_repository.dart';
import '../../data/repositories/settings_repository.dart';
import '../../data/repositories/study_session_repository.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/pomodoro_session.dart';
import '../../domain/services/pomodoro_machine.dart';
import 'foreground_service.dart';

/// Orchestrates the pure Pomodoro machine with persistence and Android service.
class PomodoroController {
  PomodoroController({
    required PomodoroRepository pomodoroRepository,
    required StudySessionRepository studySessionRepository,
    required SettingsRepository settingsRepository,
    required AppClock clock,
    required tz.Location location,
    required PomodoroForegroundService foregroundService,
  }) : _pomodoros = pomodoroRepository,
       _studySessions = studySessionRepository,
       _settings = settingsRepository,
       _clock = clock,
       _location = location,
       _foreground = foregroundService {
    PomodoroForegroundService.onAction = _onForegroundAction;
  }

  final PomodoroRepository _pomodoros;
  final StudySessionRepository _studySessions;
  final SettingsRepository _settings;
  final AppClock _clock;
  final tz.Location _location;
  final PomodoroForegroundService _foreground;

  DateTime get _now => _clock.now().toUtc();

  Future<void> start({String? disciplineId}) async {
    final DateTime now = _now;
    final settings = await _settings.read(now);
    final PomodoroSession session = PomodoroMachine.start(
      disciplineId: disciplineId,
      focusMinutes: settings.focusMinutes,
      now: now,
    );
    await _pomodoros.start(session, now);
    await _showService(session, now);
  }

  Future<void> pause() async {
    final DateTime now = _now;
    final PomodoroSession? current = await _pomodoros.current();
    if (current == null) return;
    final PomodoroSession paused = PomodoroMachine.pause(current, now);
    await _pomodoros.update(paused, now);
    await _showService(paused, now);
  }

  Future<void> resume() async {
    final DateTime now = _now;
    final PomodoroSession? current = await _pomodoros.current();
    if (current == null) return;
    final PomodoroSession running = PomodoroMachine.resume(current, now);
    await _pomodoros.update(running, now);
    await _showService(running, now);
  }

  Future<void> completePhase() async {
    final DateTime now = _now;
    final PomodoroSession? current = await _pomodoros.current();
    if (current == null) return;
    final settings = await _settings.read(now);
    final result = PomodoroMachine.complete(
      current: current,
      now: now,
      breakMinutes: settings.breakMinutes,
      studySessionId: newId(),
      localDate: LocalDate.from(now, _location).iso,
    );
    final completed = result.completedFocus;
    if (completed != null) {
      await _studySessions.insert(completed);
    }
    final PomodoroSession? next = result.next;
    if (next == null) {
      await _pomodoros.clear();
      await _foreground.stop();
      return;
    }
    await _pomodoros.update(next, now);
    await _showService(next, now);
  }

  /// Cancelling never records a partial focus interval.
  Future<void> cancel() async {
    await _pomodoros.clear();
    await _foreground.stop();
  }

  /// Reconciles persisted wall-clock state after process death/app restart.
  Future<void> recover() async {
    final DateTime now = _now;
    final PomodoroSession? current = await _pomodoros.current();
    if (current == null) {
      return;
    }
    if (PomodoroMachine.isExpired(current, now)) {
      await completePhase();
      return;
    }
    await _showService(current, now);
  }

  Future<void> _showService(PomodoroSession session, DateTime now) {
    final Duration remaining = session.remaining(now);
    final DateTime deadline = now.add(remaining);
    final bool paused = session.status == PomodoroStatus.paused;
    final String phase = session.phase == PomodoroPhase.focus
        ? 'Foco'
        : 'Pausa';
    return _foreground.start(
      title: 'Foco • $phase',
      deadline: deadline,
      now: now,
      paused: paused,
    );
  }

  void _onForegroundAction(String action) {
    switch (action) {
      case 'pause':
        unawaited(pause());
      case 'resume':
        unawaited(resume());
      case 'stop':
        unawaited(cancel());
    }
  }
}
