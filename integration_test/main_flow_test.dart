import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foco/app/app.dart';
import 'package:foco/app/providers.dart';
import 'package:foco/core/clock.dart';
import 'package:foco/core/time/tz.dart';
import 'package:foco/data/db/database.dart';
import 'package:foco/data/pomodoro/foreground_service.dart';
import 'package:foco/data/pomodoro/pomodoro_controller.dart';
import 'package:foco/data/repositories/settings_repository.dart';
import 'package:foco/data/repositories/study_session_repository.dart';
import 'package:foco/domain/models/app_settings.dart';
import 'package:foco/domain/models/study_session.dart';
import 'package:integration_test/integration_test.dart';

import '../test/support/fake_notification_scheduler.dart';

/// Test clock whose instant can be moved forward, so a 1-minute focus phase
/// expires deterministically without waiting on wall-clock time.
class _MutableClock extends AppClock {
  _MutableClock(this._now);

  DateTime _now;

  void advance(Duration delta) => _now = _now.add(delta);

  @override
  DateTime now() => _now;
}

/// The Android foreground service cannot run meaningfully in a test process;
/// record nothing and let the controller logic drive the phase machine.
class _NoopForegroundService extends PomodoroForegroundService {
  const _NoopForegroundService();

  @override
  Future<void> start({
    required String title,
    required DateTime deadline,
    required DateTime now,
    required bool paused,
  }) async {}

  @override
  Future<void> update({
    required String title,
    required DateTime deadline,
    required DateTime now,
    required bool paused,
  }) async {}

  @override
  Future<void> stop() async {}
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('main flow: discipline → task → focus → stats → streak', (
    WidgetTester tester,
  ) async {
    initTimezones();
    final AppDatabase db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    final DateTime base = DateTime.now().toUtc();
    // 1-minute phases and a 1-minute goal keep the E2E short but complete.
    await SettingsRepository(db).update(
      const AppSettings(
        weeklyGoalMinutes: 1,
        focusMinutes: 1,
        breakMinutes: 1,
        notificationsEnabled: true,
      ),
      base,
    );

    final _MutableClock clock = _MutableClock(base);
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[
        databaseProvider.overrideWithValue(db),
        clockProvider.overrideWithValue(clock),
        notificationSchedulerProvider.overrideWithValue(
          FakeNotificationScheduler(),
        ),
        pomodoroControllerProvider.overrideWith(
          (Ref ref) => PomodoroController(
            pomodoroRepository: ref.watch(pomodoroRepositoryProvider),
            studySessionRepository: ref.watch(studySessionRepositoryProvider),
            settingsRepository: ref.watch(settingsRepositoryProvider),
            clock: ref.watch(clockProvider),
            location: ref.watch(tzLocationProvider),
            foregroundService: const _NoopForegroundService(),
          ),
        ),
      ],
    );
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const FocoApp()),
    );
    await tester.pumpAndSettle();
    // Always unmount before the container is disposed (LIFO teardown), so the
    // Pomodoro ticker never reads a disposed provider after the test.
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 50));
    });

    // 1. Create a discipline.
    await tester.tap(find.text('Disciplinas'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Disciplina'));
    await tester.pumpAndSettle();
    expect(find.text('Nova disciplina'), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, 'Matemática');
    await tester.tap(find.text('Adicionar disciplina'));
    await tester.pumpAndSettle();
    expect(find.text('Matemática'), findsOneWidget);

    // 2. Create a task.
    await tester.tap(find.text('Hoje'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tarefa'));
    await tester.pumpAndSettle();
    expect(find.text('Nova tarefa'), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, 'Lista de funções');
    await tester.tap(find.text('Adicionar tarefa'));
    await tester.pumpAndSettle();
    expect(find.text('Lista de funções'), findsOneWidget);

    // 3. Start a focus session for the discipline.
    await tester.tap(find.text('Estudar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sem disciplina'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Matemática').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Iniciar foco'));
    await tester.pumpAndSettle();
    expect(find.text('Encerrar sem registrar foco'), findsOneWidget);

    // 4. Watch the goal from the Progresso tab so the celebration is heard
    //    when the phase completes.
    await tester.tap(find.text('Progresso'));
    await tester.pumpAndSettle();

    // Move the clock past the phase so the ticker completes it. Only the
    // completed focus is recorded.
    clock.advance(const Duration(minutes: 2));
    final StudySessionRepository sessions = StudySessionRepository(db);
    List<StudySession> stored = <StudySession>[];
    for (int i = 0; i < 40 && stored.isEmpty; i++) {
      await tester.pump(const Duration(milliseconds: 250));
      stored = await sessions.watchAll().first;
    }
    expect(stored, hasLength(1));
    expect(stored.single.minutes, 1);

    // Reaching 100% of the weekly goal celebrates exactly once, and the goal
    // card reflects it.
    await _pumpUntilFound(tester, find.text('Meta atingida nesta semana.'));
    expect(find.text('Meta atingida nesta semana.'), findsOneWidget);
    expect(find.text('Meta semanal alcançada. Parabéns!'), findsOneWidget);

    // 5. The completed focus shows up in the discipline and in the goal.
    expect(find.text('Meta atingida nesta semana.'), findsOneWidget);
    expect(
      find.descendant(
        of: find.widgetWithText(Card, 'Foco concluído'),
        matching: find.text('1 min'),
      ),
      findsOneWidget,
    );
    expect(find.text('Matemática'), findsOneWidget);
    expect(
      find.descendant(
        of: find.widgetWithText(Card, 'Sequência atual'),
        matching: find.text('1 dia'),
      ),
      findsOneWidget,
    );

    // 6. Completing the task moves it into this week's stats.
    await tester.tap(find.text('Hoje'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Progresso'));
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.widgetWithText(Card, 'Tarefas'),
        matching: find.text('1'),
      ),
      findsOneWidget,
    );

    // The app never needs the network for any of this.
    expect(tester.takeException(), isNull);
  });
}

/// Pumps until [finder] matches, bounded so the test cannot hang.
Future<void> _pumpUntilFound(
  WidgetTester tester,
  Finder finder, {
  int maxPumps = 40,
}) async {
  for (int i = 0; i < maxPumps; i++) {
    if (finder.evaluate().isNotEmpty) {
      return;
    }
    await tester.pump(const Duration(milliseconds: 250));
  }
}
