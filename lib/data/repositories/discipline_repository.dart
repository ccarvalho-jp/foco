import 'package:drift/drift.dart';

import '../../domain/models/discipline.dart';
import '../../domain/models/enums.dart';
import '../../domain/services/text_normalization.dart';
import '../db/converters/enum_converters.dart';
import '../db/database.dart';
import '../db/mappers.dart';

/// RN3.1/RN3.8 — disciplines and the "pending tasks" count used to gate
/// deletion.
class DisciplineRepository {
  DisciplineRepository(this._db);

  final AppDatabase _db;

  Stream<List<Discipline>> watchAll() {
    return _db.select(_db.disciplines).watch().map((List<DisciplineRow> rows) {
      return rows.map(toDiscipline).toList()
        ..sort((Discipline a, Discipline b) =>
            compareNormalized(a.name, b.name));
    });
  }

  Future<List<Discipline>> all() async {
    final List<DisciplineRow> rows = await _db.select(_db.disciplines).get();
    return rows.map(toDiscipline).toList()
      ..sort((Discipline a, Discipline b) => compareNormalized(a.name, b.name));
  }

  Future<void> upsert(Discipline discipline) {
    return _db.into(_db.disciplines).insertOnConflictUpdate(
          DisciplinesCompanion.insert(
            id: discipline.id,
            name: discipline.name,
            color: discipline.colorValue,
            teacher: Value<String?>(discipline.teacher),
            createdAt: discipline.createdAt,
            updatedAt: discipline.updatedAt,
          ),
        );
  }

  /// Number of not-completed tasks linked to [disciplineId].
  Future<int> countPendingTasks(String disciplineId) async {
    final Expression<int> count = _db.tasks.id.count();
    final String done = const TaskStatusConverter().toSql(TaskStatus.done);
    final query = _db.selectOnly(_db.tasks)
      ..addColumns(<Expression<Object>>[count])
      ..where(
        _db.tasks.disciplineId.equals(disciplineId) &
            _db.tasks.status.equals(done).not(),
      );
    final row = await query.getSingle();
    return row.read(count) ?? 0;
  }

  /// Deletes the discipline; linked tasks/sessions fall into "Sem disciplina"
  /// through `ON DELETE SET NULL` (RN3.8).
  Future<void> delete(String id) {
    return (_db.delete(_db.disciplines)
          ..where((t) => t.id.equals(id)))
        .go();
  }
}