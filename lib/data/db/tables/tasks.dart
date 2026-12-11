import 'package:drift/drift.dart';

import '../converters/enum_converters.dart';
import 'disciplines.dart';

/// RN3.2/RN3.3 — a task. `dueAt` is optional (Gate 1 decision): a task without
/// a deadline is never overdue and never schedules reminders. Deleting a
/// discipline moves its tasks to "Sem disciplina" via `ON DELETE SET NULL`.
@DataClassName('TaskRow')
@TableIndex(name: 'tasks_due_at', columns: {#dueAt})
class Tasks extends Table {
  TextColumn get id => text()();
  TextColumn get disciplineId => text().nullable().references(
    Disciplines,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get title => text().withLength(min: 1, max: 120)();
  DateTimeColumn get dueAt => dateTime().nullable()();
  TextColumn get priority => text().map(const PriorityConverter())();
  TextColumn get status => text().map(const TaskStatusConverter())();
  DateTimeColumn get completedAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
