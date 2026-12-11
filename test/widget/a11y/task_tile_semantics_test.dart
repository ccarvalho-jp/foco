import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foco/data/db/database.dart';
import 'package:foco/data/repositories/discipline_repository.dart';
import 'package:foco/data/repositories/task_repository.dart';
import 'package:foco/domain/models/discipline.dart';
import 'package:foco/domain/models/enums.dart';
import 'package:foco/domain/models/task.dart';
import 'package:foco/features/tasks/tasks_screen.dart';

import '../../support/app_harness.dart';
import '../../support/db.dart';

void main() {
  final DateTime now = DateTime.utc(2026, 12, 10, 12);

  testWidgets('TalkBack reads discipline, title, priority, due and status', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    final AppDatabase db = createTestDatabase();
    addTearDown(db.close);

    await DisciplineRepository(db).upsert(
      Discipline(
        id: 'd1',
        name: 'Cálculo',
        colorValue: 0xFF8C4A2F,
        createdAt: now,
        updatedAt: now,
      ),
    );
    await TaskRepository(db).upsert(
      Task(
        id: 'late',
        disciplineId: 'd1',
        title: 'Lista atrasada',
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
    await pumpUntil(tester, find.text('Lista atrasada'));

    final Finder rowFinder = find.bySemanticsLabel(
      RegExp('Cálculo, Lista atrasada, Alta'),
    );
    final SemanticsNode row = tester.getSemantics(rowFinder);
    expect(row.label, contains('Entrega'));
    expect(row.label, contains('Atrasada'));
    expect(row, containsSemantics(isButton: true, hasTapAction: true));

    final Finder checkboxFinder = find.bySemanticsLabel(
      'Concluir Lista atrasada',
    );
    expect(
      tester.getSemantics(checkboxFinder),
      containsSemantics(hasCheckedState: true, isChecked: false),
    );

    handle.dispose();
    await disposeTestApp(tester);
  });

  testWidgets('a completed task is announced as checked and "Concluída"', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    final AppDatabase db = createTestDatabase();
    addTearDown(db.close);

    await TaskRepository(db).upsert(
      Task(
        id: 'done',
        title: 'Resumo pronto',
        priority: Priority.medium,
        status: TaskStatus.done,
        completedAt: now,
        createdAt: now,
        updatedAt: now,
      ),
    );

    await tester.pumpWidget(
      buildTestApp(db: db, home: const TasksScreen(), now: now),
    );
    await pumpUntil(tester, find.text('Resumo pronto'));

    final SemanticsNode row = tester.getSemantics(
      find.bySemanticsLabel(RegExp('Sem disciplina, Resumo pronto, Média')),
    );
    expect(row.label, contains('Concluída'));

    expect(
      tester.getSemantics(find.bySemanticsLabel('Concluir Resumo pronto')),
      containsSemantics(hasCheckedState: true, isChecked: true),
    );

    handle.dispose();
    await disposeTestApp(tester);
  });

  testWidgets('the overdue badge is not announced twice', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    final AppDatabase db = createTestDatabase();
    addTearDown(db.close);

    await TaskRepository(db).upsert(
      Task(
        id: 'late',
        title: 'Lista atrasada',
        dueAt: now.subtract(const Duration(days: 2)),
        priority: Priority.medium,
        status: TaskStatus.pending,
        createdAt: now,
        updatedAt: now,
      ),
    );

    await tester.pumpWidget(
      buildTestApp(db: db, home: const TasksScreen(), now: now),
    );
    await pumpUntil(tester, find.text('Lista atrasada'));

    // The status lives in the row label; the visual badge is exempt so the
    // exact word "Atrasada" is not exposed as its own node.
    expect(find.bySemanticsLabel('Atrasada'), findsNothing);

    handle.dispose();
    await disposeTestApp(tester);
  });
}
