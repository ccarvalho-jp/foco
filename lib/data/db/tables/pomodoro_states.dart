import 'package:drift/drift.dart';

import '../converters/enum_converters.dart';
import 'disciplines.dart';

/// RN3.5 — persisted state of the single active Pomodoro session.
///
/// Row presence means "a session exists". The `CHECK (id = 1)` plus the primary
/// key guarantee at most one row, so two concurrent sessions are impossible at
/// the database level (not just in the UI). Completing or cancelling a session
/// deletes the row.
@DataClassName('PomodoroStateRow')
class PomodoroStates extends Table {
  IntColumn get id => integer().customConstraint('NOT NULL CHECK (id = 1)')();
  TextColumn get disciplineId => text().nullable().references(
    Disciplines,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get phase => text().map(const PomodoroPhaseConverter())();
  TextColumn get status => text().map(const PomodoroStatusConverter())();
  IntColumn get plannedMinutes => integer()();
  DateTimeColumn get phaseStartedAt => dateTime()();
  DateTimeColumn get lastResumedAt => dateTime().nullable()();
  IntColumn get accumulatedSeconds =>
      integer().withDefault(const Constant(0))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  String get tableName => 'pomodoro_state';

  @override
  Set<Column<Object>> get primaryKey => {id};
}
