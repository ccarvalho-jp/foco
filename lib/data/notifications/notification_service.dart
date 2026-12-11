import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import 'notification_scheduler.dart';

/// Android implementation of [NotificationScheduler] backed by
/// `flutter_local_notifications` (RN3.4).
class NotificationService implements NotificationScheduler {
  NotificationService([FlutterLocalNotificationsPlugin? plugin])
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;

  static const String _channelId = 'foco_reminders';
  static const String _channelName = 'Lembretes de tarefas';
  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    _channelId,
    _channelName,
    description: 'Avisos 1 dia e 1 hora antes da entrega.',
    importance: Importance.high,
  );

  Future<void> init() async {
    const AndroidInitializationSettings android = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    await _plugin.initialize(
      settings: const InitializationSettings(android: android),
    );
    await _android?.createNotificationChannel(_channel);
  }

  AndroidFlutterLocalNotificationsPlugin? get _android => _plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();

  /// Requests POST_NOTIFICATIONS and, if granted, the exact-alarm permission.
  Future<bool> requestPermission() async {
    final AndroidFlutterLocalNotificationsPlugin? android = _android;
    if (android == null) {
      return false;
    }
    final bool? granted = await android.requestNotificationsPermission();
    if (granted ?? false) {
      await android.requestExactAlarmsPermission();
    }
    return granted ?? false;
  }

  Future<bool> notificationsEnabled() async =>
      (await _android?.areNotificationsEnabled()) ?? false;

  @override
  Future<void> schedule({
    required int id,
    required tz.TZDateTime when,
    required String title,
    required String body,
    required bool exact,
  }) async {
    final NotificationDetails details = NotificationDetails(
      android: AndroidNotificationDetails(
        _channelId,
        _channelName,
        channelDescription: 'Avisos de prazo das tarefas.',
        importance: Importance.high,
        priority: Priority.high,
      ),
    );
    final bool exactAllowed =
        exact && (await _android?.canScheduleExactNotifications() ?? false);
    final AndroidScheduleMode mode = exactAllowed
        ? AndroidScheduleMode.exactAllowWhileIdle
        : AndroidScheduleMode.inexactAllowWhileIdle;
    try {
      await _plugin.zonedSchedule(
        id: id,
        scheduledDate: when,
        notificationDetails: details,
        androidScheduleMode: mode,
        title: title,
        body: body,
      );
    } on PlatformException {
      // Exact alarms denied: fall back to inexact without breaking the flow.
      await _plugin.zonedSchedule(
        id: id,
        scheduledDate: when,
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        title: title,
        body: body,
      );
    }
  }

  @override
  Future<void> cancel(int id) => _plugin.cancel(id: id);

  @override
  Future<void> cancelAll() => _plugin.cancelAll();
}
