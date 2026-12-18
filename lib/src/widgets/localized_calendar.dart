import 'package:flutter/material.dart';

import '../data/default_locales.dart';
import '../models/calendar_date_range.dart';
import '../models/calendar_locale_data.dart';
import '../models/calendar_selection_mode.dart';
import '../models/calendar_theme.dart';
import '../utils/calendar_date_utils.dart';
import 'calendar_grid.dart';
import 'calendar_header.dart';
import 'month_year_picker_dialog.dart';

/// A lightweight, zero-dependency localized calendar widget supporting
/// multi-language labels, automatic RTL layout, localized numerals,
/// holiday/event markers, and single, range, or multiple date selection.
///
/// Minimal usage:
/// ```dart
/// LocalizedCalendar(
///   locale: 'si_LK',
///   firstDayOfWeek: DateTime.monday,
///   selectedDate: _selectedDate,
///   events: {
///     DateTime(2026, 12, 25): ['Christmas Day'],
///   },
///   onDateSelected: (date) {
///     setState(() => _selectedDate = date);
///   },
/// )
/// ```
class LocalizedCalendar<T> extends StatefulWidget {
  /// Creates a [LocalizedCalendar].
  const LocalizedCalendar({
    super.key,
    this.locale = 'en',
    this.localeData,
    this.firstDayOfWeek,
    this.initialFocusedMonth,
    this.selectionMode = CalendarSelectionMode.single,
    this.selectedDate,
    this.onDateSelected,
    this.selectedRange,
    this.onRangeSelected,
    this.selectedDates = const {},
    this.onMultipleDatesSelected,
    this.onMonthChanged,
    this.minDate,
    this.maxDate,
    this.events = const {},
    this.holidays = const {},
    this.useLocalizedDigits = true,
    this.fixedSixWeeks = false,
    this.showOutsideDays = true,
    this.showTodayButton = false,
    this.enableSwipeNavigation = true,
    this.enableMonthYearPicker = true,
    this.maxEventDots = 3,
    this.theme = const CalendarTheme(),
    this.dayBuilder,
  }) : assert(
          firstDayOfWeek == null ||
              (firstDayOfWeek >= DateTime.monday &&
                  firstDayOfWeek <= DateTime.sunday),
          'firstDayOfWeek must be between DateTime.monday (1) and DateTime.sunday (7)',
        );

  /// Locale code such as `'en'`, `'si_LK'`, `'ta_IN'`, or `'ar_AE'`.
  ///
  /// Ignored if [localeData] is explicitly provided.
  final String locale;

  /// Explicit [CalendarLocaleData] override for full customization.
  final CalendarLocaleData? localeData;

  /// First day of the week (`DateTime.monday` .. `DateTime.sunday`).
  ///
  /// When `null`, uses [CalendarLocaleData.defaultFirstDayOfWeek].
  final int? firstDayOfWeek;

  /// Initial month displayed by the calendar. Defaults to [selectedDate],
  /// [selectedRange.start], or `DateTime.now()`.
  final DateTime? initialFocusedMonth;

  /// Controls whether the calendar selects a single date, a date range, or
  /// multiple dates.
  final CalendarSelectionMode selectionMode;

  /// Selected date when [selectionMode] is [CalendarSelectionMode.single].
  final DateTime? selectedDate;

  /// Called when a date is tapped in [CalendarSelectionMode.single].
  final ValueChanged<DateTime>? onDateSelected;

  /// Selected range when [selectionMode] is [CalendarSelectionMode.range].
  final CalendarDateRange? selectedRange;

  /// Called when the date range changes in [CalendarSelectionMode.range].
  final ValueChanged<CalendarDateRange?>? onRangeSelected;

  /// Selected dates when [selectionMode] is [CalendarSelectionMode.multiple].
  final Set<DateTime> selectedDates;

  /// Called when the set of selected dates changes in
  /// [CalendarSelectionMode.multiple].
  final ValueChanged<Set<DateTime>>? onMultipleDatesSelected;

  /// Called whenever the user navigates to a different month.
  final ValueChanged<DateTime>? onMonthChanged;

  /// Optional earliest selectable date (inclusive).
  final DateTime? minDate;

  /// Optional latest selectable date (inclusive).
  final DateTime? maxDate;

  /// Map of dates to events. Keys are normalized internally (time is ignored).
  final Map<DateTime, List<T>> events;

  /// Set of holiday dates to highlight. Dates are normalized internally.
  final Set<DateTime> holidays;

  /// Whether to render month years and day numbers using localized digits
  /// defined in [CalendarLocaleData.digits] (e.g. Arabic-Indic digits).
  final bool useLocalizedDigits;

