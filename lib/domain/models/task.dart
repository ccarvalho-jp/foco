import 'enums.dart';

/// RN3.2/RN3.3 — a task. [dueAt] is optional (Gate 1 decision): a task without a
/// deadline is never overdue and never schedules reminders.
class Task {
  const Task({
    required this.id,
    this.disciplineId,
    required this.title,
    this.dueAt,
    required this.priority,
    required this.status,
    this.completedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String? disciplineId;
  final String title;
  final DateTime? dueAt;
  final Priority priority;
  final TaskStatus status;
  final DateTime? completedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  bool get isDone => status == TaskStatus.done;

  /// Derived on read (never stored): a task is overdue when it has a deadline
  /// in the past and is not completed.
  bool isOverdue(DateTime now) =>
      dueAt != null && !isDone && dueAt!.isBefore(now);

  Task copyWith({
    String? Function()? disciplineId,
    String? title,
    DateTime? Function()? dueAt,
    Priority? priority,
    TaskStatus? status,
    DateTime? Function()? completedAt,
    DateTime? updatedAt,
  }) {
    return Task(
      id: id,
      disciplineId: disciplineId != null ? disciplineId() : this.disciplineId,
      title: title ?? this.title,
      dueAt: dueAt != null ? dueAt() : this.dueAt,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      completedAt: completedAt != null ? completedAt() : this.completedAt,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
