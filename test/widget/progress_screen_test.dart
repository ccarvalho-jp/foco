import 'package:flutter_test/flutter_test.dart';
import 'package:foco/data/db/database.dart';
import 'package:foco/features/progress/progress_screen.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;

import '../support/app_harness.dart';
import '../support/db.dart';

void main() {
  setUpAll(tzdata.initializeTimeZones);

  testWidgets('empty week explains goal and has no invented data',
      (WidgetTester tester) async {
    final AppDatabase db = createTestDatabase();
    addTearDown(db.close);
    final DateTime now = DateTime.utc(2026, 12, 10, 12);

    await tester.pumpWidget(
      buildTestApp(db: db, home: const ProgressScreen(), now: now),
    );
    await pumpUntil(tester, find.text('Meta semanal'));

    expect(find.text('Defina uma meta semanal nos Ajustes.'), findsOneWidget);
    expect(find.text('Nenhuma sessão de foco concluída nesta semana.'),
        findsOneWidget);
    expect(find.text('0 min'), findsOneWidget);

    await disposeTestApp(tester);
  });
}
