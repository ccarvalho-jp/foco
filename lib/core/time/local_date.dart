import 'package:timezone/timezone.dart' as tz;

/// A calendar date in a target time zone, without a time component.
///
/// Used as the grouping key for streaks and weekly statistics (R10/RN3.9). The
/// [iso] form is `yyyy-MM-dd`.
class LocalDate implements Comparable<LocalDate> {
  const LocalDate(this.year, this.month, this.day);

  /// The local date of [instant] as observed in [location].
  factory LocalDate.from(DateTime instant, tz.Location location) {
    final tz.TZDateTime local = tz.TZDateTime.from(instant, location);
    return LocalDate(local.year, local.month, local.day);
  }

  /// Parses an ISO `yyyy-MM-dd` string.
  ///
  /// Throws [FormatException] when the string is not a valid date.
  factory LocalDate.parse(String iso) {
    final int firstDash = iso.indexOf('-');
    final int lastDash = iso.lastIndexOf('-');
    if (firstDash <= 0 ||
        lastDash <= firstDash + 1 ||
        lastDash == iso.length - 1) {
      throw FormatException('Invalid LocalDate: $iso', iso);
    }
    return LocalDate(
      int.parse(iso.substring(0, firstDash)),
      int.parse(iso.substring(firstDash + 1, lastDash)),
      int.parse(iso.substring(lastDash + 1)),
    );
  }

  final int year;
  final int month;
  final int day;

  /// ISO `yyyy-MM-dd` representation.
  String get iso => '${_pad(year, 4)}-${_pad(month, 2)}-${_pad(day, 2)}';

  /// Day of week, `1` = Monday through `7` = Sunday.
  int get weekday => DateTime.utc(year, month, day).weekday;

  /// Returns this date shifted by [days], which may cross month/year bounds.
  LocalDate addDays(int days) {
    final DateTime shifted = DateTime.utc(
      year,
      month,
      day,
    ).add(Duration(days: days));
    return LocalDate(shifted.year, shifted.month, shifted.day);
  }

  @override
  int compareTo(LocalDate other) {
    final int byYear = year.compareTo(other.year);
    if (byYear != 0) {
      return byYear;
    }
    final int byMonth = month.compareTo(other.month);
    if (byMonth != 0) {
      return byMonth;
    }
    return day.compareTo(other.day);
  }

  @override
  bool operator ==(Object other) =>
      other is LocalDate &&
      other.year == year &&
      other.month == month &&
      other.day == day;

  @override
  int get hashCode => Object.hash(year, month, day);

  @override
  String toString() => iso;
}

String _pad(int value, int width) => value.toString().padLeft(width, '0');
