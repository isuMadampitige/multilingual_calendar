import 'package:flutter_test/flutter_test.dart';
import 'package:multilingual_calendar/multilingual_calendar.dart';
import 'package:multilingual_calendar_example/main.dart';

void main() {
  testWidgets('LocalizedCalendarDemoApp renders calendar and controls',
      (WidgetTester tester) async {
    await tester.pumpWidget(const LocalizedCalendarDemoApp());

    expect(find.text('Localized Calendar Demo'), findsOneWidget);
    expect(find.byType(LocalizedCalendar<String>), findsOneWidget);
    expect(find.text('Single'), findsOneWidget);
    expect(find.text('Range'), findsOneWidget);
    expect(find.text('Multiple'), findsOneWidget);
  });
}
