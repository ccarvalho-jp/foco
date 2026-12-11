import 'package:flutter_test/flutter_test.dart';
import 'package:foco/data/db/database.dart';
import 'package:foco/data/repositories/discipline_repository.dart';
import 'package:foco/data/repositories/task_repository.dart';
import 'package:foco/domain/models/discipline.dart';
import 'package:foco/domain/models/enums.dart';
import 'package:foco/domain/models/task.dart';
import 'package:foco/features/tasks/tasks_screen.dart';

import '../support/app_harness.dart';
import '../support/db.dart';

void main() {
  final DateTime now = DateTime.utc(2026, 12, 10, 12);

  testWidgets('overdue task shows first with an "Atrasada" badge', (
    WidgetTester tester,
  ) async {
    final AppDatabase db = createTestDatabase();
    addTearDown(db.close);

    await DisciplineRepository(db).upsert(
      Discipline(
        id: 'd1',
        name: 'Cálculo',
        colorValue: 0xFFB4451E,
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
        priority: Priority.medium,
        status: TaskStatus.pending,
        createdAt: now,
        updatedAt: now,
      ),
    );
    await TaskRepository(db).upsert(
      Task(
        id: 'future',
        disciplineId: 'd1',
        title: 'Leitura futura',
        dueAt: now.add(const Duration(days: 2)),
        priority: Priority.low,
        status: TaskStatus.pending,
        createdAt: now,
        updatedAt: now,
      ),
    );

    await tester.pumpWidget(
      buildTestApp(db: db, home: const TasksScreen(), now: now),
    );
    await pumpUntil(tester, find.text('Lista atrasada'));

    expect(find.text('Atrasada'), findsOneWidget);

    final double overdueY = tester.getTopLeft(find.text('Lista atrasada')).dy;
    final double futureY = tester.getTopLeft(find.text('Leitura futura')).dy;
    expect(overdueY, lessThan(futureY));

    await disposeTestApp(tester);
  });

  testWidgets('a task without a deadline is never marked overdue', (
    WidgetTester tester,
  ) async {
    final AppDatabase db = createTestDatabase();
    addTearDown(db.close);

    await TaskRepository(db).upsert(
      Task(
        id: 'nodue',
        title: 'Ler capítulo',
        priority: Priority.medium,
        status: TaskStatus.pending,
        createdAt: now,
        updatedAt: now,
      ),
    );

    await tester.pumpWidget(
      buildTestApp(db: db, home: const TasksScreen(), now: now),
    );
    await pumpUntil(tester, find.text('Ler capítulo'));

    expect(find.text('Ler capítulo'), findsOneWidget);
    expect(find.text('Atrasada'), findsNothing);
    expect(find.textContaining('Sem disciplina'), findsNothing);

    await disposeTestApp(tester);
  });
}
