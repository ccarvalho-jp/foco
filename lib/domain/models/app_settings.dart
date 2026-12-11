/// Single-row app settings (RN3.4/RN3.6).
class AppSettings {
  const AppSettings({
    this.weeklyGoalMinutes,
    this.focusMinutes = 25,
    this.breakMinutes = 5,
    this.remindDayBefore = true,
    this.remindHourBefore = true,
    this.dayBeforeOffsetMinutes = 1440,
    this.hourBeforeOffsetMinutes = 60,
    this.notificationsEnabled = false,
    this.lastCelebratedWeekStart,
  });

  final int? weeklyGoalMinutes;
  final int focusMinutes;
  final int breakMinutes;
  final bool remindDayBefore;
  final bool remindHourBefore;
  final int dayBeforeOffsetMinutes;
  final int hourBeforeOffsetMinutes;
  final bool notificationsEnabled;
  final DateTime? lastCelebratedWeekStart;

  bool get hasWeeklyGoal => weeklyGoalMinutes != null && weeklyGoalMinutes! > 0;

  AppSettings copyWith({
    int? Function()? weeklyGoalMinutes,
    int? focusMinutes,
    int? breakMinutes,
    bool? remindDayBefore,
    bool? remindHourBefore,
    int? dayBeforeOffsetMinutes,
    int? hourBeforeOffsetMinutes,
    bool? notificationsEnabled,
    DateTime? Function()? lastCelebratedWeekStart,
  }) {
    return AppSettings(
      weeklyGoalMinutes: weeklyGoalMinutes != null
          ? weeklyGoalMinutes()
          : this.weeklyGoalMinutes,
      focusMinutes: focusMinutes ?? this.focusMinutes,
      breakMinutes: breakMinutes ?? this.breakMinutes,
      remindDayBefore: remindDayBefore ?? this.remindDayBefore,
      remindHourBefore: remindHourBefore ?? this.remindHourBefore,
      dayBeforeOffsetMinutes:
          dayBeforeOffsetMinutes ?? this.dayBeforeOffsetMinutes,
      hourBeforeOffsetMinutes:
          hourBeforeOffsetMinutes ?? this.hourBeforeOffsetMinutes,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      lastCelebratedWeekStart: lastCelebratedWeekStart != null
          ? lastCelebratedWeekStart()
          : this.lastCelebratedWeekStart,
    );
  }
}
