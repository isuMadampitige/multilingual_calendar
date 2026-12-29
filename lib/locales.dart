/// Optional, tree-shakable extra locales for `multilingual_calendar`.
///
/// Import this library to use additional languages without increasing app
/// bundle size for locales you do not reference:
///
/// ```dart
/// import 'package:multilingual_calendar/multilingual_calendar.dart';
/// import 'package:multilingual_calendar/locales.dart';
///
/// // Pass directly (only `de` is compiled into your app):
/// LocalizedCalendar(localeData: CalendarExtraLocales.de);
///
/// // Or register once at startup to use with `locale: 'de_DE'`:
/// CalendarLocales.register('de', CalendarExtraLocales.de);
/// ```
library;

export 'src/data/extra_locales.dart' show CalendarExtraLocales;
