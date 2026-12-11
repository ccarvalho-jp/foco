import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foco/app/providers.dart';
import 'package:foco/app/theme/theme.dart';
import 'package:foco/core/clock.dart';
import 'package:foco/data/db/database.dart';
import 'package:foco/data/notifications/notification_scheduler.dart';

import 'fake_notification_scheduler.dart';

/// Fixed clock for widget tests (never reads the real time).
class FixedAppClock extends AppClock {
  const FixedAppClock(this._now);

  final DateTime _now;

  @override
  DateTime now() => _now;
}

/// Wraps [home] in a ProviderScope backed by an in-memory [db] and a fixed
/// clock, with the minute ticker disabled so `pumpAndSettle` terminates.
Widget buildTestApp({
  required AppDatabase db,
  required Widget home,
  DateTime? now,
  NotificationScheduler? scheduler,
}) {
  final List<Override> overrides = <Override>[
    databaseProvider.overrideWithValue(db),
    minuteTickProvider.overrideWith((Ref ref) => const Stream<void>.empty()),
    notificationSchedulerProvider.overrideWithValue(
      scheduler ?? FakeNotificationScheduler(),
    ),
    if (now != null) clockProvider.overrideWithValue(FixedAppClock(now)),
  ];

  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      theme: focoLightTheme,
      locale: const Locale('pt', 'BR'),
      supportedLocales: const <Locale>[Locale('pt', 'BR')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: home,
    ),
  );
}

/// Pumps a bounded number of frames until [finder] matches. Avoids
/// `pumpAndSettle` hanging on the loading spinner while the async DB stream
/// emits.
Future<void> pumpUntil(
  WidgetTester tester,
  Finder finder, {
  int maxPumps = 60,
  Duration step = const Duration(milliseconds: 50),
}) async {
  for (int i = 0; i < maxPumps; i++) {
    await tester.pump(step);
    if (finder.evaluate().isNotEmpty) {
      return;
    }
  }
  // One final pump so the caller sees the failure clearly.
  await tester.pump(step);
}

/// Unmounts the app and flushes drift's deferred stream-close timer so the test
/// framework does not report a pending timer.
Future<void> disposeTestApp(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(milliseconds: 20));
}
