import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foco/data/db/database.dart';
import 'package:foco/data/repositories/settings_repository.dart';
import 'package:foco/features/settings/settings_screen.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;

import '../support/app_harness.dart';
import '../support/db.dart';

void main() {
  setUpAll(tzdata.initializeTimeZones);

  testWidgets('weekly goal converts half hours to integer minutes',
      (WidgetTester tester) async {
    // Tall surface so the whole form (and its save button) is hit-testable.
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final AppDatabase db = createTestDatabase();
    addTearDown(db.close);
    final DateTime now = DateTime.utc(2026, 12, 10, 12);

    await tester.pumpWidget(
      buildTestApp(db: db, home: const SettingsScreen(), now: now),
    );
    await pumpUntil(tester, find.text('Horas por semana'));

    await tester.enterText(find.byType(TextField).first, '2.5');
    final Finder saveButton = find.widgetWithText(FilledButton, 'Salvar ajustes');
    await tester.ensureVisible(saveButton);
    await tester.pump();
    await tester.tap(saveButton);
    await pumpUntil(tester, find.text('Ajustes salvos.'));

    final settings = await SettingsRepository(db).read(now);
    expect(settings.weeklyGoalMinutes, 150);

    await disposeTestApp(tester);
  });
}
