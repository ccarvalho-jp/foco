import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foco/data/db/database.dart';
import 'package:foco/data/repositories/discipline_repository.dart';
import 'package:foco/data/repositories/task_repository.dart';
import 'package:foco/domain/models/discipline.dart';
import 'package:foco/domain/models/enums.dart';
import 'package:foco/domain/models/task.dart';
import 'package:foco/features/disciplines/disciplines_screen.dart';

import '../support/app_harness.dart';
import '../support/db.dart';

void main() {
  final DateTime now = DateTime.utc(2026, 12, 10, 12);

  testWidgets('RN3.8 — deleting a discipline with pending tasks warns and '
      'moves tasks to "Sem disciplina"', (WidgetTester tester) async {
    final AppDatabase db = createTestDatabase();
    addTearDown(db.close);

    await DisciplineRepository(db).upsert(
      Discipline(
        id: 'd1',
        name: 'Física',
        colorValue: 3,
        createdAt: now,
        updatedAt: now,
      ),
    );
    await TaskRepository(db).upsert(
      Task(
        id: 't1',
        disciplineId: 'd1',
        title: 'Relatório',
        priority: Priority.high,
        status: TaskStatus.pending,
        createdAt: now,
        updatedAt: now,
      ),
    );

    await tester.pumpWidget(
      buildTestApp(db: db, home: const DisciplinesScreen(), now: now),
    );
    await pumpUntil(tester, find.text('Física'));

    await tester.tap(find.byType(PopupMenuButton<String>));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('Excluir'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.textContaining('1 tarefa'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Excluir'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Física'), findsNothing);
    final Task? task = await TaskRepository(db).findById('t1');
    expect(task?.disciplineId, isNull);

    await disposeTestApp(tester);
  });
}
