/// RN3.5/RN3.9 — one completed focus interval. Only completed focus phases are
/// recorded. [localDate] is the `yyyy-MM-dd` snapshot in the app timezone.
class StudySession {
  const StudySession({
    required this.id,
    this.disciplineId,
    required this.startedAt,
    required this.endedAt,
    required this.minutes,
    required this.localDate,
    required this.createdAt,
  });

  final String id;
  final String? disciplineId;
  final DateTime startedAt;
  final DateTime endedAt;
  final int minutes;
  final String localDate;
  final DateTime createdAt;
}
