import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foco/app/app.dart';
import 'package:foco/app/providers.dart';
import 'package:foco/data/db/database.dart';

import 'support/app_harness.dart';
import 'support/db.dart';
import 'support/fake_notification_scheduler.dart';

void main() {
  testWidgets('app boots on the Hoje tab with the four destinations', (
    WidgetTester tester,
  ) async {
    final AppDatabase db = createTestDatabase();
    addTearDown(db.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: <Override>[
          databaseProvider.overrideWithValue(db),
          minuteTickProvider.overrideWith(
            (Ref ref) => const Stream<void>.empty(),
          ),
          notificationSchedulerProvider.overrideWithValue(
            FakeNotificationScheduler(),
          ),
        ],
        child: const FocoApp(),
      ),
    );
    await pumpUntil(tester, find.text('Nenhuma tarefa ainda'));

    expect(find.text('Hoje'), findsWidgets);
    expect(find.text('Disciplinas'), findsWidgets);
    expect(find.text('Estudar'), findsWidgets);
    expect(find.text('Progresso'), findsWidgets);
    expect(find.text('Nenhuma tarefa ainda'), findsOneWidget);

    await disposeTestApp(tester);
  });
}
