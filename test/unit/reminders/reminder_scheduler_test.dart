import 'package:flutter_test/flutter_test.dart';
import 'package:foco/data/notifications/reminder_scheduler.dart';
import 'package:foco/domain/models/app_settings.dart';
import 'package:foco/domain/models/enums.dart';
import 'package:foco/domain/models/task.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../../support/fake_notification_scheduler.dart';

Task _task({
  String id = 't1',
  String? dueIso,
  TaskStatus status = TaskStatus.pending,
}) {
  return Task(
    id: id,
    title: 'Prova de cálculo',
    dueAt: dueIso == null ? null : DateTime.parse(dueIso),
    priority: Priority.high,
    status: status,
    createdAt: DateTime.utc(2026),
    updatedAt: DateTime.utc(2026),
  );
}

void main() {
  late tz.Location location;
  late FakeNotificationScheduler fake;
  late ReminderScheduler scheduler;
  final DateTime now = DateTime.parse('2026-12-10T12:00:00Z');

  setUpAll(() {
    tzdata.initializeTimeZones();
    location = tz.getLocation('America/Fortaleza');
  });

  setUp(() {
    fake = FakeNotificationScheduler();
    scheduler = ReminderScheduler(fake);
  });

  test('deadline more than 24h away schedules two reminders', () async {
    await scheduler.scheduleForTask(
      task: _task(dueIso: '2026-12-12T12:00:00Z'),
      settings: const AppSettings(notificationsEnabled: true),
      location: location,
      now: now,
    );
    expect(fake.scheduled.length, 2);
    expect(fake.scheduled.map((ScheduledCall c) => c.title).toSet(), <String>{
      'Entrega amanhã',
      'Entrega em 1 hora',
    });
  });

  test('deadline less than 24h away schedules only the 1h reminder', () async {
    await scheduler.scheduleForTask(
      task: _task(dueIso: '2026-12-10T20:00:00Z'),
      settings: const AppSettings(notificationsEnabled: true),
      location: location,
      now: now,
    );
    expect(fake.scheduled.length, 1);
    expect(fake.scheduled.single.title, 'Entrega em 1 hora');
  });

  test('a task without dueAt never schedules', () async {
    await scheduler.scheduleForTask(
      task: _task(),
      settings: const AppSettings(notificationsEnabled: true),
      location: location,
      now: now,
    );
    expect(fake.scheduled, isEmpty);
  });

  test('completed or past tasks never schedule', () async {
    await scheduler.scheduleForTask(
      task: _task(dueIso: '2026-12-12T12:00:00Z', status: TaskStatus.done),
      settings: const AppSettings(notificationsEnabled: true),
      location: location,
      now: now,
    );
    await scheduler.scheduleForTask(
      task: _task(dueIso: '2026-12-09T12:00:00Z'),
      settings: const AppSettings(notificationsEnabled: true),
      location: location,
      now: now,
    );
    expect(fake.scheduled, isEmpty);
  });

  test('notifications disabled schedules nothing and cancels ids', () async {
    await scheduler.scheduleForTask(
      task: _task(dueIso: '2026-12-12T12:00:00Z'),
      settings: const AppSettings(),
      location: location,
      now: now,
    );
    expect(fake.scheduled, isEmpty);
    expect(fake.cancelled.length, 2);
  });

  test('rescheduleAll cancels everything then rebuilds', () async {
    await scheduler.rescheduleAll(
      tasks: <Task>[
        _task(id: 'a', dueIso: '2026-12-12T12:00:00Z'),
        _task(id: 'b', dueIso: '2026-12-10T20:00:00Z'),
      ],
      settings: const AppSettings(notificationsEnabled: true),
      location: location,
      now: now,
    );
    expect(fake.cancelAllCount, 1);
    expect(fake.scheduled.length, 3); // a: day+hour, b: hour
  });
}
