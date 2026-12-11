import 'package:flutter_test/flutter_test.dart';
import 'package:foco/data/db/database.dart';
import 'package:foco/dev/seeder.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../fixtures/seeded_data.dart';
import '../support/db.dart';

void main() {
  setUpAll(tzdata.initializeTimeZones);

  test('enabled seeder inserts coherent demo data and is idempotent', () async {
    final AppDatabase db = createTestDatabase();
    addTearDown(db.close);
    final tz.Location location = tz.getLocation('America/Fortaleza');
    final DateTime now = DateTime.utc(2026, 12, 10, 12);

    final bool seeded = await seedIfEnabled(
      db,
      now: now,
      location: location,
      enabled: true,
    );
    expect(seeded, isTrue);

    final disciplines = await db.select(db.disciplines).get();
    final tasks = await db.select(db.tasks).get();
    final sessions = await db.select(db.studySessions).get();

    expect(
      disciplines.map((d) => d.name).toList()..sort(),
      seededDisciplineNames.toList()..sort(),
    );
    expect(tasks, hasLength(seededTaskTitles.length));
    expect(
      sessions,
      hasLength(seededSessionCount),
    );
    expect(
      sessions.fold<int>(0, (int sum, row) => sum + row.minutes),
      seededTotalMinutes,
    );
    expect(
      sessions.every((row) => row.localDate.length == 10),
      isTrue,
    );
    expect(
      tasks.where((t) => t.completedAt != null),
      hasLength(seededDoneTasks),
    );

    // A second run must not duplicate rows.
    await seedIfEnabled(
      db,
      now: now,
      location: location,
      enabled: true,
    );
    expect(
      await db.select(db.disciplines).get(),
      hasLength(seededDisciplineNames.length),
    );
    expect(await db.select(db.tasks).get(), hasLength(seededTaskTitles.length));
    expect(await db.select(db.studySessions).get(), hasLength(seededSessionCount));
  });
}
