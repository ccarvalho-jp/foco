import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../app/providers.dart';
import '../../core/clock.dart';
import '../../core/time/tz.dart';
import '../../domain/models/app_settings.dart';
import '../../domain/models/task.dart';

/// Coordinates reminder (re)scheduling with the current clock, timezone, tasks
/// and settings. Runs on app start, after task mutations and after the user
/// grants notification permission.
class ReminderCoordinator {
  ReminderCoordinator(this._ref);

  final Ref _ref;

  Future<void> rescheduleAll() async {
    final DateTime now = _ref.read(clockProvider).now();
    final tz.Location location = _ref.read(tzLocationProvider);
    final AppSettings settings = await _ref
        .read(settingsRepositoryProvider)
        .read(now);
    final List<Task> tasks = await _ref.read(taskRepositoryProvider).all();
    await _ref
        .read(reminderSchedulerProvider)
        .rescheduleAll(
          tasks: tasks,
          settings: settings,
          location: location,
          now: now,
        );
  }

  /// Requests permission and persists `notificationsEnabled`; reschedules when
  /// granted. Returns whether notifications are now enabled.
  Future<bool> enableNotifications() async {
    final bool granted = await _ref
        .read(notificationServiceProvider)
        .requestPermission();
    final DateTime now = _ref.read(clockProvider).now();
    final AppSettings settings = await _ref
        .read(settingsRepositoryProvider)
        .read(now);
    await _ref
        .read(settingsRepositoryProvider)
        .update(settings.copyWith(notificationsEnabled: granted), now);
    if (granted) {
      await rescheduleAll();
    }
    return granted;
  }
}
