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
  multilingual_calendar: ^0.0.1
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

## Adding a Custom Locale

Register a locale once at startup so any `LocalizedCalendar(locale: 'fr_FR')` resolves it automatically:

```dart
CalendarLocales.register(
  'fr',
  const CalendarLocaleData(
    localeCode: 'fr',
    displayName: 'Français',
    monthNames: [
      'Janvier', 'Février', 'Mars', 'Avril', 'Mai', 'Juin',
      'Juillet', 'Août', 'Septembre', 'Octobre', 'Novembre', 'Décembre',
    ],
    shortMonthNames: [
      'Jan', 'Fév', 'Mar', 'Avr', 'Mai', 'Juin',
      'Juil', 'Août', 'Sep', 'Oct', 'Nov', 'Déc',
    ],
    weekdayNames: [
      'Lundi', 'Mardi', 'Mercredi', 'Jeudi', 'Vendredi', 'Samedi', 'Dimanche',
    ],
    shortWeekdayNames: ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim'],
    todayLabel: "Aujourd'hui",
  ),
);
```

## Example App

See the runnable demo in [`example/lib/main.dart`](example/lib/main.dart) featuring a live 11-locale dropdown, week-start picker, selection mode switcher, swipe navigation, month/year picker, and localized numeral toggle.
