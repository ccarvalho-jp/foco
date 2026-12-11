import 'package:flutter_test/flutter_test.dart';
import 'package:foco/core/time/local_date.dart';
import 'package:foco/core/time/tz.dart';
import 'package:timezone/timezone.dart' as tz;

void main() {
  late tz.Location fortaleza;

  setUpAll(() {
    initTimezones();
    fortaleza = tz.getLocation(kTargetTimeZone);
  });

  /// A local wall-clock instant in Fortaleza (UTC-3) as an absolute [DateTime].
  DateTime local(
    int year,
    int month,
    int day, [
    int hour = 0,
    int minute = 0,
  ]) => DateTime.utc(year, month, day, hour + 3, minute);

  group('LocalDate.from', () {
    test('23:59 e 00:01 caem em dias diferentes', () {
      expect(
        LocalDate.from(local(2026, 12, 7, 23, 59), fortaleza),
        const LocalDate(2026, 12, 7),
      );
      expect(
        LocalDate.from(local(2026, 12, 8, 0, 1), fortaleza),
        const LocalDate(2026, 12, 8),
      );
    });

    test('usa o fuso alvo, nao o instante UTC bruto', () {
      // 2026-12-14 02:00 UTC ainda é dia 13 em Fortaleza (UTC-3).
      final LocalDate date = LocalDate.from(
        DateTime.utc(2026, 12, 14, 2),
        fortaleza,
      );

      expect(date, const LocalDate(2026, 12, 13));
    });
  });

  group('parse/iso', () {
    test('faz round-trip', () {
      const LocalDate date = LocalDate(2026, 12, 7);

      expect(date.iso, '2026-12-07');
      expect(LocalDate.parse(date.iso), date);
    });

    test('preserva zeros a esquerda', () {
      expect(const LocalDate(2026, 1, 5).iso, '2026-01-05');
      expect(LocalDate.parse('2026-01-05'), const LocalDate(2026, 1, 5));
    });

    test('rejeita formato invalido', () {
      expect(() => LocalDate.parse('07/12/2026'), throwsFormatException);
    });
  });

  group('weekday', () {
    test('1=segunda .. 7=domingo', () {
      expect(const LocalDate(2026, 12, 7).weekday, 1);
      expect(const LocalDate(2026, 12, 13).weekday, 7);
    });
  });

  group('addDays', () {
    test('cruza o fim do mes', () {
      expect(
        const LocalDate(2026, 1, 31).addDays(1),
        const LocalDate(2026, 2, 1),
      );
    });

    test('cruza a virada de ano (ida e volta)', () {
      expect(
        const LocalDate(2026, 12, 31).addDays(1),
        const LocalDate(2027, 1, 1),
      );
      expect(
        const LocalDate(2027, 1, 1).addDays(-1),
        const LocalDate(2026, 12, 31),
      );
    });

    test('aceita deslocamentos maiores', () {
      expect(
        const LocalDate(2026, 12, 31).addDays(7),
        const LocalDate(2027, 1, 7),
      );
    });
  });

  group('ordenacao e igualdade', () {
    test('compareTo ordena ano, mes e dia', () {
      final List<LocalDate> dates = <LocalDate>[
        const LocalDate(2027, 1, 1),
        const LocalDate(2026, 12, 31),
        const LocalDate(2026, 12, 7),
        const LocalDate(2026, 1, 5),
      ]..sort();

      expect(dates, const <LocalDate>[
        LocalDate(2026, 1, 5),
        LocalDate(2026, 12, 7),
        LocalDate(2026, 12, 31),
        LocalDate(2027, 1, 1),
      ]);
    });

    test('== e hashCode', () {
      expect(const LocalDate(2026, 12, 7), const LocalDate(2026, 12, 7));
      expect(
        const LocalDate(2026, 12, 7).hashCode,
        const LocalDate(2026, 12, 7).hashCode,
      );
      expect(const LocalDate(2026, 12, 7), isNot(const LocalDate(2026, 12, 8)));
    });
  });
}
