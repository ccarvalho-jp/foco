import 'package:drift/drift.dart';

import '../../../domain/models/enums.dart';

/// Maps [Priority] to the stable database strings `LOW`/`MEDIUM`/`HIGH`.
class PriorityConverter extends TypeConverter<Priority, String> {
  const PriorityConverter();

  @override
  Priority fromSql(String fromDb) => switch (fromDb) {
        'LOW' => Priority.low,
        'MEDIUM' => Priority.medium,
        'HIGH' => Priority.high,
        _ => throw ArgumentError.value(fromDb, 'fromDb', 'Prioridade inválida'),
      };

  @override
  String toSql(Priority value) => switch (value) {
        Priority.low => 'LOW',
        Priority.medium => 'MEDIUM',
        Priority.high => 'HIGH',
      };
}

/// Maps [TaskStatus] to `PENDING`/`IN_PROGRESS`/`DONE`.
class TaskStatusConverter extends TypeConverter<TaskStatus, String> {
  const TaskStatusConverter();

  @override
  TaskStatus fromSql(String fromDb) => switch (fromDb) {
        'PENDING' => TaskStatus.pending,
        'IN_PROGRESS' => TaskStatus.inProgress,
        'DONE' => TaskStatus.done,
        _ => throw ArgumentError.value(fromDb, 'fromDb', 'Status inválido'),
      };

  @override
  String toSql(TaskStatus value) => switch (value) {
        TaskStatus.pending => 'PENDING',
        TaskStatus.inProgress => 'IN_PROGRESS',
        TaskStatus.done => 'DONE',
      };
}

/// Maps [PomodoroPhase] to `FOCUS`/`BREAK`.
class PomodoroPhaseConverter extends TypeConverter<PomodoroPhase, String> {
  const PomodoroPhaseConverter();

  @override
  PomodoroPhase fromSql(String fromDb) => switch (fromDb) {
        'FOCUS' => PomodoroPhase.focus,
        'BREAK' => PomodoroPhase.rest,
        _ => throw ArgumentError.value(fromDb, 'fromDb', 'Fase inválida'),
      };

  @override
  String toSql(PomodoroPhase value) => switch (value) {
        PomodoroPhase.focus => 'FOCUS',
        PomodoroPhase.rest => 'BREAK',
      };
}

/// Maps [PomodoroStatus] to `RUNNING`/`PAUSED`.
class PomodoroStatusConverter extends TypeConverter<PomodoroStatus, String> {
  const PomodoroStatusConverter();

  @override
  PomodoroStatus fromSql(String fromDb) => switch (fromDb) {
        'RUNNING' => PomodoroStatus.running,
        'PAUSED' => PomodoroStatus.paused,
        _ => throw ArgumentError.value(fromDb, 'fromDb', 'Status inválido'),
      };

  @override
  String toSql(PomodoroStatus value) => switch (value) {
        PomodoroStatus.running => 'RUNNING',
        PomodoroStatus.paused => 'PAUSED',
      };
}