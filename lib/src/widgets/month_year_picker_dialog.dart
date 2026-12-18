import 'package:flutter/material.dart';

import '../models/calendar_locale_data.dart';
import '../models/calendar_theme.dart';
import '../utils/calendar_date_utils.dart';
import '../utils/numeral_formatter.dart';

/// A compact, localized month and year selector dialog triggered when tapping
/// the calendar header title.
class MonthYearPickerDialog extends StatefulWidget {
  /// Creates a [MonthYearPickerDialog].
  const MonthYearPickerDialog({
    super.key,
    required this.initialMonth,
    required this.localeData,
    this.useLocalizedDigits = true,
    this.minDate,
    this.maxDate,
    this.theme = const CalendarTheme(),
  });

  /// Currently focused month.
  final DateTime initialMonth;

  /// Active locale strings and numeral configuration.
  final CalendarLocaleData localeData;

  /// Whether to format year digits with [CalendarLocaleData.digits].
  final bool useLocalizedDigits;

  /// Optional earliest selectable date (inclusive).
  final DateTime? minDate;

  /// Optional latest selectable date (inclusive).
  final DateTime? maxDate;

  /// Visual theme overrides.
  final CalendarTheme theme;

  @override
  State<MonthYearPickerDialog> createState() => _MonthYearPickerDialogState();
}

class _MonthYearPickerDialogState extends State<MonthYearPickerDialog> {
  late int _selectedYear;

  @override
  void initState() {
    super.initState();
    _selectedYear = widget.initialMonth.year;
  }

  bool get _canGoPreviousYear =>
      widget.minDate == null || _selectedYear > widget.minDate!.year;

  bool get _canGoNextYear =>
      widget.maxDate == null || _selectedYear < widget.maxDate!.year;

  bool _isMonthDisabled(int month) {
    final monthStart = DateTime(_selectedYear, month, 1);
    final monthEnd = DateTime(_selectedYear, month + 1, 0);
    if (widget.minDate != null &&
        monthEnd.isBefore(CalendarDateUtils.normalize(widget.minDate!))) {
      return true;
    }
    if (widget.maxDate != null &&
        monthStart.isAfter(CalendarDateUtils.normalize(widget.maxDate!))) {
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final selectedBg = widget.theme.selectedDayColor ?? colorScheme.primary;
    final selectedFg =
        widget.theme.selectedDayTextStyle?.color ?? colorScheme.onPrimary;
    final iconColor = widget.theme.headerIconColor ?? colorScheme.onSurface;

    final yearLabel = NumeralFormatter.formatInt(
      _selectedYear,
      digits: widget.localeData.digits,
      useLocalizedDigits: widget.useLocalizedDigits,
    );

    return Directionality(
      textDirection:
          widget.localeData.isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Dialog(
        key: const ValueKey('localized_calendar_month_year_picker'),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    IconButton(
                      key:
                          const ValueKey('localized_calendar_picker_prev_year'),
                      onPressed: _canGoPreviousYear
                          ? () => setState(() => _selectedYear--)
                          : null,
                      icon: Icon(
                        Icons.chevron_left,
                        color: _canGoPreviousYear
                            ? iconColor
                            : iconColor.withAlpha(90),
                      ),
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          yearLabel,
                          key: const ValueKey('localized_calendar_picker_year'),
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      key:
                          const ValueKey('localized_calendar_picker_next_year'),
                      onPressed: _canGoNextYear
                          ? () => setState(() => _selectedYear++)
                          : null,
                      icon: Icon(
                        Icons.chevron_right,
                        color: _canGoNextYear
                            ? iconColor
                            : iconColor.withAlpha(90),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    childAspectRatio: 2.1,
                  ),
                  itemCount: 12,
                  itemBuilder: (context, index) {
                    final month = index + 1;
                    final disabled = _isMonthDisabled(month);
                    final isCurrent =
                        _selectedYear == widget.initialMonth.year &&
                            month == widget.initialMonth.month;

                    return Material(
                      color: isCurrent ? selectedBg : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                      child: InkWell(
                        key: ValueKey('localized_calendar_picker_month_$month'),
                        borderRadius: BorderRadius.circular(10),
                        onTap: disabled
                            ? null
                            : () => Navigator.of(context).pop(
                                  DateTime(_selectedYear, month, 1),
                                ),
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: isCurrent
                                ? null
                                : Border.all(
                                    color: colorScheme.outlineVariant,
                                  ),
                          ),
                          child: Text(
                            widget.localeData.shortMonthName(month),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.bodyMedium?.copyWith(
                              fontWeight:
                                  isCurrent ? FontWeight.w600 : FontWeight.w500,
                              color: isCurrent
                                  ? selectedFg
                                  : disabled
                                      ? colorScheme.onSurface.withAlpha(90)
                                      : colorScheme.onSurface,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
