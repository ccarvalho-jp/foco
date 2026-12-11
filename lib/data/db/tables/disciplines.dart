import 'package:drift/drift.dart';

/// RN3.1 — a discipline has a name, a color (identity across the UI) and an
/// optional teacher.
@DataClassName('DisciplineRow')
@TableIndex(name: 'disciplines_name', columns: {#name})
class Disciplines extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().withLength(min: 1, max: 60)();
  IntColumn get color => integer()();
  TextColumn get teacher => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
