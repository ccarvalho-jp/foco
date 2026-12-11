import 'package:timezone/timezone.dart' as tz;

import '../../core/format/dates.dart';
import '../../domain/models/app_settings.dart';
import '../../domain/models/task.dart';
import 'notification_scheduler.dart';

/// RN3.4 — decides *when* to remind and delegates to a [NotificationScheduler].
///
/// Rules: only not-completed tasks with a future deadline schedule reminders;
/// a task without a deadline never does. The 1-day trigger is skipped when the
/// deadline is less than the configured offset away. Everything is derived from
/// the injected clock, so tests are deterministic.
class ReminderScheduler {
  ReminderScheduler(this._scheduler);

  final NotificationScheduler _scheduler;

  Future<void> scheduleForTask({
    required Task task,
    required AppSettings settings,
    required tz.Location location,
    required DateTime now,
  }) async {
    await cancelForTask(task.id);

    if (!settings.notificationsEnabled || task.isDone || task.dueAt == null) {
      return;
    }
    final DateTime due = task.dueAt!;
    if (!due.isAfter(now)) {
      return;
    }

    if (settings.remindDayBefore) {
      await _schedule(
        task: task,
        due: due,
        offsetMinutes: settings.dayBeforeOffsetMinutes,
        kind: ReminderKind.dayBefore,
        location: location,
        now: now,
      );
    }
    if (settings.remindHourBefore) {
      await _schedule(
        task: task,
        due: due,
        offsetMinutes: settings.hourBeforeOffsetMinutes,
        kind: ReminderKind.hourBefore,
        location: location,
        now: now,
      );
    }
  }

  Future<void> _schedule({
    required Task task,
    required DateTime due,
    required int offsetMinutes,
    required ReminderKind kind,
    required tz.Location location,
    required DateTime now,
  }) async {
    final DateTime when = due.subtract(Duration(minutes: offsetMinutes));
    if (!when.isAfter(now)) {
      return;
    }
    final String title = kind == ReminderKind.dayBefore
        ? 'Entrega amanhã'
        : 'Entrega em 1 hora';
    await _scheduler.schedule(
      id: notificationIdFor(task.id, kind),
      when: tz.TZDateTime.from(when, location),
      title: title,
      body: '${task.title} • ${formatShortDateTime(due)}',
      exact: true,
    );
  }

  Future<void> cancelForTask(String taskId) async {
    await _scheduler.cancel(notificationIdFor(taskId, ReminderKind.dayBefore));
    await _scheduler.cancel(notificationIdFor(taskId, ReminderKind.hourBefore));
  }

  /// Cancels everything and rebuilds from the current task set.
  Future<void> rescheduleAll({
    required List<Task> tasks,
    required AppSettings settings,
    required tz.Location location,
    required DateTime now,
  }) async {
    await _scheduler.cancelAll();
    for (final Task task in tasks) {
      await scheduleForTask(
        task: task,
        settings: settings,
        location: location,
        now: now,
      );
    }
  }
}
