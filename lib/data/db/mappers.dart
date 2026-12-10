import '../../domain/models/app_settings.dart';
import '../../domain/models/discipline.dart';
import '../../domain/models/pomodoro_session.dart';
import '../../domain/models/study_session.dart';
import '../../domain/models/task.dart';
import 'database.dart';

Discipline toDiscipline(DisciplineRow row) => Discipline(
      id: row.id,
      name: row.name,
      colorValue: row.color,
      teacher: row.teacher,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );

Task toTask(TaskRow row) => Task(
      id: row.id,
      disciplineId: row.disciplineId,
      title: row.title,
      dueAt: row.dueAt,
      priority: row.priority,
      status: row.status,
      completedAt: row.completedAt,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );

StudySession toStudySession(StudySessionRow row) => StudySession(
      id: row.id,
      disciplineId: row.disciplineId,
      startedAt: row.startedAt,
      endedAt: row.endedAt,
      minutes: row.minutes,
      localDate: row.localDate,
      createdAt: row.createdAt,
    );

AppSettings toSettings(SettingsRow row) => AppSettings(
      weeklyGoalMinutes: row.weeklyGoalMinutes,
      focusMinutes: row.focusMinutes,
      breakMinutes: row.breakMinutes,
      remindDayBefore: row.remindDayBefore,
      remindHourBefore: row.remindHourBefore,
      dayBeforeOffsetMinutes: row.dayBeforeOffsetMinutes,
      hourBeforeOffsetMinutes: row.hourBeforeOffsetMinutes,
      notificationsEnabled: row.notificationsEnabled,
      lastCelebratedWeekStart: row.lastCelebratedWeekStart,
    );

PomodoroSession toPomodoroSession(PomodoroStateRow row) => PomodoroSession(
      disciplineId: row.disciplineId,
      phase: row.phase,
      status: row.status,
      plannedMinutes: row.plannedMinutes,
      phaseStartedAt: row.phaseStartedAt,
      lastResumedAt: row.lastResumedAt,
      accumulatedSeconds: row.accumulatedSeconds,
    );