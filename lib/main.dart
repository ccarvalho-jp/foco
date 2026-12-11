import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/timezone.dart' as tz;

import 'app/app.dart';
import 'app/providers.dart';
import 'core/clock.dart';
import 'core/time/tz.dart';
import 'data/notifications/notification_service.dart';
import 'data/pomodoro/foreground_service.dart';
import 'dev/seeder.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  initTimezones();

  final tz.Location location = await _resolveDeviceLocation();
  final NotificationService notifications = NotificationService();
  await notifications.init();
  PomodoroForegroundService.initialize();

  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      tzLocationProvider.overrideWithValue(location),
      notificationServiceProvider.overrideWithValue(notifications),
    ],
  );
  // Debug-only demo data; a release build never inserts anything (T23).
  await seedIfEnabled(
    container.read(databaseProvider),
    now: const AppClock().now(),
    location: location,
  );

  runApp(
    UncontrolledProviderScope(container: container, child: const FocoApp()),
  );
}

/// Resolves the device time zone (Gate 1 decision), falling back to the target
/// zone when the platform does not report a valid IANA identifier.
Future<tz.Location> _resolveDeviceLocation() async {
  try {
    final TimezoneInfo info = await FlutterTimezone.getLocalTimezone();
    return tz.getLocation(info.identifier);
  } on Object {
    return tz.getLocation(kTargetTimeZone);
  }
}
