import 'package:flutter/material.dart';

import '../models/calendar_date_range.dart';
import '../models/calendar_locale_data.dart';
import '../models/calendar_selection_mode.dart';
import '../models/calendar_theme.dart';
import '../utils/calendar_date_utils.dart';
import '../utils/numeral_formatter.dart';

/// Immutable snapshot of a single day cell's state, passed to custom
/// `dayBuilder` callbacks.
@immutable
class CalendarDayDetails<T> {
  /// Creates a [CalendarDayDetails].
  const CalendarDayDetails({
    required this.date,
    required this.formattedDay,
    required this.isSelected,
    required this.isRangeStart,
    required this.isRangeEnd,
    required this.isInRange,
    required this.isToday,
    required this.isOutsideMonth,
    required this.isDisabled,
    required this.isHoliday,
    required this.events,
  });

  /// Normalized calendar date for this cell.
  final DateTime date;

  /// Day number formatted according to the active locale and numeral settings.
  final String formattedDay;

  /// Whether this cell is actively selected (single, multi, or range cap).
  final bool isSelected;

  /// Whether this cell is the start of the active [CalendarDateRange].
  final bool isRangeStart;

  /// Whether this cell is the end of the active [CalendarDateRange].
  final bool isRangeEnd;

  /// Whether this cell lies strictly between the range start and end.
  final bool isInRange;

  /// Whether this cell matches today's date.
  final bool isToday;

  /// Whether this cell belongs to the previous or next month.
  final bool isOutsideMonth;

  /// Whether this cell is outside `[minDate, maxDate]`.
  final bool isDisabled;

  /// Whether this cell is marked as a holiday.
  final bool isHoliday;

  /// Events associated with this calendar day.
  final List<T> events;
}

/// Signature for building a custom day cell widget.
typedef CalendarDayBuilder<T> = Widget Function(
  BuildContext context,
  CalendarDayDetails<T> details,
);

/// Renders the localized weekday header row and the 7-column day grid.
class CalendarGrid<T> extends StatelessWidget {
  /// Creates a [CalendarGrid].
  const CalendarGrid({
    super.key,
    required this.focusedMonth,
    required this.localeData,
    required this.firstDayOfWeek,
    required this.selectionMode,
    required this.today,
    required this.events,
    required this.holidays,
    required this.onDayTapped,
    this.selectedDate,
    this.selectedRange,
    this.selectedDates = const {},
    this.minDate,
    this.maxDate,
    this.useLocalizedDigits = true,
    this.fixedSixWeeks = false,
    this.showOutsideDays = true,
    this.maxEventDots = 3,
    this.theme = const CalendarTheme(),
    this.dayBuilder,
  });

  /// Month currently being displayed.
  final DateTime focusedMonth;

  /// Active locale data.
  final CalendarLocaleData localeData;

  /// First weekday column (`DateTime.monday`..`DateTime.sunday`).
  final int firstDayOfWeek;

  /// Active selection mode.
  final CalendarSelectionMode selectionMode;

  /// Normalized date representing "today".
  final DateTime today;

  /// Normalized map of events per day.
  final Map<DateTime, List<T>> events;

  /// Normalized set of holiday dates.
  final Set<DateTime> holidays;

  /// Callback invoked when an enabled day cell is tapped.
  final ValueChanged<DateTime> onDayTapped;

  /// Currently selected date in [CalendarSelectionMode.single].
  final DateTime? selectedDate;

  /// Currently selected range in [CalendarSelectionMode.range].
  final CalendarDateRange? selectedRange;

  /// Currently selected dates in [CalendarSelectionMode.multiple].
  final Set<DateTime> selectedDates;

  /// Optional earliest selectable date.
  final DateTime? minDate;

  /// Optional latest selectable date.
  final DateTime? maxDate;

  /// Whether to render day numbers using localized digits if available.
  final bool useLocalizedDigits;

  /// Whether to always render 6 rows (42 cells).
  final bool fixedSixWeeks;

  /// Whether to display days from the previous and next months.
  final bool showOutsideDays;

  /// Maximum number of event indicator dots rendered under a day number.
  final int maxEventDots;

  /// Visual theme overrides.
  final CalendarTheme theme;

  /// Optional custom day cell builder.
  final CalendarDayBuilder<T>? dayBuilder;

  @override
  Widget build(BuildContext context) {
    final weekdays = CalendarDateUtils.orderedWeekdays(firstDayOfWeek);
    final cells = CalendarDateUtils.generateMonthGrid(
      focusedMonth.year,
      focusedMonth.month,
      firstDayOfWeek: firstDayOfWeek,
      fixedSixWeeks: fixedSixWeeks,
    );

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final weekdayStyle = theme.weekdayHeaderStyle ??
        textTheme.labelMedium?.copyWith(
          color: colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w600,
        );

    final rowCount = cells.length ~/ 7;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Weekday header row
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(
            children: [
              for (final weekday in weekdays)
                Expanded(
                  child: Center(
                    child: Text(
                      localeData.shortWeekdayName(weekday),
                      style: weekdayStyle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
            ],
          ),
        ),
        // Day rows
        for (var row = 0; row < rowCount; row++)
          Row(
            children: [
              for (var col = 0; col < 7; col++)
                Expanded(
                  child: _buildCell(context, cells[row * 7 + col]),
                ),
            ],
          ),
      ],
    );
  }

