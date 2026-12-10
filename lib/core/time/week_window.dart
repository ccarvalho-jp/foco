import 'package:timezone/timezone.dart' as tz;

/// A half-open week window `[start, end)` in a target time zone (R10).
///
/// Weeks run Monday 00:00 through the following Monday 00:00 local time. The
/// "weekly reset" is simply entering a new window; no cleanup job is required.
class WeekWindow {
  const WeekWindow(this.start, this.end);

  /// Monday 00:00 local time.
  final tz.TZDateTime start;

  /// The following Monday 00:00 local time (exclusive).
  final tz.TZDateTime end;

  /// Whether [instant] falls inside this window.
  ///
  /// The comparison is on absolute instants, so any [DateTime] representation
  /// (UTC or local) works as input.
  bool contains(DateTime instant) =>
      !instant.isBefore(start) && instant.isBefore(end);

  /// Builds the week window that contains [instant] for [location].
  static WeekWindow of(DateTime instant, tz.Location location) {
    final tz.TZDateTime local = tz.TZDateTime.from(instant, location);

    // Anchor on the local calendar day, then step back to Monday. Date math is
    // done in UTC to avoid Duration drift across any zone offset changes.
    final DateTime localDay = DateTime.utc(local.year, local.month, local.day);
    final DateTime monday = localDay.subtract(
      Duration(days: local.weekday - DateTime.monday),
    );
    final DateTime nextMonday = monday.add(const Duration(days: 7));

    return WeekWindow(
      tz.TZDateTime(
        location,
        monday.year,
        monday.month,
        monday.day,
      ),
      tz.TZDateTime(
        location,
        nextMonday.year,
        nextMonday.month,
        nextMonday.day,
      ),
    );
  }

  @override
  String toString() => 'WeekWindow($start, $end)';
}
