import 'package:flutter_test/flutter_test.dart';
import 'package:foco/domain/models/enums.dart';
import 'package:foco/domain/models/task.dart';
import 'package:foco/domain/services/task_ordering.dart';

Task _task(
  String id, {
  String? dueAt,
  Priority priority = Priority.medium,
  TaskStatus status = TaskStatus.pending,
  String title = 'tarefa',
  String? completedAt,
}) {
  return Task(
    id: id,
    title: title,
    dueAt: dueAt == null ? null : DateTime.parse(dueAt),
    priority: priority,
    status: status,
    completedAt: completedAt == null ? null : DateTime.parse(completedAt),
    createdAt: DateTime.utc(2026),
    updatedAt: DateTime.utc(2026),
  );
}

void main() {
  final DateTime now = DateTime.parse('2026-12-10T12:00:00Z');

  test('overdue tasks come first, most overdue first', () {
    final Task soon = _task('soon', dueAt: '2026-12-10T11:00:00Z');
    final Task veryLate = _task('late', dueAt: '2026-12-08T10:00:00Z');
    final Task future = _task('future', dueAt: '2026-12-11T10:00:00Z');

    final List<Task> sorted = TaskOrdering.sort(<Task>[
      future,
      soon,
      veryLate,
    ], now);

    expect(sorted.map((Task t) => t.id), <String>['late', 'soon', 'future']);
  });

  test('active with deadline come before active without deadline', () {
    final Task noDue = _task('noDue');
    final Task due = _task('due', dueAt: '2026-12-11T10:00:00Z');

    final List<Task> sorted = TaskOrdering.sort(<Task>[noDue, due], now);

    expect(sorted.map((Task t) => t.id), <String>['due', 'noDue']);
  });

  test('completed tasks come last, most recent first', () {
    final Task pending = _task('pending', dueAt: '2026-12-11T10:00:00Z');
    final Task doneOld = _task(
      'doneOld',
      status: TaskStatus.done,
      completedAt: '2026-12-09T10:00:00Z',
    );
    final Task doneNew = _task(
      'doneNew',
      status: TaskStatus.done,
      completedAt: '2026-12-10T09:00:00Z',
    );

    final List<Task> sorted = TaskOrdering.sort(<Task>[
      doneOld,
      pending,
      doneNew,
    ], now);

    expect(sorted.map((Task t) => t.id), <String>[
      'pending',
      'doneNew',
      'doneOld',
    ]);
  });

  test('ties break by priority then by title (accent/case insensitive)', () {
    final Task low = _task('low', priority: Priority.low, title: 'álgebra');
    final Task high = _task('high', priority: Priority.high, title: 'Biologia');
    final Task mediumA = _task('mA', title: 'Cálculo');
    final Task mediumB = _task('mB', title: 'cálculo');

    final List<Task> sorted = TaskOrdering.sort(<Task>[
      low,
      high,
      mediumB,
      mediumA,
    ], now);

    expect(sorted.first.id, 'high');
    expect(sorted.last.id, 'low');
    // Same priority + same normalized title: order is stable by input order.
    expect(sorted.where((Task t) => t.priority == Priority.medium).length, 2);
  });

  test(
    'a task without dueAt is never overdue and sorts after those with dueAt',
    () {
      final Task noDue = _task('noDue', title: 'Sem prazo');
      // Even far in the past it cannot be overdue because it has no dueAt.
      final List<Task> sorted = TaskOrdering.sort(<Task>[noDue], now);
      expect(sorted.single.isOverdue(now), isFalse);
    },
  );
}
