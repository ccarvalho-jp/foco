import 'package:drift/drift.dart';

import 'disciplines.dart';

/// RN3.5/RN3.9 — one completed focus interval. Only completed focus phases are
/// recorded (Gate 1 decision); breaks and cancelled phases never create rows.
/// `localDate` is a snapshot `yyyy-MM-dd` computed in the app timezone at write
/// time, used for fast streak/week aggregation.
@DataClassName('StudySessionRow')
@TableIndex(name: 'study_sessions_local_date', columns: {#localDate})
class StudySessions extends Table {
  TextColumn get id => text()();
  TextColumn get disciplineId => text().nullable().references(
    Disciplines,
    #id,
    onDelete: KeyAction.setNull,
  )();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime()();
  IntColumn get minutes => integer()();
  TextColumn get localDate => text().withLength(min: 10, max: 10)();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
