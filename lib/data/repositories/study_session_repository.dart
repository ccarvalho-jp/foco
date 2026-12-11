import 'package:drift/drift.dart';

import '../../domain/models/study_session.dart';
import '../db/database.dart';
import '../db/mappers.dart';

/// RN3.5/RN3.9 — completed focus sessions and the aggregates the Progress
/// screen and streak need.
class StudySessionRepository {
  StudySessionRepository(this._db);

  final AppDatabase _db;

  Future<void> insert(StudySession session) {
    return _db
        .into(_db.studySessions)
        .insert(
          StudySessionsCompanion.insert(
            id: session.id,
            disciplineId: Value<String?>(session.disciplineId),
            startedAt: session.startedAt,
            endedAt: session.endedAt,
            minutes: session.minutes,
            localDate: session.localDate,
            createdAt: session.createdAt,
          ),
        );
  }

  Stream<List<StudySession>> watchInWindow(DateTime start, DateTime end) {
    final query = _db.select(_db.studySessions)
      ..where(
        (t) =>
            t.endedAt.isBiggerOrEqualValue(start) &
            t.endedAt.isSmallerThanValue(end),
      );
    return query.watch().map(
      (List<StudySessionRow> rows) => rows.map(toStudySession).toList(),
    );
  }

  Stream<List<StudySession>> watchAll() => _db
      .select(_db.studySessions)
      .watch()
      .map((rows) => rows.map(toStudySession).toList());

  Future<List<StudySession>> inWindow(DateTime start, DateTime end) async {
    final query = _db.select(_db.studySessions)
      ..where(
        (t) =>
            t.endedAt.isBiggerOrEqualValue(start) &
            t.endedAt.isSmallerThanValue(end),
      );
    final List<StudySessionRow> rows = await query.get();
    return rows.map(toStudySession).toList();
  }

  /// Distinct `yyyy-MM-dd` local dates across all history (streak input).
  Future<Set<String>> allLocalDates() async {
    final query = _db.selectOnly(_db.studySessions, distinct: true)
      ..addColumns(<Expression<Object>>[_db.studySessions.localDate]);
    final rows = await query.get();
    return rows
        .map((r) => r.read<String>(_db.studySessions.localDate))
        .whereType<String>()
        .toSet();
  }
}
