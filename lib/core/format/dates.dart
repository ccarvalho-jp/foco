/// Formats an instant for compact display (`dd/MM HH:mm`) in the device's local
/// time zone. Kept dependency-free so unit tests are stable.
String formatShortDateTime(DateTime value) {
  final DateTime local = value.toLocal();
  final String day = local.day.toString().padLeft(2, '0');
  final String month = local.month.toString().padLeft(2, '0');
  final String hour = local.hour.toString().padLeft(2, '0');
  final String minute = local.minute.toString().padLeft(2, '0');
  return '$day/$month $hour:$minute';
}
