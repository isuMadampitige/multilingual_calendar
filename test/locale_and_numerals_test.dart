import 'package:flutter_test/flutter_test.dart';
import 'package:multilingual_calendar/multilingual_calendar.dart';

void main() {
  tearDown(CalendarLocales.clearCustomLocales);

  group('CalendarLocales', () {
    test('resolves all 11 built-in locales with region suffixes and hyphens',
        () {
      expect(CalendarLocales.resolve('en_US'), CalendarLocales.en);
      expect(CalendarLocales.resolve('si_LK'), CalendarLocales.si);
      expect(CalendarLocales.resolve('ta-IN'), CalendarLocales.ta);
      expect(CalendarLocales.resolve('ar_AE'), CalendarLocales.ar);
      expect(CalendarLocales.resolve('AR'), CalendarLocales.ar);
      expect(CalendarLocales.resolve('hi_IN'), CalendarLocales.hi);
      expect(CalendarLocales.resolve('ur_PK'), CalendarLocales.ur);
      expect(CalendarLocales.resolve('fa-IR'), CalendarLocales.fa);
      expect(CalendarLocales.resolve('bn_BD'), CalendarLocales.bn);
      expect(CalendarLocales.resolve('es_ES'), CalendarLocales.es);
      expect(CalendarLocales.resolve('fr_FR'), CalendarLocales.fr);
      expect(CalendarLocales.resolve('ja_JP'), CalendarLocales.ja);
    });

    test('all built-in locales have valid month, weekday, and digit counts',
        () {
      for (final code in CalendarLocales.supportedLocaleCodes) {
        final data = CalendarLocales.resolve(code);
        expect(data.monthNames, hasLength(12), reason: '$code monthNames');
        expect(
          data.shortMonthNames,
          hasLength(12),
          reason: '$code shortMonthNames',
        );
        expect(data.weekdayNames, hasLength(7), reason: '$code weekdayNames');
        expect(
          data.shortWeekdayNames,
          hasLength(7),
          reason: '$code shortWeekdayNames',
        );
        if (data.digits != null) {
          expect(data.digits, hasLength(10), reason: '$code digits');
        }
      }
      expect(CalendarLocales.ur.isRtl, isTrue);
      expect(CalendarLocales.fa.isRtl, isTrue);
      expect(CalendarLocales.hi.digits, isNotNull);
      expect(CalendarLocales.bn.digits, isNotNull);
    });

    test('falls back to English for unknown locales', () {
      expect(CalendarLocales.resolve('xx_YY'), CalendarLocales.en);
      expect(CalendarLocales.resolve(''), CalendarLocales.en);
    });

    test('supports registering and overriding custom locales', () {
      final german = CalendarLocales.en.copyWith(
        localeCode: 'de',
        displayName: 'Deutsch',
        todayLabel: 'Heute',
      );
      CalendarLocales.register('de', german);

      expect(CalendarLocales.resolve('de_DE').todayLabel, 'Heute');
      expect(CalendarLocales.supportedLocaleCodes, contains('de'));

      CalendarLocales.unregister('de');
      expect(CalendarLocales.resolve('de_DE'), CalendarLocales.en);
    });

    test('Arabic locale is RTL with Arabic-Indic digits', () {
      expect(CalendarLocales.ar.isRtl, isTrue);
      expect(CalendarLocales.ar.digits, hasLength(10));
      expect(CalendarLocales.ar.defaultFirstDayOfWeek, DateTime.saturday);
    });
  });

  group('NumeralFormatter', () {
    test('converts ASCII digits to Arabic-Indic digits', () {
      expect(
        NumeralFormatter.formatInt(2026, digits: CalendarLocales.ar.digits),
        '٢٠٢٦',
      );
      expect(
        NumeralFormatter.formatInt(15, digits: CalendarLocales.ar.digits),
        '١٥',
      );
    });

    test('returns Western digits when useLocalizedDigits is false', () {
      expect(
        NumeralFormatter.formatInt(
          2026,
          digits: CalendarLocales.ar.digits,
          useLocalizedDigits: false,
        ),
        '2026',
      );
    });
  });
}
