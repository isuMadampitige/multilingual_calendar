import 'package:flutter/foundation.dart';

/// Represents an inclusive date range with normalized (midnight) start and end
/// dates.
@immutable
class CalendarDateRange {
  /// Creates a [CalendarDateRange] from [start] to [end].
  ///
  /// Time components are stripped so comparisons are timezone- and
  /// hour-independent. [end] must not be before [start].
  CalendarDateRange({
    required DateTime start,
    required DateTime end,
  })  : start = DateTime(start.year, start.month, start.day),
        end = DateTime(end.year, end.month, end.day) {
    if (this.end.isBefore(this.start)) {
      throw ArgumentError.value(
        end,
        'end',
        'End date (${this.end}) must not be before start date (${this.start}).',
      );
    }
  }

  /// Inclusive start date (time stripped).
  final DateTime start;

  /// Inclusive end date (time stripped).
  final DateTime end;

  /// Number of calendar days included in this range (minimum 1).
  int get durationInDays => end.difference(start).inDays + 1;

  /// Returns `true` if [date] falls on or between [start] and [end].
  bool contains(DateTime date) {
    final normalized = DateTime(date.year, date.month, date.day);
    return !normalized.isBefore(start) && !normalized.isAfter(end);
  }

  /// Returns `true` if [date] is strictly between [start] and [end]
  /// (excluding endpoints).
  bool isStrictlyBetween(DateTime date) {
    final normalized = DateTime(date.year, date.month, date.day);
    return normalized.isAfter(start) && normalized.isBefore(end);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CalendarDateRange &&
        other.start == start &&
        other.end == end;
  }

  @override
  int get hashCode => Object.hash(start, end);

  @override
  String toString() => 'CalendarDateRange(start: $start, end: $end)';
}
