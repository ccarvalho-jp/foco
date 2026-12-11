import 'dart:async';

import 'package:flutter_foreground_task/flutter_foreground_task.dart';

/// Android foreground notification used while a Pomodoro is running.
class PomodoroForegroundService {
  const PomodoroForegroundService();

  static void initialize() {
    FlutterForegroundTask.init(
      androidNotificationOptions: AndroidNotificationOptions(
        channelId: 'foco_pomodoro',
        channelName: 'Sessão de foco',
        channelDescription: 'Contagem regressiva da sessão de estudo.',
        onlyAlertOnce: true,
        showWhen: false,
      ),
      iosNotificationOptions: const IOSNotificationOptions(
        showNotification: false,
        playSound: false,
      ),
      foregroundTaskOptions: ForegroundTaskOptions(
        eventAction: ForegroundTaskEventAction.repeat(1000),
        allowWakeLock: true,
        allowAutoRestart: true,
        stopWithTask: false,
      ),
    );
    FlutterForegroundTask.addTaskDataCallback(_onTaskData);
  }

  static void Function(String action)? onAction;

  static void _onTaskData(Object data) {
    if (data case {'action': final String action}) {
      onAction?.call(action);
    }
  }

  Future<void> start({
    required String title,
    required DateTime deadline,
    required DateTime now,
    required bool paused,
  }) async {
    await FlutterForegroundTask.saveData(
      key: 'deadline_ms',
      value: deadline.millisecondsSinceEpoch,
    );
    await FlutterForegroundTask.saveData(key: 'is_paused', value: paused);
    if (await FlutterForegroundTask.isRunningService) {
      await FlutterForegroundTask.updateService(
        notificationTitle: title,
        notificationText: _timeLeft(deadline, now, paused),
        notificationButtons: _buttons(paused),
      );
      return;
    }
    final NotificationPermission permission =
        await FlutterForegroundTask.checkNotificationPermission();
    if (permission != NotificationPermission.granted) {
      await FlutterForegroundTask.requestNotificationPermission();
    }
    await FlutterForegroundTask.startService(
      serviceId: 25,
      serviceTypes: const <ForegroundServiceTypes>[
        ForegroundServiceTypes.specialUse,
      ],
      notificationTitle: title,
      notificationText: _timeLeft(deadline, now, paused),
      notificationButtons: _buttons(paused),
      callback: _startCallback,
    );
  }

  Future<void> update({
    required String title,
    required DateTime deadline,
    required DateTime now,
    required bool paused,
  }) async {
    await FlutterForegroundTask.saveData(
      key: 'deadline_ms',
      value: deadline.millisecondsSinceEpoch,
    );
    await FlutterForegroundTask.saveData(key: 'is_paused', value: paused);
    if (await FlutterForegroundTask.isRunningService) {
      await FlutterForegroundTask.updateService(
        notificationTitle: title,
        notificationText: _timeLeft(deadline, now, paused),
        notificationButtons: _buttons(paused),
      );
    } else if (!paused) {
      await start(title: title, deadline: deadline, now: now, paused: false);
    }
  }

  Future<void> stop() async {
    if (await FlutterForegroundTask.isRunningService) {
      await FlutterForegroundTask.stopService();
    }
  }

  static List<NotificationButton> _buttons(bool paused) => <NotificationButton>[
    NotificationButton(
      id: paused ? 'resume' : 'pause',
      text: paused ? 'Retomar' : 'Pausar',
    ),
    const NotificationButton(id: 'stop', text: 'Parar'),
  ];

  static String _timeLeft(DateTime deadline, DateTime now, bool paused) {
    final Duration remaining = deadline.difference(now);
    final int seconds = remaining.inSeconds.clamp(0, 1 << 31).toInt();
    final String value =
        '${(seconds ~/ 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')}';
    return paused ? 'Pausado • $value' : value;
  }
}

@pragma('vm:entry-point')
void _startCallback() {
  FlutterForegroundTask.setTaskHandler(_PomodoroTaskHandler());
}

class _PomodoroTaskHandler extends TaskHandler {
  @override
  Future<void> onStart(DateTime timestamp, TaskStarter starter) async {}

  @override
  void onRepeatEvent(DateTime timestamp) {
    unawaited(_updateCountdown(timestamp));
  }

  Future<void> _updateCountdown(DateTime timestamp) async {
    final int? deadlineMs = await FlutterForegroundTask.getData<int>(
      key: 'deadline_ms',
    );
    final bool paused =
        await FlutterForegroundTask.getData<bool>(key: 'is_paused') ?? false;
    if (deadlineMs == null || paused) return;
    final int seconds =
        ((deadlineMs - timestamp.millisecondsSinceEpoch) ~/ 1000)
            .clamp(0, 1 << 31)
            .toInt();
    final String text =
        '${(seconds ~/ 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')}';
    await FlutterForegroundTask.updateService(notificationText: text);
  }

  @override
  void onNotificationButtonPressed(String id) {
    FlutterForegroundTask.sendDataToMain(<String, Object>{'action': id});
  }

  @override
  Future<void> onDestroy(DateTime timestamp, bool isTimeout) async {}
}
