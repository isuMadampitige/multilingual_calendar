## 0.0.2

- Updated package description to list all 11 built-in locales.
- Added GitHub `repository` and `issue_tracker` links to `pubspec.yaml`.

## 0.0.1

- Initial release of `multilingual_calendar`.
- Zero-dependency multi-language calendar widget with 11 built-in locales: English (`en`), Sinhala (`si`), Tamil (`ta`), Arabic (`ar`), Hindi (`hi`), Urdu (`ur`), Persian (`fa`), Bengali (`bn`), Spanish (`es`), French (`fr`), and Japanese (`ja`).
- Custom locale registration via `CalendarLocales.register(...)` and direct `CalendarLocaleData` overrides.
- Automatic RTL layout (`ar`, `ur`, `fa`) and localized numeral formatting (Arabic-Indic, Devanagari, Urdu/Persian, Bengali).
- RTL-aware horizontal swipe navigation between months and tappable header month/year quick picker dialog.
- Configurable `firstDayOfWeek`, event markers (`Map<DateTime, List<T>>`), holiday highlighting (`Set<DateTime>`), and `minDate`/`maxDate` bounds.
- Single, range, and multiple date selection modes.
- Pure-Dart `CalendarDateUtils` and `NumeralFormatter` helpers with unit and widget tests.
