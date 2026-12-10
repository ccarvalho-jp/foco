import 'package:flutter_test/flutter_test.dart';
import 'package:foco/core/time/tz.dart';
import 'package:foco/core/time/week_window.dart';
import 'package:timezone/timezone.dart' as tz;

void main() {
  late tz.Location fortaleza;

  setUpAll(() {
    initTimezones();
    fortaleza = tz.getLocation(kTargetTimeZone);
  });

  /// A local wall-clock instant in Fortaleza (UTC-3) as an absolute [DateTime].
  DateTime local(int year, int month, int day, [int hour = 0, int minute = 0]) =>
      DateTime.utc(year, month, day, hour + 3, minute);

  test('segunda 00:00 inicia a janela (seg->dom)', () {
    final WeekWindow window = WeekWindow.of(local(2026, 12, 7), fortaleza);

    expect(window.start.isAtSameMomentAs(local(2026, 12, 7)), isTrue);
    expect(window.end.isAtSameMomentAs(local(2026, 12, 14)), isTrue);
    expect(window.start.weekday, DateTime.monday);
    expect(window.end.weekday, DateTime.monday);
  });

  test('domingo 23:59 ainda pertence a mesma janela', () {
    final WeekWindow window = WeekWindow.of(
      local(2026, 12, 13, 23, 59),
      fortaleza,
    );

    expect(window.start.isAtSameMomentAs(local(2026, 12, 7)), isTrue);
    expect(window.contains(local(2026, 12, 13, 23, 59)), isTrue);
  });

  test('proxima segunda 00:00 abre uma nova janela', () {
    final WeekWindow previous = WeekWindow.of(
      local(2026, 12, 13, 23, 59),
      fortaleza,
    );
    final WeekWindow next = WeekWindow.of(local(2026, 12, 14), fortaleza);

    expect(next.start.isAtSameMomentAs(local(2026, 12, 14)), isTrue);
    expect(next.end.isAtSameMomentAs(local(2026, 12, 21)), isTrue);
    expect(previous.contains(local(2026, 12, 14)), isFalse);
    expect(next.contains(local(2026, 12, 14)), isTrue);
  });

  test('contains inclui o inicio e exclui o fim', () {
    final WeekWindow window = WeekWindow.of(local(2026, 12, 10, 12), fortaleza);

    expect(window.contains(local(2026, 12, 7)), isTrue);
    expect(
      window.contains(
        local(2026, 12, 14).subtract(const Duration(minutes: 1)),
      ),
      isTrue,
    );
    expect(window.contains(local(2026, 12, 14)), isFalse);
    expect(
      window.contains(
        local(2026, 12, 7).subtract(const Duration(minutes: 1)),
      ),
      isFalse,
    );
  });

  test('virada de dia 23:59/00:01 permanece na mesma semana', () {
    final WeekWindow window = WeekWindow.of(local(2026, 12, 8, 12), fortaleza);

    expect(window.contains(local(2026, 12, 7, 23, 59)), isTrue);
    expect(window.contains(local(2026, 12, 8, 0, 1)), isTrue);
    expect(window.start.isAtSameMomentAs(local(2026, 12, 7)), isTrue);
  });

  test('qualquer dia do meio da semana mapeia para a mesma janela', () {
    final WeekWindow fromMonday = WeekWindow.of(local(2026, 12, 7), fortaleza);
    final WeekWindow fromThursday = WeekWindow.of(
      local(2026, 12, 10, 15),
      fortaleza,
    );
    final WeekWindow fromSunday = WeekWindow.of(
      local(2026, 12, 13, 23, 59),
      fortaleza,
    );

    expect(fromThursday.start.isAtSameMomentAs(fromMonday.start), isTrue);
    expect(fromSunday.start.isAtSameMomentAs(fromMonday.start), isTrue);
  });
}