  /// Whether to always render 6 rows (42 day cells) for a constant height.
  final bool fixedSixWeeks;

  /// Whether to show leading/trailing days from adjacent months.
  final bool showOutsideDays;

  /// Whether to display a localized "Today" button in the header.
  final bool showTodayButton;

  /// Whether horizontal swipe gestures on the calendar grid navigate between
  /// months (automatically reversed in RTL locales).
  final bool enableSwipeNavigation;

  /// Whether tapping the header month/year title opens a quick month & year
  /// picker dialog.
  final bool enableMonthYearPicker;

  /// Maximum number of event dots rendered inside a default day cell.
  final int maxEventDots;

  /// Visual styling overrides.
  final CalendarTheme theme;

  /// Optional builder to fully customize how each day cell is rendered.
  final CalendarDayBuilder<T>? dayBuilder;

  @override
  State<LocalizedCalendar<T>> createState() => _LocalizedCalendarState<T>();
}

class _LocalizedCalendarState<T> extends State<LocalizedCalendar<T>> {
  late DateTime _focusedMonth;
  DateTime? _rangeAnchor;

  CalendarLocaleData get _resolvedLocale =>
      widget.localeData ?? CalendarLocales.resolve(widget.locale);

  int get _effectiveFirstDayOfWeek =>
      widget.firstDayOfWeek ?? _resolvedLocale.defaultFirstDayOfWeek;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialFocusedMonth ??
        widget.selectedDate ??
        widget.selectedRange?.start ??
        DateTime.now();
    _focusedMonth = DateTime(initial.year, initial.month, 1);
  }

  @override
  void didUpdateWidget(covariant LocalizedCalendar<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectionMode != oldWidget.selectionMode) {
      _rangeAnchor = null;
    }
    if (widget.initialFocusedMonth != null &&
        widget.initialFocusedMonth != oldWidget.initialFocusedMonth) {
      _focusedMonth = DateTime(
        widget.initialFocusedMonth!.year,
        widget.initialFocusedMonth!.month,
        1,
      );
    }
  }

  void _changeMonth(int offset) {
    final nextMonth = CalendarDateUtils.addMonths(_focusedMonth, offset);
    setState(() {
      _focusedMonth = nextMonth;
    });
    widget.onMonthChanged?.call(nextMonth);
  }

  void _handleHorizontalDragEnd(DragEndDetails details) {
    final velocity = details.primaryVelocity;
    if (velocity == null || velocity.abs() < 200) return;

    final swipedLeft = velocity < 0;
    final goNext = _resolvedLocale.isRtl ? !swipedLeft : swipedLeft;

    if (goNext && _canGoNext) {
      _changeMonth(1);
    } else if (!goNext && _canGoPrevious) {
      _changeMonth(-1);
    }
  }

  Future<void> _openMonthYearPicker() async {
    final picked = await showDialog<DateTime>(
      context: context,
      builder: (context) => MonthYearPickerDialog(
        initialMonth: _focusedMonth,
        localeData: _resolvedLocale,
        useLocalizedDigits: widget.useLocalizedDigits,
        minDate: widget.minDate,
        maxDate: widget.maxDate,
        theme: widget.theme,
      ),
    );
    if (!mounted || picked == null) return;
    if (!CalendarDateUtils.isSameMonth(_focusedMonth, picked)) {
      setState(() {
        _focusedMonth = picked;
      });
      widget.onMonthChanged?.call(picked);
    }
  }

  void _jumpToToday() {
    final now = CalendarDateUtils.normalize(DateTime.now());
    final targetMonth = DateTime(now.year, now.month, 1);
    if (!CalendarDateUtils.isSameMonth(_focusedMonth, targetMonth)) {
      setState(() {
        _focusedMonth = targetMonth;
      });
      widget.onMonthChanged?.call(targetMonth);
    }
    if (widget.selectionMode == CalendarSelectionMode.single &&
        !CalendarDateUtils.isDateDisabled(
          now,
          minDate: widget.minDate,
          maxDate: widget.maxDate,
        )) {
      widget.onDateSelected?.call(now);
    }
  }

  bool get _canGoPrevious {
    if (widget.minDate == null) return true;
    final prevMonthEnd = DateTime(_focusedMonth.year, _focusedMonth.month, 0);
    return !prevMonthEnd.isBefore(CalendarDateUtils.normalize(widget.minDate!));
  }

  bool get _canGoNext {
    if (widget.maxDate == null) return true;
    final nextMonthStart =
        DateTime(_focusedMonth.year, _focusedMonth.month + 1, 1);
    return !nextMonthStart
        .isAfter(CalendarDateUtils.normalize(widget.maxDate!));
  }

  void _handleDayTapped(DateTime date) {
    final normalized = CalendarDateUtils.normalize(date);

    if (!CalendarDateUtils.isSameMonth(normalized, _focusedMonth)) {
      final newMonth = DateTime(normalized.year, normalized.month, 1);
      setState(() {
        _focusedMonth = newMonth;
      });
      widget.onMonthChanged?.call(newMonth);
    }

    switch (widget.selectionMode) {
      case CalendarSelectionMode.single:
        widget.onDateSelected?.call(normalized);
      case CalendarSelectionMode.range:
        _handleRangeTap(normalized);
      case CalendarSelectionMode.multiple:
        final updated = CalendarDateUtils.normalizeDates(widget.selectedDates);
        if (updated.contains(normalized)) {
          updated.remove(normalized);
        } else {
          updated.add(normalized);
        }
        widget.onMultipleDatesSelected?.call(updated);
    }
  }

  void _handleRangeTap(DateTime tapped) {
    final current = widget.selectedRange;

    if (_rangeAnchor == null) {
      if (current != null && current.start == current.end) {
        // Complete range from an externally provided single-day start
        final start = current.start;
        final range = tapped.isBefore(start)
            ? CalendarDateRange(start: tapped, end: start)
            : CalendarDateRange(start: start, end: tapped);
        widget.onRangeSelected?.call(range);
      } else {
        // Start a brand new range
        _rangeAnchor = tapped;
        widget.onRangeSelected?.call(
          CalendarDateRange(start: tapped, end: tapped),
        );
      }
    } else {
      final anchor = _rangeAnchor!;
      _rangeAnchor = null;
      final range = tapped.isBefore(anchor)
          ? CalendarDateRange(start: tapped, end: anchor)
          : CalendarDateRange(start: anchor, end: tapped);
      widget.onRangeSelected?.call(range);
    }
  }

  @override
  Widget build(BuildContext context) {
    final localeData = _resolvedLocale;
    final normalizedEvents =
        CalendarDateUtils.normalizeEvents<T>(widget.events);
    final normalizedHolidays =
        CalendarDateUtils.normalizeDates(widget.holidays);
    final normalizedSelectedDates =
        CalendarDateUtils.normalizeDates(widget.selectedDates);
    final normalizedSelectedDate = widget.selectedDate != null
        ? CalendarDateUtils.normalize(widget.selectedDate!)
        : null;
    final today = CalendarDateUtils.normalize(DateTime.now());

    final content = Container(
      padding: widget.theme.padding,
      decoration: BoxDecoration(
        color: widget.theme.backgroundColor,
        borderRadius: widget.theme.borderRadius,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CalendarHeader(
            focusedMonth: _focusedMonth,
            localeData: localeData,
            onPreviousMonth: () => _changeMonth(-1),
            onNextMonth: () => _changeMonth(1),
            onHeaderTap:
                widget.enableMonthYearPicker ? _openMonthYearPicker : null,
            onTodayPressed: _jumpToToday,
            showTodayButton: widget.showTodayButton,
            useLocalizedDigits: widget.useLocalizedDigits,
            canGoPrevious: _canGoPrevious,
            canGoNext: _canGoNext,
            theme: widget.theme,
          ),
          GestureDetector(
            key: const ValueKey('localized_calendar_swipe_area'),
            behavior: HitTestBehavior.translucent,
            onHorizontalDragEnd:
                widget.enableSwipeNavigation ? _handleHorizontalDragEnd : null,
            child: CalendarGrid<T>(
              focusedMonth: _focusedMonth,
              localeData: localeData,
              firstDayOfWeek: _effectiveFirstDayOfWeek,
              selectionMode: widget.selectionMode,
              today: today,
              events: normalizedEvents,
              holidays: normalizedHolidays,
              onDayTapped: _handleDayTapped,
              selectedDate: normalizedSelectedDate,
              selectedRange: widget.selectedRange,
              selectedDates: normalizedSelectedDates,
              minDate: widget.minDate,
              maxDate: widget.maxDate,
              useLocalizedDigits: widget.useLocalizedDigits,
              fixedSixWeeks: widget.fixedSixWeeks,
              showOutsideDays: widget.showOutsideDays,
              maxEventDots: widget.maxEventDots,
              theme: widget.theme,
              dayBuilder: widget.dayBuilder,
            ),
          ),
        ],
      ),
    );

    return Directionality(
      textDirection: localeData.isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: content,
    );
  }
}
