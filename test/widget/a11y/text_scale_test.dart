import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foco/data/db/database.dart';
import 'package:foco/data/repositories/discipline_repository.dart';
import 'package:foco/data/repositories/task_repository.dart';
import 'package:foco/domain/models/discipline.dart';
import 'package:foco/domain/models/enums.dart';
import 'package:foco/domain/models/task.dart';
import 'package:foco/features/disciplines/disciplines_screen.dart';
import 'package:foco/features/progress/progress_screen.dart';
import 'package:foco/features/settings/settings_screen.dart';
import 'package:foco/features/tasks/tasks_screen.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;

import '../../support/app_harness.dart';
import '../../support/db.dart';

/// T24 — at 200% font scale the main flows must render without clipping.
void main() {
  setUpAll(tzdata.initializeTimeZones);

  final DateTime now = DateTime.utc(2026, 12, 10, 12);

  Future<void> enlargeText(WidgetTester tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
  }

  testWidgets('task list renders at 200% without overflow', (
    WidgetTester tester,
  ) async {
    await enlargeText(tester);
    final AppDatabase db = createTestDatabase();
    addTearDown(db.close);

    await DisciplineRepository(db).upsert(
      Discipline(
        id: 'd1',
        name: 'Matemática',
        colorValue: 0xFF8C4A2F,
        teacher: 'Profa. Ana',
        createdAt: now,
        updatedAt: now,
      ),
    );
    await TaskRepository(db).upsert(
      Task(
        id: 'long',
        disciplineId: 'd1',
        title:
            'Resolver a lista de exercícios de funções com um título '
            'bastante longo para forçar quebra de linha',
        dueAt: now.subtract(const Duration(days: 1)),
        priority: Priority.high,
        status: TaskStatus.pending,
        createdAt: now,
        updatedAt: now,
      ),
    );

    await tester.pumpWidget(
      buildTestApp(db: db, home: const TasksScreen(), now: now),
    );
    await pumpUntil(tester, find.text('Atrasada'));

    expect(tester.takeException(), isNull);
    await disposeTestApp(tester);
  });

  testWidgets('task form sheet renders at 200% without overflow', (
    WidgetTester tester,
  ) async {
    await enlargeText(tester);
    final AppDatabase db = createTestDatabase();
    addTearDown(db.close);

    await tester.pumpWidget(
      buildTestApp(db: db, home: const TasksScreen(), now: now),
    );
    await pumpUntil(tester, find.text('Tarefa'));
    await tester.tap(find.text('Tarefa'));
    await pumpUntil(tester, find.text('Nova tarefa'));

    expect(tester.takeException(), isNull);
    await disposeTestApp(tester);
  });

  testWidgets('discipline form sheet renders at 200% without overflow', (
    WidgetTester tester,
  ) async {
    await enlargeText(tester);
    final AppDatabase db = createTestDatabase();
    addTearDown(db.close);

    await tester.pumpWidget(
      buildTestApp(db: db, home: const DisciplinesScreen(), now: now),
    );
    await pumpUntil(tester, find.text('Disciplina'));
    await tester.tap(find.text('Disciplina'));
    await pumpUntil(tester, find.text('Nova disciplina'));

    expect(tester.takeException(), isNull);
    await disposeTestApp(tester);
  });

  testWidgets('progress screen renders at 200% without overflow', (
    WidgetTester tester,
  ) async {
    await enlargeText(tester);
    final AppDatabase db = createTestDatabase();
    addTearDown(db.close);

    await tester.pumpWidget(
      buildTestApp(db: db, home: const ProgressScreen(), now: now),
    );
    await pumpUntil(tester, find.text('Meta semanal'));

    expect(tester.takeException(), isNull);
    await disposeTestApp(tester);
  });

  testWidgets('settings screen renders at 200% without overflow', (
    WidgetTester tester,
  ) async {
    await enlargeText(tester);
    final AppDatabase db = createTestDatabase();
    addTearDown(db.close);

    await tester.pumpWidget(
      buildTestApp(db: db, home: const SettingsScreen(), now: now),
    );
    await pumpUntil(tester, find.text('Salvar ajustes'));

    expect(tester.takeException(), isNull);
    await disposeTestApp(tester);
  });
}
