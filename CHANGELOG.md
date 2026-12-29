## 0.0.3

- **18 new tree-shakable extra locales** available via `package:multilingual_calendar/locales.dart` (`CalendarExtraLocales`): German (`de`), Portuguese (`pt`), Italian (`it`), Dutch (`nl`), Russian (`ru`), Ukrainian (`uk`), Polish (`pl`), Turkish (`tr`), Simplified Chinese (`zh`), Traditional Chinese (`zhHant`), Korean (`ko`), Indonesian (`id`), Malay (`ms`), Vietnamese (`vi`), Thai (`th`), Hebrew (`he`, RTL), Swedish (`sv`), and Greek (`el`). Unused extra locales are completely tree-shaken from compiled app binaries.
- **Territory-aware week-start defaults**: `CalendarLocales.resolve(...)` now automatically adjusts `defaultFirstDayOfWeek` for regional locale tags (e.g., `en_US` → Sunday vs `en_GB` → Monday, `fr_CA` → Sunday vs `fr_FR` → Monday, `es_MX` → Sunday vs `es_ES` → Monday, `ar_SA` → Sunday vs `ar_AE` → Saturday, `ta_IN` → Sunday vs `ta_LK` → Monday) without duplicating locale data.
- Added `CalendarLocales.firstDayOfWeekForTerritory(String territoryCode)` helper.
- Updated `README.md` with documentation for tree-shakable extra locales, territory week-start resolution, and an optional `intl` adapter recipe.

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
