import 'package:flutter/material.dart';

import '../models/calendar_locale_data.dart';
import '../models/calendar_theme.dart';
import '../utils/numeral_formatter.dart';

/// Navigation header displaying the localized month/year title, previous and
/// next month buttons, and an optional "Today" button.
class CalendarHeader extends StatelessWidget {
  /// Creates a [CalendarHeader].
  const CalendarHeader({
    super.key,
    required this.focusedMonth,
    required this.localeData,
    required this.onPreviousMonth,
    required this.onNextMonth,
    this.onHeaderTap,
    this.onTodayPressed,
    this.showTodayButton = false,
    this.useLocalizedDigits = true,
    this.canGoPrevious = true,
    this.canGoNext = true,
    this.theme = const CalendarTheme(),
  });

  /// Currently displayed month (only year and month are used).
  final DateTime focusedMonth;

  /// Active locale strings and numeral configuration.
  final CalendarLocaleData localeData;

  /// Callback triggered when the previous-month button is pressed.
  final VoidCallback onPreviousMonth;

  /// Callback triggered when the next-month button is pressed.
  final VoidCallback onNextMonth;

  /// Optional callback triggered when tapping the month/year header title.
  final VoidCallback? onHeaderTap;

  /// Callback triggered when the "Today" button is pressed.
  final VoidCallback? onTodayPressed;

  /// Whether to show a "Today" shortcut button in the header.
  final bool showTodayButton;

  /// Whether to format the year with [CalendarLocaleData.digits].
  final bool useLocalizedDigits;

  /// Whether navigating to the previous month is enabled.
  final bool canGoPrevious;

  /// Whether navigating to the next month is enabled.
  final bool canGoNext;

  /// Visual theme overrides.
  final CalendarTheme theme;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final monthLabel = localeData.monthName(focusedMonth.month);
    final yearLabel = NumeralFormatter.formatInt(
      focusedMonth.year,
      digits: localeData.digits,
      useLocalizedDigits: useLocalizedDigits,
    );

    final titleStyle = theme.headerTextStyle ??
        textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
          color: colorScheme.onSurface,
        );

    final iconColor = theme.headerIconColor ?? colorScheme.onSurface;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          IconButton(
            key: const ValueKey('localized_calendar_prev_month'),
            onPressed: canGoPrevious ? onPreviousMonth : null,
            tooltip: localeData.previousMonthTooltip,
            icon: Icon(
              Icons.chevron_left,
              color: canGoPrevious ? iconColor : iconColor.withAlpha(90),
            ),
          ),
          Expanded(
            child: Center(
              child: onHeaderTap != null
                  ? InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: onHeaderTap,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(
                                '$monthLabel $yearLabel',
                                key: const ValueKey(
                                  'localized_calendar_header_title',
                                ),
                                style: titleStyle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 2),
                            Icon(
                              Icons.arrow_drop_down,
                              size: 20,
                              color: iconColor,
                            ),
                          ],
                        ),
                      ),
                    )
                  : Text(
                      '$monthLabel $yearLabel',
                      key: const ValueKey('localized_calendar_header_title'),
                      style: titleStyle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
            ),
          ),
          if (showTodayButton && onTodayPressed != null)
            TextButton(
              key: const ValueKey('localized_calendar_today_button'),
              onPressed: onTodayPressed,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                minimumSize: const Size(0, 36),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(localeData.todayLabel),
            ),
          IconButton(
            key: const ValueKey('localized_calendar_next_month'),
            onPressed: canGoNext ? onNextMonth : null,
            tooltip: localeData.nextMonthTooltip,
            icon: Icon(
              Icons.chevron_right,
              color: canGoNext ? iconColor : iconColor.withAlpha(90),
            ),
          ),
        ],
      ),
    );
  }
}
