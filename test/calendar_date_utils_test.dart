import 'package:flutter_test/flutter_test.dart';
import 'package:multilingual_calendar/multilingual_calendar.dart';

void main() {
  group('CalendarDateUtils', () {
    test('normalize strips time components', () {
      final dt = DateTime(2026, 12, 25, 18, 45, 30, 123);
      expect(CalendarDateUtils.normalize(dt), DateTime(2026, 12, 25));
    });

    test('daysInMonth handles leap years and standard years', () {
      expect(CalendarDateUtils.daysInMonth(2024, 2), 29);
      expect(CalendarDateUtils.daysInMonth(2026, 2), 28);
      expect(CalendarDateUtils.daysInMonth(2000, 2), 29);
      expect(CalendarDateUtils.daysInMonth(1900, 2), 28);
      expect(CalendarDateUtils.daysInMonth(2026, 12), 31);
      expect(CalendarDateUtils.daysInMonth(2026, 4), 30);
    });

    test('orderedWeekdays rotates correctly for Monday, Sunday, Saturday', () {
      expect(
        CalendarDateUtils.orderedWeekdays(DateTime.monday),
        [1, 2, 3, 4, 5, 6, 7],
      );
      expect(
        CalendarDateUtils.orderedWeekdays(DateTime.sunday),
        [7, 1, 2, 3, 4, 5, 6],
      );
      expect(
        CalendarDateUtils.orderedWeekdays(DateTime.saturday),
        [6, 7, 1, 2, 3, 4, 5],
      );
    });

    test('generateMonthGrid for Feb 2026 starting Sunday has 28 cells', () {
      // Feb 1, 2026 is a Sunday, and Feb 2026 has 28 days -> exact 4 rows!
      final cells = CalendarDateUtils.generateMonthGrid(
        2026,
        2,
        firstDayOfWeek: DateTime.sunday,
      );
      expect(cells.length, 28);
      expect(cells.first, DateTime(2026, 2, 1));
      expect(cells.last, DateTime(2026, 2, 28));
    });

    test('generateMonthGrid for Feb 2026 starting Monday has 35 cells', () {
      // Feb 1, 2026 is Sunday -> 6 leading days (Mon Jan 26..Sat Jan 31) + 28 days = 34 -> 35 cells
      final cells = CalendarDateUtils.generateMonthGrid(
        2026,
        2,
        firstDayOfWeek: DateTime.monday,
      );
      expect(cells.length, 35);
      expect(cells.first, DateTime(2026, 1, 26));
      expect(cells.last, DateTime(2026, 3, 1));
    });

    test('generateMonthGrid respects fixedSixWeeks', () {
      final cells = CalendarDateUtils.generateMonthGrid(
        2026,
        2,
        firstDayOfWeek: DateTime.sunday,
        fixedSixWeeks: true,
      );
      expect(cells.length, 42);
      expect(cells.first, DateTime(2026, 2, 1));
      expect(cells.last, DateTime(2026, 3, 14));
    });

    test('generateMonthGrid for leap year Feb 2024 includes Feb 29', () {
      final cells = CalendarDateUtils.generateMonthGrid(
        2024,
        2,
        firstDayOfWeek: DateTime.monday,
      );
      expect(cells, contains(DateTime(2024, 2, 29)));
      expect(cells.length % 7, 0);
    });

    test('normalizeEvents merges events on same calendar day', () {
      final map = CalendarDateUtils.normalizeEvents({
        DateTime(2026, 12, 25, 9, 0): ['Morning'],
        DateTime(2026, 12, 25, 18, 30): ['Evening'],
      });
      expect(map.length, 1);
      expect(map[DateTime(2026, 12, 25)], ['Morning', 'Evening']);
    });

    test('CalendarDateRange normalizes dates and checks membership', () {
      final range = CalendarDateRange(
        start: DateTime(2026, 12, 10, 14, 0),
        end: DateTime(2026, 12, 15, 8, 0),
      );
      expect(range.durationInDays, 6);
      expect(range.contains(DateTime(2026, 12, 10, 23, 59)), isTrue);
      expect(range.contains(DateTime(2026, 12, 12)), isTrue);
      expect(range.isStrictlyBetween(DateTime(2026, 12, 10)), isFalse);
      expect(range.isStrictlyBetween(DateTime(2026, 12, 12)), isTrue);
      expect(range.contains(DateTime(2026, 12, 16)), isFalse);
    });

    test('CalendarDateRange throws when end is before start', () {
      expect(
        () => CalendarDateRange(
          start: DateTime(2026, 12, 15),
          end: DateTime(2026, 12, 10),
        ),
        throwsArgumentError,
      );
    });
  });
}
