import '../models/enums.dart';
import '../models/task.dart';
import 'text_normalization.dart';

/// RN3.3 — deterministic task ordering (Gate 1 decision, `dueAt` optional):
/// 1. overdue (most overdue first)
/// 2. active with a deadline (earliest first)
/// 3. active without a deadline
/// 4. completed (most recently completed first)
///
/// Ties are broken by priority (high→low) and then by title (accent/case
/// insensitive).
abstract final class TaskOrdering {
  static List<Task> sort(List<Task> tasks, DateTime now) {
    final List<Task> overdue = <Task>[];
    final List<Task> activeDue = <Task>[];
    final List<Task> activeNoDue = <Task>[];
    final List<Task> done = <Task>[];

    for (final Task task in tasks) {
      if (task.isDone) {
        done.add(task);
      } else if (task.isOverdue(now)) {
        overdue.add(task);
      } else if (task.dueAt != null) {
        activeDue.add(task);
      } else {
        activeNoDue.add(task);
      }
    }

    int byDueAsc(Task a, Task b) => a.dueAt!.compareTo(b.dueAt!);

    overdue.sort((Task a, Task b) {
      final int byDue = byDueAsc(a, b);
      return byDue != 0 ? byDue : _tieBreak(a, b);
    });
    activeDue.sort((Task a, Task b) {
      final int byDue = byDueAsc(a, b);
      return byDue != 0 ? byDue : _tieBreak(a, b);
    });
    activeNoDue.sort(_tieBreak);
    done.sort((Task a, Task b) {
      final DateTime aAt = a.completedAt ?? a.updatedAt;
      final DateTime bAt = b.completedAt ?? b.updatedAt;
      final int byCompletedDesc = bAt.compareTo(aAt);
      return byCompletedDesc != 0 ? byCompletedDesc : _tieBreak(a, b);
    });

    return <Task>[...overdue, ...activeDue, ...activeNoDue, ...done];
  }

  static int _tieBreak(Task a, Task b) {
    final int byPriority =
        _priorityRank(b.priority).compareTo(_priorityRank(a.priority));
    if (byPriority != 0) {
      return byPriority;
    }
    return compareNormalized(a.title, b.title);
  }

  static int _priorityRank(Priority priority) => switch (priority) {
        Priority.high => 2,
        Priority.medium => 1,
        Priority.low => 0,
      };
}