import 'package:flutter/material.dart';

/// Visual styling configuration for [LocalizedCalendar].
///
/// Any property left `null` falls back to sensible defaults derived from
/// `Theme.of(context)`.
@immutable
class CalendarTheme {
  /// Creates a [CalendarTheme].
  const CalendarTheme({
    this.backgroundColor,
    this.borderRadius,
    this.padding = const EdgeInsets.all(12),
    this.headerTextStyle,
    this.headerIconColor,
    this.weekdayHeaderStyle,
    this.dayTextStyle,
    this.outsideMonthTextStyle,
    this.disabledDayTextStyle,
    this.selectedDayColor,
    this.selectedDayTextStyle,
    this.rangeHighlightColor,
    this.todayBorderColor,
    this.todayTextStyle,
    this.holidayTextStyle,
    this.holidayBackgroundColor,
    this.eventMarkerColor,
    this.cellBorderRadius = const BorderRadius.all(Radius.circular(10)),
  });

  /// Background color of the calendar container.
  final Color? backgroundColor;

  /// Border radius of the outer calendar container.
  final BorderRadius? borderRadius;

  /// Inner padding of the calendar container.
  final EdgeInsetsGeometry padding;

  /// Text style for the month and year header label.
  final TextStyle? headerTextStyle;

  /// Color of the previous/next navigation icons.
  final Color? headerIconColor;

  /// Text style for weekday column headers.
  final TextStyle? weekdayHeaderStyle;

  /// Text style for normal in-month day numbers.
  final TextStyle? dayTextStyle;

  /// Text style for days belonging to the previous or next month.
  final TextStyle? outsideMonthTextStyle;

  /// Text style for days outside `[minDate, maxDate]`.
  final TextStyle? disabledDayTextStyle;

  /// Fill color for selected days (and range start/end caps).
  final Color? selectedDayColor;

  /// Text style for selected days.
  final TextStyle? selectedDayTextStyle;

  /// Background highlight color for days strictly inside a selected range.
  final Color? rangeHighlightColor;

  /// Outline color for today's cell when not selected.
  final Color? todayBorderColor;

  /// Text style for today's cell when not selected.
  final TextStyle? todayTextStyle;

  /// Text style for holiday cells when not selected.
  final TextStyle? holidayTextStyle;

  /// Subtle background fill for holiday cells when not selected.
  final Color? holidayBackgroundColor;

  /// Color of event marker dots beneath day numbers.
  final Color? eventMarkerColor;

  /// Border radius of individual day cells.
  final BorderRadius cellBorderRadius;
}
