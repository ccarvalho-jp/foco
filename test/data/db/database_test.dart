import 'package:drift/drift.dart' hide isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:foco/data/db/database.dart';
import 'package:foco/domain/models/enums.dart';

import '../../support/db.dart';

void main() {
  late AppDatabase db;
  final DateTime now = DateTime.utc(2026, 12, 10, 12);

  setUp(() {
    db = createTestDatabase();
  });

  tearDown(() async {
    await db.close();
  });

  test('schema opens at version 1', () {
    expect(db.schemaVersion, 1);
  });

  test('deleting a discipline sets task/session discipline_id to NULL',
      () async {
    await db.into(db.disciplines).insert(
          DisciplinesCompanion.insert(
            id: 'd1',
            name: 'Cálculo',
            color: 0xFFB4451E,
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.tasks).insert(
          TasksCompanion.insert(
            id: 't1',
            disciplineId: const Value<String>('d1'),
            title: 'Lista 1',
            dueAt: Value<DateTime>(now.add(const Duration(days: 1))),
            priority: Priority.high,
            status: TaskStatus.pending,
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.studySessions).insert(
          StudySessionsCompanion.insert(
            id: 's1',
            disciplineId: const Value<String>('d1'),
            startedAt: now,
            endedAt: now.add(const Duration(minutes: 25)),
            minutes: 25,
            localDate: '2026-12-10',
            createdAt: now,
          ),
        );

    await (db.delete(db.disciplines)..where((t) => t.id.equals('d1'))).go();

    final task = await db.select(db.tasks).getSingle();
    final session = await db.select(db.studySessions).getSingle();
    expect(task.disciplineId, isNull);
    expect(session.disciplineId, isNull);
  });

  test('a task without dueAt is allowed (dueAt optional)', () async {
    await db.into(db.tasks).insert(
          TasksCompanion.insert(
            id: 't2',
            title: 'Ler capítulo 3',
            priority: Priority.medium,
            status: TaskStatus.pending,
            createdAt: now,
            updatedAt: now,
          ),
        );

    final task = await db.select(db.tasks).getSingle();
    expect(task.dueAt, isNull);
  });

  test('pomodoro_state allows at most one row', () async {
    PomodoroStatesCompanion row(int id) => PomodoroStatesCompanion.insert(
          id: Value<int>(id),
          phase: PomodoroPhase.focus,
          status: PomodoroStatus.running,
          plannedMinutes: 25,
          phaseStartedAt: now,
          updatedAt: now,
        );

    await db.into(db.pomodoroStates).insert(row(1));

    await expectLater(
      db.into(db.pomodoroStates).insert(row(2)),
      throwsA(anything),
    );
  });

  test('enum converters round-trip stable database strings', () async {
    await db.customStatement(
      "INSERT INTO disciplines (id, name, color, created_at, updated_at) VALUES ('d2', 'Física', 1, 0, 0)",
    );
    await db.customStatement(
      'INSERT INTO tasks '
      '(id, discipline_id, title, due_at, priority, status, created_at, updated_at) '
      "VALUES ('t3', 'd2', 'Prova', 0, 'HIGH', 'IN_PROGRESS', 0, 0)",
    );

    final row = await db.select(db.tasks).getSingle();
    expect(row.priority, Priority.high);
    expect(row.status, TaskStatus.inProgress);

    final raw = await db
        .customSelect("SELECT priority, status FROM tasks WHERE id = 't3'")
        .getSingle();
    expect(raw.data['priority'], 'HIGH');
    expect(raw.data['status'], 'IN_PROGRESS');
  });
}