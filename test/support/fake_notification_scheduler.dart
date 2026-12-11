import 'package:foco/data/notifications/notification_scheduler.dart';
import 'package:timezone/timezone.dart' as tz;

class ScheduledCall {
  ScheduledCall({
    required this.id,
    required this.when,
    required this.title,
    required this.body,
    required this.exact,
  });

  final int id;
  final tz.TZDateTime when;
  final String title;
  final String body;
  final bool exact;
}

/// Records calls instead of touching the platform (used by tests).
class FakeNotificationScheduler implements NotificationScheduler {
  final List<ScheduledCall> scheduled = <ScheduledCall>[];
  final List<int> cancelled = <int>[];
  int cancelAllCount = 0;

  @override
  Future<void> schedule({
    required int id,
    required tz.TZDateTime when,
    required String title,
    required String body,
    required bool exact,
  }) async {
    scheduled.add(
      ScheduledCall(id: id, when: when, title: title, body: body, exact: exact),
    );
  }

  @override
  Future<void> cancel(int id) async {
    cancelled.add(id);
  }

  @override
  Future<void> cancelAll() async {
    scheduled.clear();
    cancelAllCount++;
  }
}
