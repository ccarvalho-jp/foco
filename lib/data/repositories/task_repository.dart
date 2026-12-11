import 'package:drift/drift.dart';

import '../../domain/models/task.dart';
import '../db/database.dart';
import '../db/mappers.dart';

/// RN3.2 — tasks CRUD. Ordering/overdue is derived by the presentation layer
/// through `TaskOrdering` and the injected clock.
class TaskRepository {
  TaskRepository(this._db);

  final AppDatabase _db;

  Stream<List<Task>> watchAll() {
    return _db
        .select(_db.tasks)
        .watch()
        .map((List<TaskRow> rows) => rows.map(toTask).toList());
  }

  Future<List<Task>> all() async {
    final List<TaskRow> rows = await _db.select(_db.tasks).get();
    return rows.map(toTask).toList();
  }

  Future<Task?> findById(String id) async {
    final TaskRow? row = await (_db.select(
      _db.tasks,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    return row == null ? null : toTask(row);
  }

  Future<void> upsert(Task task) {
    return _db
        .into(_db.tasks)
        .insertOnConflictUpdate(
          TasksCompanion.insert(
            id: task.id,
            disciplineId: Value<String?>(task.disciplineId),
            title: task.title,
            dueAt: Value<DateTime?>(task.dueAt),
            priority: task.priority,
            status: task.status,
            completedAt: Value<DateTime?>(task.completedAt),
            createdAt: task.createdAt,
            updatedAt: task.updatedAt,
          ),
        );
  }

  Future<void> delete(String id) {
    return (_db.delete(_db.tasks)..where((t) => t.id.equals(id))).go();
  }
}
