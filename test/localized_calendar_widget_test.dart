import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:multilingual_calendar/locales.dart';
import 'package:multilingual_calendar/multilingual_calendar.dart';

void main() {
  Widget wrap(Widget child) {
    return MaterialApp(
      home: Scaffold(
        body: Center(child: child),
      ),
    );
  }

  group('LocalizedCalendar widget', () {
    testWidgets('renders localized month header for Sinhala and Tamil',
        (tester) async {
      await tester.pumpWidget(
        wrap(
          LocalizedCalendar(
            locale: 'si_LK',
            initialFocusedMonth: DateTime(2026, 12, 1),
          ),
        ),
      );

      expect(find.text('දෙසැම්බර් 2026'), findsOneWidget);
      expect(find.text('සඳු'), findsOneWidget);

      await tester.pumpWidget(
        wrap(
          LocalizedCalendar(
            locale: 'ta_IN',
            initialFocusedMonth: DateTime(2026, 12, 1),
          ),
        ),
      );

      expect(find.text('டிசம்பர் 2026'), findsOneWidget);
      expect(find.text('திங்'), findsOneWidget);
    });

    testWidgets('applies RTL Directionality and Arabic-Indic numerals for ar',
        (tester) async {
      await tester.pumpWidget(
        wrap(
          LocalizedCalendar(
            locale: 'ar_AE',
            initialFocusedMonth: DateTime(2026, 12, 1),
          ),
        ),
      );

      final directionality = tester.widget<Directionality>(
        find
            .descendant(
              of: find.byType(LocalizedCalendar<dynamic>),
              matching: find.byType(Directionality),
            )
            .first,
      );
      expect(directionality.textDirection, TextDirection.rtl);
      expect(find.text('ديسمبر ٢٠٢٦'), findsOneWidget);
      expect(find.text('٢٥'), findsOneWidget);
    });

    testWidgets('navigates between months with previous and next buttons',
        (tester) async {
      DateTime? changedMonth;
      await tester.pumpWidget(
        wrap(
          LocalizedCalendar(
            locale: 'en',
            initialFocusedMonth: DateTime(2026, 12, 1),
            onMonthChanged: (m) => changedMonth = m,
          ),
        ),
      );

      expect(find.text('December 2026'), findsOneWidget);

      await tester
          .tap(find.byKey(const ValueKey('localized_calendar_next_month')));
      await tester.pumpAndSettle();

      expect(find.text('January 2027'), findsOneWidget);
      expect(changedMonth, DateTime(2027, 1, 1));

      await tester
          .tap(find.byKey(const ValueKey('localized_calendar_prev_month')));
      await tester.pumpAndSettle();

      expect(find.text('December 2026'), findsOneWidget);
      expect(changedMonth, DateTime(2026, 12, 1));
    });

    testWidgets('selects a single date on tap', (tester) async {
      DateTime? selected;
      await tester.pumpWidget(
        wrap(
          LocalizedCalendar(
            locale: 'en',
            initialFocusedMonth: DateTime(2026, 12, 1),
            onDateSelected: (d) => selected = d,
          ),
        ),
      );

      await tester.tap(
        find.byKey(const ValueKey('localized_calendar_day_2026_12_25')),
      );
      await tester.pump();

      expect(selected, DateTime(2026, 12, 25));
    });

    testWidgets('selects a date range across two taps', (tester) async {
      CalendarDateRange? range;

      await tester.pumpWidget(
        wrap(
          StatefulBuilder(
            builder: (context, setState) {
              return LocalizedCalendar(
                locale: 'en',
                initialFocusedMonth: DateTime(2026, 12, 1),
                selectionMode: CalendarSelectionMode.range,
                selectedRange: range,
                onRangeSelected: (r) => setState(() => range = r),
              );
            },
          ),
        ),
      );

      await tester.tap(
        find.byKey(const ValueKey('localized_calendar_day_2026_12_10')),
      );
      await tester.pump();
      expect(
          range,
          CalendarDateRange(
              start: DateTime(2026, 12, 10), end: DateTime(2026, 12, 10)));

      await tester.tap(
        find.byKey(const ValueKey('localized_calendar_day_2026_12_15')),
      );
      await tester.pump();
      expect(
          range,
          CalendarDateRange(
              start: DateTime(2026, 12, 10), end: DateTime(2026, 12, 15)));
    });

    testWidgets('toggles multiple dates in multiple selection mode',
        (tester) async {
      var selected = <DateTime>{};

      await tester.pumpWidget(
        wrap(
          StatefulBuilder(
            builder: (context, setState) {
              return LocalizedCalendar(
                locale: 'en',
                initialFocusedMonth: DateTime(2026, 12, 1),
                selectionMode: CalendarSelectionMode.multiple,
                selectedDates: selected,
                onMultipleDatesSelected: (dates) =>
                    setState(() => selected = dates),
              );
            },
          ),
        ),
      );

      await tester.tap(
        find.byKey(const ValueKey('localized_calendar_day_2026_12_5')),
      );
      await tester.pump();
      await tester.tap(
        find.byKey(const ValueKey('localized_calendar_day_2026_12_12')),
      );
      await tester.pump();
      expect(selected, {DateTime(2026, 12, 5), DateTime(2026, 12, 12)});

      // Tap Dec 5 again to deselect
      await tester.tap(
        find.byKey(const ValueKey('localized_calendar_day_2026_12_5')),
      );
      await tester.pump();
      expect(selected, {DateTime(2026, 12, 12)});
    });

    testWidgets('swipes left/right to change months in LTR and RTL',
        (tester) async {
      await tester.pumpWidget(
        wrap(
          LocalizedCalendar(
            locale: 'en',
            initialFocusedMonth: DateTime(2026, 6, 1),
          ),
        ),
      );
      expect(find.text('June 2026'), findsOneWidget);

      // LTR: swipe left -> next month (July)
      await tester.fling(
        find.byKey(const ValueKey('localized_calendar_swipe_area')),
        const Offset(-300, 0),
        800,
      );
      await tester.pumpAndSettle();
      expect(find.text('July 2026'), findsOneWidget);

      // LTR: swipe right -> previous month (June)
      await tester.fling(
        find.byKey(const ValueKey('localized_calendar_swipe_area')),
        const Offset(300, 0),
        800,
      );
      await tester.pumpAndSettle();
      expect(find.text('June 2026'), findsOneWidget);

      // RTL (Arabic): swipe right -> next month, swipe left -> previous month
      await tester.pumpWidget(
        wrap(
          LocalizedCalendar(
            locale: 'ar_AE',
            initialFocusedMonth: DateTime(2026, 6, 1),
          ),
        ),
      );
      expect(find.text('يونيو ٢٠٢٦'), findsOneWidget);

      await tester.fling(
        find.byKey(const ValueKey('localized_calendar_swipe_area')),
        const Offset(300, 0),
        800,
      );
      await tester.pumpAndSettle();
      expect(find.text('يوليو ٢٠٢٦'), findsOneWidget);

      await tester.fling(
        find.byKey(const ValueKey('localized_calendar_swipe_area')),
        const Offset(-300, 0),
        800,
      );
      await tester.pumpAndSettle();
      expect(find.text('يونيو ٢٠٢٦'), findsOneWidget);
    });

    testWidgets('opens month/year picker on header tap and jumps to selection',
        (tester) async {
      DateTime? changedMonth;
      await tester.pumpWidget(
        wrap(
          LocalizedCalendar(
            locale: 'en',
            initialFocusedMonth: DateTime(2026, 6, 1),
            onMonthChanged: (m) => changedMonth = m,
          ),
        ),
      );

      await tester
          .tap(find.byKey(const ValueKey('localized_calendar_header_title')));
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('localized_calendar_month_year_picker')),
        findsOneWidget,
      );

      // Advance year 2026 -> 2027 and tap March (month 3)
      await tester.tap(
        find.byKey(const ValueKey('localized_calendar_picker_next_year')),
      );
      await tester.pump();
      expect(find.text('2027'), findsOneWidget);

      await tester.tap(
        find.byKey(const ValueKey('localized_calendar_picker_month_3')),
      );
      await tester.pumpAndSettle();

      expect(find.text('March 2027'), findsOneWidget);
      expect(changedMonth, DateTime(2027, 3, 1));
    });

    testWidgets('switches week start for en_US (Sun) vs en_GB (Mon)',
        (tester) async {
      await tester.pumpWidget(
        wrap(
          LocalizedCalendar(
            locale: 'en_US',
            initialFocusedMonth: DateTime(2026, 12, 1),
          ),
        ),
      );

      final usSunX = tester.getTopLeft(find.text('Sun')).dx;
      final usMonX = tester.getTopLeft(find.text('Mon')).dx;
      expect(usSunX, lessThan(usMonX));

      await tester.pumpWidget(
        wrap(
          LocalizedCalendar(
            locale: 'en_GB',
            initialFocusedMonth: DateTime(2026, 12, 1),
          ),
        ),
      );

      final gbMonX = tester.getTopLeft(find.text('Mon')).dx;
      final gbSunX = tester.getTopLeft(find.text('Sun')).dx;
      expect(gbMonX, lessThan(gbSunX));
    });

    testWidgets('renders tree-shakable extra locale directly via localeData',
        (tester) async {
      await tester.pumpWidget(
        wrap(
          LocalizedCalendar(
            localeData: CalendarExtraLocales.de,
            initialFocusedMonth: DateTime(2026, 12, 1),
          ),
        ),
      );

      expect(find.text('Dezember 2026'), findsOneWidget);
      expect(find.text('Mo'), findsOneWidget);
    });
  });
}
