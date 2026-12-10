import 'package:drift/drift.dart';

import '../../domain/models/enums.dart';
import 'converters/enum_converters.dart';
import 'tables/disciplines.dart';
import 'tables/pomodoro_states.dart';
import 'tables/settings.dart';
import 'tables/study_sessions.dart';
import 'tables/tasks.dart';

part 'database.g.dart';

/// Offline-first SQLite database for Foco (RN3.7).
///
/// Instants are stored as UTC `DateTime` columns (Drift maps them to INTEGER
/// unix timestamps); `local_date` columns keep an explicit `yyyy-MM-dd`
/// snapshot in the app timezone.
@DriftDatabase(
  tables: [Disciplines, Tasks, StudySessions, PomodoroStates, Settings],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
        },
        beforeOpen: (OpeningDetails details) async {
          // SQLite disables foreign keys by default. Enable them per
          // connection so ON DELETE SET NULL fires (RN3.8).
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );
}