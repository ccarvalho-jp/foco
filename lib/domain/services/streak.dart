import '../../core/time/local_date.dart';

/// RN3.9 — current streak: consecutive local days (ending today, or yesterday
/// when today has no session yet) each with at least one completed focus
/// session.
int computeStreak(Set<String> sessionLocalDates, LocalDate today) {
  bool hasSession(LocalDate date) => sessionLocalDates.contains(date.iso);

  final LocalDate anchor = hasSession(today) ? today : today.addDays(-1);
  if (!hasSession(anchor)) {
    return 0;
  }

  int count = 0;
  LocalDate cursor = anchor;
  while (hasSession(cursor)) {
    count++;
    cursor = cursor.addDays(-1);
  }
  return count;
}
