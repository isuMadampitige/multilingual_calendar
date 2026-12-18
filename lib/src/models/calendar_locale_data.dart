import 'package:flutter/foundation.dart';

/// Holds all localized strings, text direction, numeral mapping, and default
/// week-start configuration for a calendar locale.
@immutable
class CalendarLocaleData {
  /// Creates a [CalendarLocaleData] instance.
  ///
  /// - [monthNames] and [shortMonthNames] must contain exactly 12 entries
  ///   ordered from January (index 0) to December (index 11).
  /// - [weekdayNames] and [shortWeekdayNames] must contain exactly 7 entries
  ///   ordered from Monday (index 0) to Sunday (index 6), matching
  ///   [DateTime.monday] (1) through [DateTime.sunday] (7).
  /// - [digits], if provided, must contain exactly 10 single-digit strings
  ///   for `0` through `9`.
  const CalendarLocaleData({
    required this.localeCode,
    required this.displayName,
    required this.monthNames,
    required this.shortMonthNames,
    required this.weekdayNames,
    required this.shortWeekdayNames,
    this.isRtl = false,
    this.defaultFirstDayOfWeek = DateTime.monday,
    this.digits,
    this.todayLabel = 'Today',
    this.previousMonthTooltip = 'Previous month',
    this.nextMonthTooltip = 'Next month',
  }) : assert(
          defaultFirstDayOfWeek >= DateTime.monday &&
              defaultFirstDayOfWeek <= DateTime.sunday,
          'defaultFirstDayOfWeek must be between DateTime.monday (1) and DateTime.sunday (7)',
        );

  /// Standard locale code such as `'en'`, `'si'`, `'ta'`, or `'ar'`.
  final String localeCode;

  /// Human-readable name of this locale (typically in its own script).
  final String displayName;

  /// Full month names from January (0) to December (11).
  final List<String> monthNames;

  /// Abbreviated month names from January (0) to December (11).
  final List<String> shortMonthNames;

  /// Full weekday names from Monday (0) to Sunday (6).
  final List<String> weekdayNames;

  /// Short weekday labels from Monday (0) to Sunday (6), used in the grid header.
  final List<String> shortWeekdayNames;

  /// Whether this locale uses right-to-left (RTL) layout.
  final bool isRtl;

  /// Default first day of the week (`DateTime.monday` .. `DateTime.sunday`).
  final int defaultFirstDayOfWeek;

  /// Optional localized digits (`0`..`9`), e.g. Arabic-Indic `['٠', ..., '٩']`.
  final List<String>? digits;

  /// Localized label for the "Today" action button.
  final String todayLabel;

  /// Tooltip for the previous-month navigation button.
  final String previousMonthTooltip;

  /// Tooltip for the next-month navigation button.
  final String nextMonthTooltip;

  /// Returns the full month name for a 1-based [month] (`1..12`).
  String monthName(int month) {
    assert(monthNames.length == 12, 'monthNames must have 12 items');
    assert(month >= 1 && month <= 12, 'month must be between 1 and 12');
    return monthNames[month - 1];
  }

  /// Returns the short month name for a 1-based [month] (`1..12`).
  String shortMonthName(int month) {
    assert(shortMonthNames.length == 12, 'shortMonthNames must have 12 items');
    assert(month >= 1 && month <= 12, 'month must be between 1 and 12');
    return shortMonthNames[month - 1];
  }

  /// Returns the full weekday name for a [DateTime.weekday] (`1..7`).
  String weekdayName(int weekday) {
    assert(weekdayNames.length == 7, 'weekdayNames must have 7 items');
    assert(weekday >= 1 && weekday <= 7, 'weekday must be between 1 and 7');
    return weekdayNames[weekday - 1];
  }

  /// Returns the short weekday name for a [DateTime.weekday] (`1..7`).
  String shortWeekdayName(int weekday) {
    assert(
      shortWeekdayNames.length == 7,
      'shortWeekdayNames must have 7 items',
    );
    assert(weekday >= 1 && weekday <= 7, 'weekday must be between 1 and 7');
    return shortWeekdayNames[weekday - 1];
  }

  /// Creates a modified copy of this [CalendarLocaleData].
  CalendarLocaleData copyWith({
    String? localeCode,
    String? displayName,
    List<String>? monthNames,
    List<String>? shortMonthNames,
    List<String>? weekdayNames,
    List<String>? shortWeekdayNames,
    bool? isRtl,
    int? defaultFirstDayOfWeek,
    List<String>? digits,
    bool clearDigits = false,
    String? todayLabel,
    String? previousMonthTooltip,
    String? nextMonthTooltip,
  }) {
    return CalendarLocaleData(
      localeCode: localeCode ?? this.localeCode,
      displayName: displayName ?? this.displayName,
      monthNames: monthNames ?? this.monthNames,
      shortMonthNames: shortMonthNames ?? this.shortMonthNames,
      weekdayNames: weekdayNames ?? this.weekdayNames,
      shortWeekdayNames: shortWeekdayNames ?? this.shortWeekdayNames,
      isRtl: isRtl ?? this.isRtl,
      defaultFirstDayOfWeek:
          defaultFirstDayOfWeek ?? this.defaultFirstDayOfWeek,
      digits: clearDigits ? null : (digits ?? this.digits),
      todayLabel: todayLabel ?? this.todayLabel,
      previousMonthTooltip: previousMonthTooltip ?? this.previousMonthTooltip,
      nextMonthTooltip: nextMonthTooltip ?? this.nextMonthTooltip,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CalendarLocaleData &&
        other.localeCode == localeCode &&
        other.displayName == displayName &&
        listEquals(other.monthNames, monthNames) &&
        listEquals(other.shortMonthNames, shortMonthNames) &&
        listEquals(other.weekdayNames, weekdayNames) &&
        listEquals(other.shortWeekdayNames, shortWeekdayNames) &&
        other.isRtl == isRtl &&
        other.defaultFirstDayOfWeek == defaultFirstDayOfWeek &&
        listEquals(other.digits, digits) &&
        other.todayLabel == todayLabel &&
        other.previousMonthTooltip == previousMonthTooltip &&
        other.nextMonthTooltip == nextMonthTooltip;
  }

  @override
  int get hashCode => Object.hash(
        localeCode,
        displayName,
        Object.hashAll(monthNames),
        Object.hashAll(shortMonthNames),
        Object.hashAll(weekdayNames),
        Object.hashAll(shortWeekdayNames),
        isRtl,
        defaultFirstDayOfWeek,
        digits == null ? null : Object.hashAll(digits!),
        todayLabel,
        previousMonthTooltip,
        nextMonthTooltip,
      );
}
