import 'package:flutter_test/flutter_test.dart';
import 'package:multilingual_calendar/locales.dart';
import 'package:multilingual_calendar/multilingual_calendar.dart';

void main() {
  tearDown(CalendarLocales.clearCustomLocales);

  group('CalendarLocales', () {
    test('resolves all 11 built-in locales with region suffixes and hyphens',
        () {
      expect(CalendarLocales.resolve('en_GB'), CalendarLocales.en);
      expect(CalendarLocales.resolve('si_LK'), CalendarLocales.si);
      expect(CalendarLocales.resolve('ta-LK'), CalendarLocales.ta);
      expect(CalendarLocales.resolve('ar_AE'), CalendarLocales.ar);
      expect(CalendarLocales.resolve('AR'), CalendarLocales.ar);
      expect(CalendarLocales.resolve('hi_IN'), CalendarLocales.hi);
      expect(CalendarLocales.resolve('fa-IR'), CalendarLocales.fa);
      expect(CalendarLocales.resolve('bn_BD'), CalendarLocales.bn);
      expect(CalendarLocales.resolve('es_ES'), CalendarLocales.es);
      expect(CalendarLocales.resolve('fr_FR'), CalendarLocales.fr);
      expect(CalendarLocales.resolve('ja_JP'), CalendarLocales.ja);
    });

    test('applies territory-aware week-start defaults without duplicating data',
        () {
      // US vs UK English
      final enUs = CalendarLocales.resolve('en_US');
      expect(enUs.localeCode, 'en');
      expect(enUs.defaultFirstDayOfWeek, DateTime.sunday);

      final enGb = CalendarLocales.resolve('en_GB');
      expect(enGb.defaultFirstDayOfWeek, DateTime.monday);

      // Canadian French vs France French
      expect(
        CalendarLocales.resolve('fr_CA').defaultFirstDayOfWeek,
        DateTime.sunday,
      );
      expect(
        CalendarLocales.resolve('fr_FR').defaultFirstDayOfWeek,
        DateTime.monday,
      );

      // Mexican Spanish vs Spain Spanish
      expect(
        CalendarLocales.resolve('es-MX').defaultFirstDayOfWeek,
        DateTime.sunday,
      );
      expect(
        CalendarLocales.resolve('es-ES').defaultFirstDayOfWeek,
        DateTime.monday,
      );

      // Saudi Arabia Arabic (Sunday) vs UAE Arabic (Saturday)
      expect(
        CalendarLocales.resolve('ar_SA').defaultFirstDayOfWeek,
        DateTime.sunday,
      );
      expect(
        CalendarLocales.resolve('ar_AE').defaultFirstDayOfWeek,
        DateTime.saturday,
      );

      // Tamil in India (Sunday) vs Sri Lanka (Monday)
      expect(
        CalendarLocales.resolve('ta-IN').defaultFirstDayOfWeek,
        DateTime.sunday,
      );
      expect(
        CalendarLocales.resolve('ta_LK').defaultFirstDayOfWeek,
        DateTime.monday,
      );

      // Exact custom registration preserves explicit week start
      CalendarLocales.register(
        'en_US',
        CalendarLocales.en.copyWith(defaultFirstDayOfWeek: DateTime.monday),
      );
      expect(
        CalendarLocales.resolve('en_US').defaultFirstDayOfWeek,
        DateTime.monday,
      );

      // Script + territory tag (e.g. zh_Hans_CN)
      CalendarLocales.register('zh', CalendarExtraLocales.zh);
      expect(
        CalendarLocales.resolve('zh_Hans_CN').defaultFirstDayOfWeek,
        DateTime.sunday,
      );

      // Public territory helper
      expect(
        CalendarLocales.firstDayOfWeekForTerritory('US'),
        DateTime.sunday,
      );
      expect(
        CalendarLocales.firstDayOfWeekForTerritory('de'),
        DateTime.monday,
      );
      expect(
        CalendarLocales.firstDayOfWeekForTerritory('AE'),
        DateTime.saturday,
      );
      expect(CalendarLocales.firstDayOfWeekForTerritory('ZZ'), isNull);
    });

    test('all extra tree-shakable locales have valid data', () {
      const extras = [
        CalendarExtraLocales.de,
        CalendarExtraLocales.pt,
        CalendarExtraLocales.it,
        CalendarExtraLocales.nl,
        CalendarExtraLocales.ru,
        CalendarExtraLocales.uk,
        CalendarExtraLocales.pl,
        CalendarExtraLocales.tr,
        CalendarExtraLocales.zh,
        CalendarExtraLocales.zhHant,
        CalendarExtraLocales.ko,
        CalendarExtraLocales.id,
        CalendarExtraLocales.ms,
        CalendarExtraLocales.vi,
        CalendarExtraLocales.th,
        CalendarExtraLocales.he,
        CalendarExtraLocales.sv,
        CalendarExtraLocales.el,
      ];

      for (final data in extras) {
        expect(data.monthNames, hasLength(12),
            reason: '${data.localeCode} monthNames');
        expect(
          data.shortMonthNames,
          hasLength(12),
          reason: '${data.localeCode} shortMonthNames',
        );
        expect(
          data.weekdayNames,
          hasLength(7),
          reason: '${data.localeCode} weekdayNames',
        );
        expect(
          data.shortWeekdayNames,
          hasLength(7),
          reason: '${data.localeCode} shortWeekdayNames',
        );
        if (data.digits != null) {
          expect(data.digits, hasLength(10),
              reason: '${data.localeCode} digits');
        }
      }

      expect(CalendarExtraLocales.he.isRtl, isTrue);
      expect(CalendarExtraLocales.he.defaultFirstDayOfWeek, DateTime.sunday);
      expect(CalendarExtraLocales.de.defaultFirstDayOfWeek, DateTime.monday);

      // Registered extra locale also gets territory overrides (e.g. pt_BR -> Sunday)
      CalendarLocales.register('pt', CalendarExtraLocales.pt);
      expect(
        CalendarLocales.resolve('pt_BR').defaultFirstDayOfWeek,
        DateTime.sunday,
      );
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
