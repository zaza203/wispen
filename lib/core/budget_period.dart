class BudgetPeriodRange {
  const BudgetPeriodRange(this.start, this.end);
  final DateTime start;
  final DateTime end;

  bool contains(DateTime date) => !date.isBefore(start) && date.isBefore(end);
}

/// Resolves the active cycle from an original anchor date. Calendar periods
/// clamp month ends (for example Jan 31 -> Feb 28/29) instead of drifting.
BudgetPeriodRange budgetPeriodRange({
  required DateTime anchor,
  required DateTime date,
  required String period,
  DateTime? customEnd,
  String anchorRule = 'anchored',
}) {
  final customInterval = RegExp(
    r'^Every (\d+) (days?|weeks?|months?)$',
  ).firstMatch(period);
  final customCount = int.tryParse(customInterval?.group(1) ?? '');
  final customUnit = customInterval?.group(2);
  final days = switch (period) {
    'Daily' => 1,
    'Every 2 days' => 2,
    'Every 3 days' => 3,
    'Every 4 days' => 4,
    'Every 5 days' => 5,
    'Weekly' => 7,
    'Every 2 weeks' => 14,
    _ when customUnit?.startsWith('day') == true => customCount ?? 0,
    _ when customUnit?.startsWith('week') == true => (customCount ?? 0) * 7,
    _ => 0,
  };
  final a = DateTime(anchor.year, anchor.month, anchor.day);
  final d = DateTime(date.year, date.month, date.day);
  if (anchorRule == 'calendar') {
    if (period == 'Weekly') {
      final start = d.subtract(Duration(days: d.weekday - 1));
      return BudgetPeriodRange(start, start.add(const Duration(days: 7)));
    }
    if (period == 'Monthly')
      return BudgetPeriodRange(
        DateTime(d.year, d.month),
        DateTime(d.year, d.month + 1),
      );
    if (period == 'Every 2 months') {
      final month = ((d.month - 1) ~/ 2) * 2 + 1;
      return BudgetPeriodRange(
        DateTime(d.year, month),
        DateTime(d.year, month + 2),
      );
    }
    if (period == 'Quarterly') {
      final month = ((d.month - 1) ~/ 3) * 3 + 1;
      return BudgetPeriodRange(
        DateTime(d.year, month),
        DateTime(d.year, month + 3),
      );
    }
    if (period == 'Every 6 months') {
      final month = d.month <= 6 ? 1 : 7;
      return BudgetPeriodRange(
        DateTime(d.year, month),
        DateTime(d.year, month + 6),
      );
    }
    if (period == 'Annually')
      return BudgetPeriodRange(DateTime(d.year), DateTime(d.year + 1));
  }
  if (days > 0) {
    final elapsed = d.difference(a).inDays;
    final cycle = elapsed < 0 ? 0 : elapsed ~/ days;
    final start = a.add(Duration(days: cycle * days));
    return BudgetPeriodRange(start, start.add(Duration(days: days)));
  }

  final monthSpan = switch (period) {
    'Every 2 months' => 2,
    'Quarterly' => 3,
    'Every 6 months' => 6,
    'Annually' => 12,
    'Custom date range' => 0,
    _ when customUnit?.startsWith('month') == true => customCount ?? 0,
    _ => 1,
  };
  if (monthSpan == 0) {
    final start = a;
    return BudgetPeriodRange(
      start,
      customEnd == null
          ? DateTime(date.year, date.month, date.day + 1)
          : DateTime(customEnd.year, customEnd.month, customEnd.day + 1),
    );
  }
  var elapsedMonths = (d.year - a.year) * 12 + d.month - a.month;
  if (elapsedMonths < 0) elapsedMonths = 0;
  var cycle = elapsedMonths ~/ monthSpan;
  DateTime at(int offset) {
    final monthIndex = a.year * 12 + a.month - 1 + offset;
    final year = monthIndex ~/ 12;
    final month = monthIndex % 12 + 1;
    final lastDay = DateTime(year, month + 1, 0).day;
    return DateTime(year, month, a.day.clamp(1, lastDay));
  }

  var start = at(cycle * monthSpan);
  var end = at((cycle + 1) * monthSpan);
  if (d.isBefore(start) && cycle > 0) {
    cycle--;
    start = at(cycle * monthSpan);
    end = at((cycle + 1) * monthSpan);
  }
  return BudgetPeriodRange(start, end);
}

class BudgetSummary {
  const BudgetSummary({
    required this.allocated,
    required this.spent,
    required this.transactionCount,
    required this.period,
    required this.asOf,
  });

  final int allocated;
  final int spent;
  final int transactionCount;
  final BudgetPeriodRange period;
  final DateTime asOf;
  int get remaining => allocated - spent;
  double get utilization => allocated <= 0 ? 0 : spent / allocated;
  int get projected {
    final totalDays = period.end.difference(period.start).inDays;
    final elapsedDays = asOf.difference(period.start).inDays + 1;
    if (totalDays <= 0 || elapsedDays <= 0) return spent;
    return (spent * totalDays / elapsedDays).round();
  }
}
