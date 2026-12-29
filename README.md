# multilingual_calendar

A lightweight, **zero-dependency** Flutter calendar widget built for effortless multi-language apps.

Switch month names, weekday headers, first day of the week, numeral glyphs, and RTL layout with a single `locale` parameter — or supply your own `CalendarLocaleData` for any language in seconds.

## Features

- **Zero external dependencies** — only depends on Flutter.
- **11 built-in locales out of the box:**
  - `en` — English
  - `si` — Sinhala (සිංහල)
  - `ta` — Tamil (தமிழ்)
  - `ar` — Arabic (العربية, automatic RTL + Arabic-Indic numerals `٠–٩`)
  - `hi` — Hindi (हिन्दी, Devanagari numerals `०–९`)
  - `ur` — Urdu (اردو, automatic RTL + Urdu numerals `۰–۹`)
  - `fa` — Persian (فارسی, automatic RTL + Persian numerals `۰–۹`)
  - `bn` — Bengali (বাংলা, Bengali numerals `০–৯`)
  - `es` — Spanish (Español)
  - `fr` — French (Français)
  - `ja` — Japanese (日本語)
- **18 tree-shakable extra locales** via `package:multilingual_calendar/locales.dart`:
  - `de` (German), `pt` (Portuguese), `it` (Italian), `nl` (Dutch), `ru` (Russian), `uk` (Ukrainian), `pl` (Polish), `tr` (Turkish), `zh` (Simplified Chinese), `zhHant` (Traditional Chinese), `ko` (Korean), `id` (Indonesian), `ms` (Malay), `vi` (Vietnamese), `th` (Thai), `he` (Hebrew, RTL), `sv` (Swedish), and `el` (Greek).
  - Because extra locales are standalone `const` definitions outside the built-in registry, Dart completely tree-shakes any locale you don't use (0 bytes added to your app binary).
- **Territory-aware week starts** — region tags automatically pick the right default first day of the week without duplicating locale tables (e.g., `en_US` → Sunday vs `en_GB` → Monday, `fr_CA` → Sunday vs `fr_FR` → Monday, `ar_SA` → Sunday vs `ar_AE` → Saturday, `ta_IN` → Sunday vs `ta_LK` → Monday).
- **Swipe navigation (RTL-aware)** — swipe left/right on the calendar grid to switch months, automatically reversed for RTL locales.
- **Month/year quick picker** — tap the header title to jump directly to any month and year.
- **Custom locale registration & overrides** — register any language globally via `CalendarLocales.register(...)` or pass a `CalendarLocaleData` directly.
- **Automatic RTL layout** — wraps the calendar in `Directionality` automatically for RTL locales.
- **Configurable `firstDayOfWeek`** — Monday (`DateTime.monday`), Sunday (`DateTime.sunday`), Saturday (`DateTime.saturday`), or locale default.
- **Localized numerals** — optional localized digit formatting (e.g., `١, ٢, ٣` vs `1, 2, 3`).
- **Events & holiday markers** — pass `events: Map<DateTime, List<T>>` and `holidays: Set<DateTime>` (keys are normalized internally so time/timezone offsets never break lookups).
- **Flexible selection modes** — `CalendarSelectionMode.single`, `range`, and `multiple`.
- **Customizable UI** — style via `CalendarTheme` or provide a custom `dayBuilder`.

## Installation

Add `multilingual_calendar` to your `pubspec.yaml`:

```yaml
dependencies:
  multilingual_calendar: ^0.0.3
```

## Quick Start

```dart
import 'package:flutter/material.dart';
import 'package:multilingual_calendar/multilingual_calendar.dart';

LocalizedCalendar<String>(
  locale: 'si_LK', // Supports 'en', 'si', 'ta', 'ar' or region tags like 'ar_AE'
  firstDayOfWeek: DateTime.monday,
  selectedDate: _selectedDate,
  events: {
    DateTime(2026, 12, 25): ['Christmas Day'],
  },
  holidays: {
    DateTime(2026, 12, 25),
  },
  onDateSelected: (date) {
    setState(() => _selectedDate = date);
  },
)
```

## Selection Modes

### Date Range

