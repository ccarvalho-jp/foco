import 'package:timezone/timezone.dart' as tz;

/// The two reminder triggers relative to a task deadline (RN3.4).
enum ReminderKind { dayBefore, hourBefore }

/// Stable, positive 31-bit id for a (task, kind) pair. Deterministic across app
/// restarts so a reminder can be cancelled/replaced without duplicates.
int notificationIdFor(String taskId, ReminderKind kind) {
  final String key = '$taskId:${kind.name}';
  int hash = 0;
  for (final int unit in key.codeUnits) {
    hash = (hash * 31 + unit) & 0x3fffffff;
  }
  return hash == 0 ? 1 : hash;
}

/// Sink for scheduled reminders. Implemented by `NotificationService` on device
/// and faked in unit tests.
abstract interface class NotificationScheduler {
  Future<void> schedule({
    required int id,
    required tz.TZDateTime when,
    required String title,
    required String body,
    required bool exact,
  });

  Future<void> cancel(int id);

  Future<void> cancelAll();
}
