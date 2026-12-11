import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foco/data/db/database.dart';
import 'package:foco/data/repositories/pomodoro_repository.dart';
import 'package:foco/domain/models/pomodoro_session.dart';
import 'package:foco/domain/services/pomodoro_machine.dart';
import 'package:foco/features/pomodoro/pomodoro_mini_bar.dart';
import 'package:foco/features/pomodoro/pomodoro_screen.dart';

import '../../support/app_harness.dart';
import '../../support/db.dart';

void main() {
  final DateTime now = DateTime.utc(2026, 12, 10, 12);

  PomodoroSession runningSession() =>
      PomodoroMachine.start(disciplineId: null, focusMinutes: 25, now: now);

  testWidgets('the timer ring announces the remaining time', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    final AppDatabase db = createTestDatabase();
    addTearDown(db.close);
    await PomodoroRepository(db).start(runningSession(), now);

    await tester.pumpWidget(
      buildTestApp(db: db, home: const PomodoroScreen(), now: now),
    );
    await pumpUntil(tester, find.bySemanticsLabel(RegExp('Tempo restante')));

    final SemanticsNode ring = tester.getSemantics(
      find.bySemanticsLabel(RegExp('Tempo restante')),
    );
    expect(ring.value, '25:00');
    handle.dispose();
    await disposeTestApp(tester);
  });

  testWidgets('the mini bar announces phase, status and time', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    final AppDatabase db = createTestDatabase();
    addTearDown(db.close);
    await PomodoroRepository(db).start(runningSession(), now);

    await tester.pumpWidget(
      buildTestApp(
        db: db,
        home: const Scaffold(body: PomodoroMiniBar()),
        now: now,
      ),
    );
    await pumpUntil(tester, find.bySemanticsLabel(RegExp('25:00 restantes')));

    final Finder barFinder = find.bySemanticsLabel(RegExp('25:00 restantes'));
    final SemanticsNode bar = tester.getSemantics(barFinder);
    expect(bar.label, contains('Foco'));
    expect(bar.label, contains('em andamento'));
    expect(bar, containsSemantics(isButton: true, hasTapAction: true));

    handle.dispose();
    await disposeTestApp(tester);
  });
}
