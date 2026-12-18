/// Defines how dates can be selected in a [LocalizedCalendar].
enum CalendarSelectionMode {
  /// Allows selecting a single date at a time.
  single,

  /// Allows selecting a start and end date range.
  range,

  /// Allows toggling multiple independent dates.
  multiple,
}