```dart
LocalizedCalendar(
  locale: 'ar_AE',
  selectionMode: CalendarSelectionMode.range,
  selectedRange: _selectedRange,
  onRangeSelected: (range) {
    setState(() => _selectedRange = range);
  },
)
```

### Multiple Dates

```dart
LocalizedCalendar(
  locale: 'ta_IN',
  selectionMode: CalendarSelectionMode.multiple,
  selectedDates: _selectedDates,
  onMultipleDatesSelected: (dates) {
    setState(() => _selectedDates = dates);
  },
)
```

## Using Tree-Shakable Extra Locales

Import `package:multilingual_calendar/locales.dart` to opt into any of the 18 additional locales without adding unused languages to your app binary:

```dart
import 'package:multilingual_calendar/multilingual_calendar.dart';
import 'package:multilingual_calendar/locales.dart';

// Option 1: Pass directly (only `de` is compiled into your app)
LocalizedCalendar(
  localeData: CalendarExtraLocales.de,
  selectedDate: _selectedDate,
  onDateSelected: (date) => setState(() => _selectedDate = date),
);

// Option 2: Register once at startup to keep using string `locale:` tags
// (territory week-start overrides like `pt_BR` -> Sunday apply automatically!)
CalendarLocales.register('pt', CalendarExtraLocales.pt);
```

## Adding a Custom Locale

Register a custom locale once at startup so any `LocalizedCalendar(locale: 'nb_NO')` resolves it automatically:

```dart
CalendarLocales.register(
  'nb',
  const CalendarLocaleData(
    localeCode: 'nb',
    displayName: 'Norsk Bokmål',
    monthNames: [
      'Januar', 'Februar', 'Mars', 'April', 'Mai', 'Juni',
      'Juli', 'August', 'September', 'Oktober', 'November', 'Desember',
    ],
    shortMonthNames: [
      'Jan', 'Feb', 'Mar', 'Apr', 'Mai', 'Jun',
      'Jul', 'Aug', 'Sep', 'Okt', 'Nov', 'Des',
    ],
    weekdayNames: [
      'Mandag', 'Tirsdag', 'Onsdag', 'Torsdag', 'Fredag', 'Lørdag', 'Søndag',
    ],
    shortWeekdayNames: ['Man', 'Tir', 'Ons', 'Tor', 'Fre', 'Lør', 'Søn'],
    todayLabel: 'I dag',
  ),
);
```

### Optional: Loading Any CLDR Locale via `intl`

`multilingual_calendar` stays zero-dependency by default. If your app already depends on `intl` / `flutter_localizations`, you can construct a `CalendarLocaleData` from `DateFormat` symbols for any CLDR locale:

```dart
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:multilingual_calendar/multilingual_calendar.dart';

Future<CalendarLocaleData> calendarLocaleFromIntl(
  String locale, {
  bool isRtl = false,
  String todayLabel = 'Today',
}) async {
  await initializeDateFormatting(locale);
  final symbols = DateFormat.yMMMM(locale).dateSymbols;
  // `intl` orders weekdays Sunday..Saturday; rotate to Monday..Sunday.
  final weekdays = [...symbols.WEEKDAYS.skip(1), symbols.WEEKDAYS.first];
  final shortWeekdays = [
    ...symbols.SHORTWEEKDAYS.skip(1),
    symbols.SHORTWEEKDAYS.first,
  ];
  return CalendarLocaleData(
    localeCode: locale,
    displayName: locale,
    monthNames: symbols.MONTHS,
    shortMonthNames: symbols.SHORTMONTHS,
    weekdayNames: weekdays,
    shortWeekdayNames: shortWeekdays,
    isRtl: isRtl,
    // `intl` FIRSTDAYOFWEEK uses 0 = Monday .. 6 = Sunday -> DateTime 1..7
    defaultFirstDayOfWeek: symbols.FIRSTDAYOFWEEK + 1,
    todayLabel: todayLabel,
  );
}
```

## Example App

See the runnable demo in [`example/lib/main.dart`](example/lib/main.dart) featuring a live 11-locale dropdown, week-start picker, selection mode switcher, swipe navigation, month/year picker, and localized numeral toggle.
