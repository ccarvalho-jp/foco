import 'package:flutter_test/flutter_test.dart';
import 'package:foco/data/db/database.dart';
import 'package:foco/dev/seeder.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../support/db.dart';

void main() {
  setUpAll(tzdata.initializeTimeZones);

  group('seeder guard', () {
    test('release build with no SEED define never enables seeding', () {
      expect(
        resolveSeedEnabled(debugMode: false, dartDefine: false),
        isFalse,
      );
    });

    test('debug build or SEED=true enables seeding', () {
      expect(resolveSeedEnabled(debugMode: true, dartDefine: false), isTrue);
      expect(resolveSeedEnabled(debugMode: false, dartDefine: true), isTrue);
    });

    test('disabled seeder writes nothing to the database', () async {
      final AppDatabase db = createTestDatabase();
      addTearDown(db.close);

      final bool seeded = await seedIfEnabled(
        db,
        now: DateTime.utc(2026, 12, 10, 12),
        location: tz.getLocation('America/Fortaleza'),
        enabled: false,
      );

      expect(seeded, isFalse);
      expect(await db.select(db.disciplines).get(), isEmpty);
      expect(await db.select(db.tasks).get(), isEmpty);
      expect(await db.select(db.studySessions).get(), isEmpty);
    });
  });
}
