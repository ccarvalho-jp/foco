import 'package:drift/drift.dart';

import '../../domain/models/app_settings.dart';
import '../db/database.dart';
import '../db/mappers.dart';

/// Single-row settings. When the row does not exist yet, reads fall back to
/// defaults (no goal, 25/5, reminders on) and writes create the row.
class SettingsRepository {
  SettingsRepository(this._db);

  final AppDatabase _db;

  Stream<AppSettings> watch() {
    return (_db.select(
      _db.settings,
    )..where((t) => t.id.equals(1))).watchSingleOrNull().map(
      (SettingsRow? row) => row == null ? const AppSettings() : toSettings(row),
    );
  }

  Future<AppSettings> read(DateTime now) async {
    final SettingsRow? row = await (_db.select(
      _db.settings,
    )..where((t) => t.id.equals(1))).getSingleOrNull();
    if (row != null) {
      return toSettings(row);
    }
    await _write(const AppSettings(), now);
    return const AppSettings();
  }

  Future<void> update(AppSettings settings, DateTime now) =>
      _write(settings, now);

  Future<void> _write(AppSettings settings, DateTime now) {
    return _db
        .into(_db.settings)
        .insertOnConflictUpdate(
          SettingsCompanion.insert(
            id: const Value<int>(1),
            weeklyGoalMinutes: Value<int?>(settings.weeklyGoalMinutes),
            focusMinutes: Value<int>(settings.focusMinutes),
            breakMinutes: Value<int>(settings.breakMinutes),
            remindDayBefore: Value<bool>(settings.remindDayBefore),
            remindHourBefore: Value<bool>(settings.remindHourBefore),
            dayBeforeOffsetMinutes: Value<int>(settings.dayBeforeOffsetMinutes),
            hourBeforeOffsetMinutes: Value<int>(
              settings.hourBeforeOffsetMinutes,
            ),
            notificationsEnabled: Value<bool>(settings.notificationsEnabled),
            lastCelebratedWeekStart: Value<DateTime?>(
              settings.lastCelebratedWeekStart,
            ),
            updatedAt: now,
          ),
        );
  }
}
