import 'package:drift/drift.dart';

/// Single-row settings table (`CHECK (id = 1)`): weekly goal, Pomodoro
/// durations, reminder preferences and a one-per-week celebration flag.
@DataClassName('SettingsRow')
class Settings extends Table {
  IntColumn get id => integer().customConstraint('NOT NULL CHECK (id = 1)')();
  IntColumn get weeklyGoalMinutes => integer().nullable()();
  IntColumn get focusMinutes => integer().withDefault(const Constant(25))();
  IntColumn get breakMinutes => integer().withDefault(const Constant(5))();
  BoolColumn get remindDayBefore =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get remindHourBefore =>
      boolean().withDefault(const Constant(true))();
  IntColumn get dayBeforeOffsetMinutes =>
      integer().withDefault(const Constant(1440))();
  IntColumn get hourBeforeOffsetMinutes =>
      integer().withDefault(const Constant(60))();
  BoolColumn get notificationsEnabled =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get lastCelebratedWeekStart => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
