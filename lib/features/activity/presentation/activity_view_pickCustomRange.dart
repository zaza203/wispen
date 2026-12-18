part of '../../../main.dart';

extension _ActivityPickcustomrange on _WispenHomeState {
  Future<DateTimeRange?> _pickCustomRange(DateTimeRange? current) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final initial =
        current ??
        DateTimeRange(start: DateTime(now.year, now.month, 1), end: today);
    return showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      initialDateRange: initial.end.isBefore(initial.start)
          ? DateTimeRange(start: today, end: today)
          : initial,
      helpText: 'Choose report period',
    );
  }
}
