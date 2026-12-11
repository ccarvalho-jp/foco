import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/clock.dart';
import '../core/time/tz.dart';
import '../data/db/database.dart';
import '../data/db/open_database.dart';
import '../data/notifications/notification_scheduler.dart';
import '../data/notifications/notification_service.dart';
import '../data/notifications/reminder_coordinator.dart';
import '../data/notifications/reminder_scheduler.dart';
import '../data/pomodoro/foreground_service.dart';
import '../data/pomodoro/pomodoro_controller.dart';
import '../data/repositories/discipline_repository.dart';
import '../data/repositories/pomodoro_repository.dart';
import '../data/repositories/settings_repository.dart';
import '../data/repositories/study_session_repository.dart';
import '../data/repositories/task_repository.dart';
import '../domain/models/app_settings.dart';
import '../domain/models/discipline.dart';
import '../domain/models/pomodoro_session.dart';
import '../domain/models/task.dart';
import '../domain/services/task_ordering.dart';

/// On-device database. Tests override this with an in-memory instance.
final Provider<AppDatabase> databaseProvider = Provider<AppDatabase>((Ref ref) {
  final AppDatabase db = openAppDatabase();
  ref.onDispose(db.close);
  return db;
});

final Provider<DisciplineRepository> disciplineRepositoryProvider =
    Provider<DisciplineRepository>(
      (Ref ref) => DisciplineRepository(ref.watch(databaseProvider)),
    );

final Provider<TaskRepository> taskRepositoryProvider =
    Provider<TaskRepository>(
      (Ref ref) => TaskRepository(ref.watch(databaseProvider)),
    );

final Provider<StudySessionRepository> studySessionRepositoryProvider =
    Provider<StudySessionRepository>(
      (Ref ref) => StudySessionRepository(ref.watch(databaseProvider)),
    );

final Provider<SettingsRepository> settingsRepositoryProvider =
    Provider<SettingsRepository>(
      (Ref ref) => SettingsRepository(ref.watch(databaseProvider)),
    );

final Provider<PomodoroRepository> pomodoroRepositoryProvider =
    Provider<PomodoroRepository>(
      (Ref ref) => PomodoroRepository(ref.watch(databaseProvider)),
    );

/// Re-emits once a minute so relative states (overdue, week window) refresh
/// without user interaction. Tests can override it with `Stream.empty()`.
final StreamProvider<void> minuteTickProvider = StreamProvider<void>(
  (Ref ref) => Stream<void>.periodic(const Duration(minutes: 1)).map((_) {}),
);

final StreamProvider<List<Discipline>> disciplinesProvider =
    StreamProvider<List<Discipline>>(
      (Ref ref) => ref.watch(disciplineRepositoryProvider).watchAll(),
    );

/// Task list already ordered (overdue first). Recomputes on every tick.
final StreamProvider<List<Task>> tasksProvider = StreamProvider<List<Task>>((
  Ref ref,
) {
  ref.watch(minuteTickProvider);
  final DateTime now = ref.watch(clockProvider).now();
  return ref
      .watch(taskRepositoryProvider)
      .watchAll()
      .map((List<Task> tasks) => TaskOrdering.sort(tasks, now));
});

final StreamProvider<AppSettings> settingsProvider =
    StreamProvider<AppSettings>(
      (Ref ref) => ref.watch(settingsRepositoryProvider).watch(),
    );

final StreamProvider<PomodoroSession?> activePomodoroProvider =
    StreamProvider<PomodoroSession?>(
      (Ref ref) => ref.watch(pomodoroRepositoryProvider).watchActive(),
    );

final Provider<NotificationService> notificationServiceProvider =
    Provider<NotificationService>((Ref ref) => NotificationService());

/// Swappable in tests (fake scheduler) to keep platform channels out of tests.
final Provider<NotificationScheduler> notificationSchedulerProvider =
    Provider<NotificationScheduler>(
      (Ref ref) => ref.watch(notificationServiceProvider),
    );

final Provider<ReminderScheduler> reminderSchedulerProvider =
    Provider<ReminderScheduler>(
      (Ref ref) => ReminderScheduler(ref.watch(notificationSchedulerProvider)),
    );

final Provider<ReminderCoordinator> reminderCoordinatorProvider =
    Provider<ReminderCoordinator>((Ref ref) => ReminderCoordinator(ref));

final Provider<PomodoroController> pomodoroControllerProvider =
    Provider<PomodoroController>(
      (Ref ref) => PomodoroController(
        pomodoroRepository: ref.watch(pomodoroRepositoryProvider),
        studySessionRepository: ref.watch(studySessionRepositoryProvider),
        settingsRepository: ref.watch(settingsRepositoryProvider),
        clock: ref.watch(clockProvider),
        location: ref.watch(tzLocationProvider),
        foregroundService: const PomodoroForegroundService(),
      ),
    );
