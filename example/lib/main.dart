import 'package:flutter/material.dart';
import 'package:multilingual_calendar/multilingual_calendar.dart';

void main() {
  runApp(const LocalizedCalendarDemoApp());
}

class LocalizedCalendarDemoApp extends StatelessWidget {
  const LocalizedCalendarDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Localized Calendar Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const CalendarDemoPage(),
    );
  }
}

class CalendarDemoPage extends StatefulWidget {
  const CalendarDemoPage({super.key});

  @override
  State<CalendarDemoPage> createState() => _CalendarDemoPageState();
}

class _CalendarDemoPageState extends State<CalendarDemoPage> {
  String _locale = 'en';
  CalendarSelectionMode _selectionMode = CalendarSelectionMode.single;
  int? _firstDayOfWeek;
  bool _useLocalizedDigits = true;

  DateTime? _selectedDate = DateTime.now();
  CalendarDateRange? _selectedRange;
  Set<DateTime> _selectedDates = {};

  late final Map<DateTime, List<String>> _events = {
    DateTime.now(): ['Today\'s Standup', 'Design Review'],
    DateTime.now().add(const Duration(days: 2)): ['Release v0.0.1'],
    DateTime(DateTime.now().year, DateTime.now().month, 15): [
      'Monthly Sync',
      'Team Lunch',
      'Demo Recording',
    ],
    DateTime(DateTime.now().year, 12, 25): ['Christmas Day'],
  };

  late final Set<DateTime> _holidays = {
    DateTime(DateTime.now().year, DateTime.now().month, 1),
    DateTime(DateTime.now().year, 12, 25),
  };

  static const _localeOptions = <String, String>{
    'en': 'English (en)',
    'si_LK': 'සිංහල (si_LK)',
    'ta_IN': 'தமிழ் (ta_IN)',
    'ar_AE': 'العربية (ar_AE — RTL)',
    'hi_IN': 'हिन्दी (hi_IN)',
    'ur_PK': 'اردو (ur_PK — RTL)',
    'fa_IR': 'فارسی (fa_IR — RTL)',
    'bn_BD': 'বাংলা (bn_BD)',
    'es_ES': 'Español (es_ES)',
    'fr_FR': 'Français (fr_FR)',
    'ja_JP': '日本語 (ja_JP)',
  };

  String _formatDate(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final normalizedEvents = CalendarDateUtils.normalizeEvents(_events);
    final selectedEvents = _selectedDate != null
        ? normalizedEvents[CalendarDateUtils.normalize(_selectedDate!)] ??
            const <String>[]
        : const <String>[];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Localized Calendar Demo'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Controls
          Wrap(
            spacing: 12,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              DropdownMenu<String>(
                initialSelection: _locale,
                label: const Text('Locale'),
                onSelected: (value) {
                  if (value != null) {
                    setState(() => _locale = value);
                  }
                },
                dropdownMenuEntries: _localeOptions.entries
                    .map(
                      (e) => DropdownMenuEntry<String>(
                        value: e.key,
                        label: e.value,
                      ),
                    )
                    .toList(),
              ),
              DropdownMenu<int?>(
                initialSelection: _firstDayOfWeek,
                label: const Text('Week starts'),
                onSelected: (value) => setState(() => _firstDayOfWeek = value),
                dropdownMenuEntries: const [
                  DropdownMenuEntry<int?>(value: null, label: 'Locale default'),
                  DropdownMenuEntry<int?>(
                    value: DateTime.monday,
                    label: 'Monday',
                  ),
                  DropdownMenuEntry<int?>(
                    value: DateTime.sunday,
                    label: 'Sunday',
                  ),
                  DropdownMenuEntry<int?>(
                    value: DateTime.saturday,
                    label: 'Saturday',
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          SegmentedButton<CalendarSelectionMode>(
            segments: const [
              ButtonSegment(
                value: CalendarSelectionMode.single,
                label: Text('Single'),
              ),
              ButtonSegment(
                value: CalendarSelectionMode.range,
                label: Text('Range'),
              ),
              ButtonSegment(
                value: CalendarSelectionMode.multiple,
                label: Text('Multiple'),
              ),
            ],
            selected: {_selectionMode},
            onSelectionChanged: (selection) {
              setState(() => _selectionMode = selection.first);
            },
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title:
                const Text('Use localized digits (e.g. Arabic-Indic ١, ٢, ٣)'),
            value: _useLocalizedDigits,
            onChanged: (value) => setState(() => _useLocalizedDigits = value),
          ),
          const SizedBox(height: 8),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(
                color: Theme.of(context).colorScheme.outlineVariant,
              ),
            ),
            child: LocalizedCalendar<String>(
              locale: "si_LK",
              firstDayOfWeek: _firstDayOfWeek,
              selectionMode: _selectionMode,
              selectedDate: _selectedDate,
              selectedRange: _selectedRange,
              selectedDates: _selectedDates,
              events: _events,
              holidays: _holidays,
              useLocalizedDigits: _useLocalizedDigits,
              showTodayButton: true,
              onDateSelected: (date) {
                setState(() => _selectedDate = date);
              },
              onRangeSelected: (range) {
                setState(() => _selectedRange = range);
              },
              onMultipleDatesSelected: (dates) {
                setState(() => _selectedDates = dates);
              },
            ),
          ),
          const SizedBox(height: 16),
          _buildSelectionSummary(selectedEvents),
        ],
      ),
    );
  }

  Widget _buildSelectionSummary(List<String> selectedEvents) {
    switch (_selectionMode) {
      case CalendarSelectionMode.single:
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _selectedDate == null
                      ? 'No date selected'
                      : 'Selected: ${_formatDate(_selectedDate!)}',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                if (selectedEvents.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  for (final event in selectedEvents)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Row(
                        children: [
                          Icon(
                            Icons.circle,
                            size: 8,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          const SizedBox(width: 8),
                          Text(event),
                        ],
                      ),
                    ),
                ],
              ],
            ),
          ),
        );
      case CalendarSelectionMode.range:
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              _selectedRange == null
                  ? 'Tap two dates to select a range'
                  : 'Range: ${_formatDate(_selectedRange!.start)} → '
                      '${_formatDate(_selectedRange!.end)} '
                      '(${_selectedRange!.durationInDays} days)',
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
        );
      case CalendarSelectionMode.multiple:
        final sorted = _selectedDates.toList()..sort();
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              sorted.isEmpty
                  ? 'Tap dates to toggle multiple selections'
                  : 'Selected (${sorted.length}): '
                      '${sorted.map(_formatDate).join(', ')}',
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
        );
    }
  }
}
