import 'package:drift/drift.dart';

import '../../core/errors.dart';
import '../../domain/models/pomodoro_session.dart';
import '../db/database.dart';
import '../db/mappers.dart';

/// RN3.5 — the single active Pomodoro session (at most one row).
class PomodoroRepository {
  PomodoroRepository(this._db);

  final AppDatabase _db;

  Stream<PomodoroSession?> watchActive() {
    return (_db.select(_db.pomodoroStates)
          ..where((t) => t.id.equals(1)))
        .watchSingleOrNull()
        .map((PomodoroStateRow? row) =>
            row == null ? null : toPomodoroSession(row));
  }

  Future<PomodoroSession?> current() async {
    final PomodoroStateRow? row = await (_db.select(_db.pomodoroStates)
          ..where((t) => t.id.equals(1)))
        .getSingleOrNull();
    return row == null ? null : toPomodoroSession(row);
  }

  /// Starts a session. Throws [SessionAlreadyActive] when one is already active
  /// (the DB `CHECK(id=1)`/PK is the second line of defence).
  Future<void> start(PomodoroSession session, DateTime now) async {
    if (await current() != null) {
      throw const SessionAlreadyActive();
    }
    await _db.into(_db.pomodoroStates).insert(_companion(session, now));
  }

  Future<void> update(PomodoroSession session, DateTime now) {
    return (_db.update(_db.pomodoroStates)
          ..where((t) => t.id.equals(1)))
        .write(_companion(session, now));
  }

  Future<void> clear() {
    return (_db.delete(_db.pomodoroStates)
          ..where((t) => t.id.equals(1)))
        .go();
  }

  PomodoroStatesCompanion _companion(PomodoroSession s, DateTime now) {
    return PomodoroStatesCompanion.insert(
      id: const Value<int>(1),
      disciplineId: Value<String?>(s.disciplineId),
      phase: s.phase,
      status: s.status,
      plannedMinutes: s.plannedMinutes,
      phaseStartedAt: s.phaseStartedAt,
      lastResumedAt: Value<DateTime?>(s.lastResumedAt),
      accumulatedSeconds: Value<int>(s.accumulatedSeconds),
      updatedAt: now,
    );
  }
}