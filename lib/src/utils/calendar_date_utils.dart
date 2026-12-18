/// Pure-Dart date math helpers for calendar grid generation and normalized
/// date comparisons.
class CalendarDateUtils {
  CalendarDateUtils._();

  /// Strips the time component (hour, minute, second, millisecond, microsecond)
  /// from [date] and returns a local midnight [DateTime].
  static DateTime normalize(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  /// Returns `true` if [a] and [b] fall on the same calendar year, month, and
  /// day (ignoring time and timezone offset).
  static bool isSameDay(DateTime? a, DateTime? b) {
    if (a == null || b == null) return false;
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  /// Returns `true` if [a] and [b] fall in the same calendar year and month.
  static bool isSameMonth(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month;
  }

  /// Returns the number of days in the given [year] and [month] (`1..12`).
  ///
  /// Handles leap years (e.g. Feb 2024 -> 29, Feb 2026 -> 28, Feb 2000 -> 29,
  /// Feb 1900 -> 28).
  static int daysInMonth(int year, int month) {
    assert(month >= 1 && month <= 12, 'month must be between 1 and 12');
    return DateTime(year, month + 1, 0).day;
  }

  /// Returns a [DateTime] representing the first day of the month shifted by
  /// [monthOffset] from [month].
  static DateTime addMonths(DateTime month, int monthOffset) {
    return DateTime(month.year, month.month + monthOffset, 1);
  }

  /// Returns the 7 weekday constants (`DateTime.monday`..`DateTime.sunday`)
  /// rotated to start at [firstDayOfWeek].
  static List<int> orderedWeekdays(int firstDayOfWeek) {
    assert(
      firstDayOfWeek >= DateTime.monday && firstDayOfWeek <= DateTime.sunday,
      'firstDayOfWeek must be between DateTime.monday (1) and DateTime.sunday (7)',
    );
    return List<int>.generate(7, (index) {
      return ((firstDayOfWeek - 1 + index) % 7) + 1;
    });
  }

  /// Generates the visible month grid cells for [year] and [month].
  ///
  /// The returned list always contains a multiple of 7 normalized [DateTime]
  /// values:
  /// - 28, 35, or 42 cells when [fixedSixWeeks] is `false` (default)
  /// - Always 42 cells (6 rows × 7 columns) when [fixedSixWeeks] is `true`
  ///
  /// Leading days from the previous month and trailing days from the next month
  /// are included so every row is a complete 7-day week starting on
  /// [firstDayOfWeek].
  static List<DateTime> generateMonthGrid(
    int year,
    int month, {
    int firstDayOfWeek = DateTime.monday,
    bool fixedSixWeeks = false,
  }) {
    assert(month >= 1 && month <= 12, 'month must be between 1 and 12');
    assert(
      firstDayOfWeek >= DateTime.monday && firstDayOfWeek <= DateTime.sunday,
      'firstDayOfWeek must be between DateTime.monday (1) and DateTime.sunday (7)',
    );

    final firstOfMonth = DateTime(year, month, 1);
    final totalDaysInMonth = daysInMonth(year, month);
    final leadingDays = (firstOfMonth.weekday - firstDayOfWeek + 7) % 7;

    final rawCount = leadingDays + totalDaysInMonth;
    final totalCells = fixedSixWeeks ? 42 : ((rawCount + 6) ~/ 7) * 7;

    return List<DateTime>.generate(totalCells, (index) {
      return DateTime(year, month, 1 - leadingDays + index);
    });
  }

  /// Normalizes all keys in [events] to midnight [DateTime] values.
  ///
  /// If multiple keys fall on the same calendar day (with different times),
  /// their event lists are merged in iteration order.
  static Map<DateTime, List<T>> normalizeEvents<T>(
    Map<DateTime, List<T>> events,
  ) {
    final normalized = <DateTime, List<T>>{};
    for (final entry in events.entries) {
      final key = normalize(entry.key);
      normalized.putIfAbsent(key, () => <T>[]).addAll(entry.value);
    }
    return normalized;
  }

  /// Normalizes an iterable of [DateTime] values into a set of midnight dates.
  static Set<DateTime> normalizeDates(Iterable<DateTime> dates) {
    return dates.map(normalize).toSet();
  }

  /// Returns `true` if [date] is disabled based on optional inclusive [minDate]
  /// and [maxDate] bounds.
  static bool isDateDisabled(
    DateTime date, {
    DateTime? minDate,
    DateTime? maxDate,
  }) {
    final normalized = normalize(date);
    if (minDate != null && normalized.isBefore(normalize(minDate))) {
      return true;
    }
    if (maxDate != null && normalized.isAfter(normalize(maxDate))) {
      return true;
    }
    return false;
  }
}
