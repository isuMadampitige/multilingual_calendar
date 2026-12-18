/// A lightweight, zero-dependency Flutter calendar widget with built-in
/// multi-language support, automatic RTL layout, localized numerals,
/// holiday/event markers, and flexible date selection modes.
library;

export 'src/data/default_locales.dart';
export 'src/models/calendar_date_range.dart';
export 'src/models/calendar_locale_data.dart';
export 'src/models/calendar_selection_mode.dart';
export 'src/models/calendar_theme.dart';
export 'src/utils/calendar_date_utils.dart';
export 'src/utils/numeral_formatter.dart';
export 'src/widgets/calendar_grid.dart'
    show CalendarDayBuilder, CalendarDayDetails, CalendarGrid;
export 'src/widgets/calendar_header.dart' show CalendarHeader;
export 'src/widgets/localized_calendar.dart' show LocalizedCalendar;
export 'src/widgets/month_year_picker_dialog.dart' show MonthYearPickerDialog;
