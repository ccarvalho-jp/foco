import 'package:flutter_test/flutter_test.dart';
import 'package:foco/core/errors.dart';
import 'package:foco/data/db/database.dart';
import 'package:foco/data/repositories/discipline_repository.dart';
import 'package:foco/data/repositories/pomodoro_repository.dart';
import 'package:foco/data/repositories/settings_repository.dart';
import 'package:foco/data/repositories/study_session_repository.dart';
import 'package:foco/data/repositories/task_repository.dart';
import 'package:foco/domain/models/app_settings.dart';
import 'package:foco/domain/models/discipline.dart';
import 'package:foco/domain/models/enums.dart';
import 'package:foco/domain/models/pomodoro_session.dart';
import 'package:foco/domain/models/study_session.dart';
import 'package:foco/domain/models/task.dart';

import '../support/db.dart';

void main() {
  late AppDatabase db;
  late DisciplineRepository disciplines;
  late TaskRepository tasks;
  late StudySessionRepository sessions;
  late SettingsRepository settings;
  late PomodoroRepository pomodoro;
  final DateTime now = DateTime.utc(2026, 12, 10, 12);

  setUp(() {
    db = createTestDatabase();
    disciplines = DisciplineRepository(db);
    tasks = TaskRepository(db);
    sessions = StudySessionRepository(db);
    settings = SettingsRepository(db);
    pomodoro = PomodoroRepository(db);
  });

  tearDown(() async => db.close());

  test('countPendingTasks ignores completed tasks', () async {
    await disciplines.upsert(
      Discipline(
        id: 'd1',
        name: 'Cálculo',
        colorValue: 1,
        createdAt: now,
        updatedAt: now,
      ),
    );
    await tasks.upsert(
      Task(
        id: 't1',
        disciplineId: 'd1',
        title: 'Lista 1',
        priority: Priority.medium,
        status: TaskStatus.pending,
        createdAt: now,
        updatedAt: now,
      ),
    );
    await tasks.upsert(
      Task(
        id: 't2',
        disciplineId: 'd1',
        title: 'Prova',
        priority: Priority.high,
        status: TaskStatus.done,
        completedAt: now,
        createdAt: now,
        updatedAt: now,
      ),
    );

    expect(await disciplines.countPendingTasks('d1'), 1);
  });

  test('deleting a discipline moves its tasks to "Sem disciplina"', () async {
    await disciplines.upsert(
      Discipline(
        id: 'd1',
        name: 'Física',
        colorValue: 2,
        createdAt: now,
        updatedAt: now,
      ),
    );
    await tasks.upsert(
      Task(
        id: 't1',
        disciplineId: 'd1',
        title: 'Relatório',
        priority: Priority.low,
        status: TaskStatus.pending,
        createdAt: now,
        updatedAt: now,
      ),
    );

    await disciplines.delete('d1');

    final List<Task> all = await tasks.watchAll().first;
    expect(all.single.disciplineId, isNull);
    expect(await disciplines.all(), isEmpty);
  });

  test('study sessions are grouped by local date and window', () async {
    await sessions.insert(
      StudySession(
        id: 's1',
        disciplineId: null,
        startedAt: now,
        endedAt: now.add(const Duration(minutes: 25)),
        minutes: 25,
        localDate: '2026-12-10',
        createdAt: now,
      ),
    );
    await sessions.insert(
      StudySession(
        id: 's2',
        disciplineId: null,
        startedAt: now.subtract(const Duration(days: 1)),
        endedAt: now.subtract(const Duration(days: 1)),
        minutes: 25,
        localDate: '2026-12-09',
        createdAt: now,
      ),
    );

    final Set<String> dates = await sessions.allLocalDates();
    expect(dates, <String>{'2026-12-10', '2026-12-09'});

    final List<StudySession> window = await sessions.inWindow(
      DateTime.utc(2026, 12, 10),
      DateTime.utc(2026, 12, 11),
    );
    expect(window.single.id, 's1');
  });

  test('settings fall back to defaults and persist updates', () async {
    final AppSettings defaults = await settings.read(now);
    expect(defaults.focusMinutes, 25);
    expect(defaults.weeklyGoalMinutes, isNull);

    await settings.update(defaults.copyWith(weeklyGoalMinutes: () => 600), now);
    final AppSettings updated = await settings.read(now);
    expect(updated.weeklyGoalMinutes, 600);
  });

  test('only one Pomodoro session can be active at a time', () async {
    final PomodoroSession session = PomodoroSession(
      phase: PomodoroPhase.focus,
      status: PomodoroStatus.running,
      plannedMinutes: 25,
      phaseStartedAt: now,
      lastResumedAt: now,
    );
    await pomodoro.start(session, now);

    await expectLater(
      pomodoro.start(session, now),
      throwsA(isA<SessionAlreadyActive>()),
    );

    await pomodoro.clear();
    expect(await pomodoro.current(), isNull);
  });
}