  Widget _buildCell(BuildContext context, DateTime date) {
    final isOutsideMonth = !CalendarDateUtils.isSameMonth(date, focusedMonth);

    if (isOutsideMonth && !showOutsideDays) {
      return const SizedBox(height: 44);
    }

    final isDisabled = CalendarDateUtils.isDateDisabled(
      date,
      minDate: minDate,
      maxDate: maxDate,
    );
    final isToday = CalendarDateUtils.isSameDay(date, today);
    final isHoliday = holidays.contains(date);
    final dayEvents = events[date] ?? const [];

    bool isSelected = false;
    bool isRangeStart = false;
    bool isRangeEnd = false;
    bool isInRange = false;

    switch (selectionMode) {
      case CalendarSelectionMode.single:
        isSelected = CalendarDateUtils.isSameDay(date, selectedDate);
      case CalendarSelectionMode.range:
        if (selectedRange != null) {
          isRangeStart =
              CalendarDateUtils.isSameDay(date, selectedRange!.start);
          isRangeEnd = CalendarDateUtils.isSameDay(date, selectedRange!.end);
          isInRange = selectedRange!.isStrictlyBetween(date);
          isSelected = isRangeStart || isRangeEnd;
        }
      case CalendarSelectionMode.multiple:
        isSelected = selectedDates.contains(date);
    }

    final formattedDay = NumeralFormatter.formatInt(
      date.day,
      digits: localeData.digits,
      useLocalizedDigits: useLocalizedDigits,
    );

    final details = CalendarDayDetails<T>(
      date: date,
      formattedDay: formattedDay,
      isSelected: isSelected,
      isRangeStart: isRangeStart,
      isRangeEnd: isRangeEnd,
      isInRange: isInRange,
      isToday: isToday,
      isOutsideMonth: isOutsideMonth,
      isDisabled: isDisabled,
      isHoliday: isHoliday,
      events: dayEvents,
    );

    final child = dayBuilder != null
        ? dayBuilder!(context, details)
        : _DefaultDayCell<T>(
            details: details,
            theme: theme,
            maxEventDots: maxEventDots,
          );

    return Semantics(
      button: !isDisabled,
      selected: isSelected,
      enabled: !isDisabled,
      label: '${localeData.monthName(date.month)} ${date.day}, ${date.year}',
      child: InkWell(
        key: ValueKey(
            'localized_calendar_day_${date.year}_${date.month}_${date.day}'),
        borderRadius: theme.cellBorderRadius,
        onTap: isDisabled ? null : () => onDayTapped(date),
        child: child,
      ),
    );
  }
}

class _DefaultDayCell<T> extends StatelessWidget {
  const _DefaultDayCell({
    required this.details,
    required this.theme,
    required this.maxEventDots,
  });

  final CalendarDayDetails<T> details;
  final CalendarTheme theme;
  final int maxEventDots;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final selectedBg = theme.selectedDayColor ?? colorScheme.primary;
    final rangeBg =
        theme.rangeHighlightColor ?? colorScheme.primary.withAlpha(36);
    final holidayBg = theme.holidayBackgroundColor ??
        colorScheme.errorContainer.withAlpha(90);
    final todayBorder = theme.todayBorderColor ?? colorScheme.primary;
    final dotColor = details.isSelected
        ? (theme.selectedDayTextStyle?.color ?? colorScheme.onPrimary)
        : (theme.eventMarkerColor ?? colorScheme.primary);

    Color? backgroundColor;
    BoxBorder? border;

    if (details.isSelected) {
      backgroundColor = selectedBg;
    } else if (details.isInRange) {
      backgroundColor = rangeBg;
    } else if (details.isHoliday && !details.isOutsideMonth) {
      backgroundColor = holidayBg;
    }

    if (details.isToday && !details.isSelected) {
      border = Border.all(color: todayBorder, width: 1.5);
    }

    TextStyle textStyle;
    if (details.isDisabled) {
      textStyle = theme.disabledDayTextStyle ??
          textTheme.bodyMedium!.copyWith(
            color: colorScheme.onSurface.withAlpha(70),
          );
    } else if (details.isSelected) {
      textStyle = theme.selectedDayTextStyle ??
          textTheme.bodyMedium!.copyWith(
            color: colorScheme.onPrimary,
            fontWeight: FontWeight.w600,
          );
    } else if (details.isOutsideMonth) {
      textStyle = theme.outsideMonthTextStyle ??
          textTheme.bodyMedium!.copyWith(
            color: colorScheme.onSurface.withAlpha(105),
          );
    } else if (details.isHoliday) {
      textStyle = theme.holidayTextStyle ??
          textTheme.bodyMedium!.copyWith(
            color: colorScheme.error,
            fontWeight: FontWeight.w600,
          );
    } else if (details.isToday) {
      textStyle = theme.todayTextStyle ??
          textTheme.bodyMedium!.copyWith(
            color: colorScheme.primary,
            fontWeight: FontWeight.w700,
          );
    } else {
      textStyle = theme.dayTextStyle ??
          textTheme.bodyMedium!.copyWith(
            color: colorScheme.onSurface,
          );
    }

    final dotCount = details.events.length.clamp(0, maxEventDots);

    return Container(
      height: 44,
      margin: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: backgroundColor,
        border: border,
        borderRadius: theme.cellBorderRadius,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            details.formattedDay,
            style: textStyle,
            maxLines: 1,
          ),
          if (dotCount > 0) ...[
            const SizedBox(height: 2),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = 0; i < dotCount; i++)
                  Container(
                    width: 4,
                    height: 4,
                    margin: const EdgeInsets.symmetric(horizontal: 1),
                    decoration: BoxDecoration(
                      color: dotColor,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
