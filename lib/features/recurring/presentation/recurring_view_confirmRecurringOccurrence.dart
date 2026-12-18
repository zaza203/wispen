part of '../../../main.dart';

extension _RecurringConfirmrecurringoccurrence on _WispenHomeState {
  Future<void> confirmRecurringOccurrence(FinanceRecurringRule rule) async {
    final now = DateTime.now();
    await db.transaction(() async {
      await db
          .into(db.financeTransactions)
          .insert(
            FinanceTransactionsCompanion.insert(
              id: _newRecordId(),
              kind: rule.kind,
              description: rule.description,
              category: rule.category,
              account: rule.account,
              currency: Value(rule.currency),
              amountMinor: rule.amountMinor,
              transactionDate: rule.nextDate,
              paymentMethod: Value(rule.paymentMethod),
              notes: Value(rule.notes),
              createdAt: now,
              updatedAt: now,
            ),
          );
      await db
          .update(db.financeRecurringRules)
          .replace(
            rule.copyWith(
              nextDate: _nextOccurrence(
                rule.nextDate,
                rule.frequency,
                rule.interval,
              ),
            ),
          );
    });
  }

  DateTime _nextOccurrence(DateTime date, String frequency, int interval) {
    switch (frequency) {
      case 'Daily':
        return date.add(Duration(days: interval));
      case 'Every 2 days':
        return date.add(const Duration(days: 2));
      case 'Every 3 days':
        return date.add(const Duration(days: 3));
      case 'Every 4 days':
        return date.add(const Duration(days: 4));
      case 'Every 5 days':
        return date.add(const Duration(days: 5));
      case 'Custom daily':
        return date.add(Duration(days: interval));
      case 'Weekly':
        return date.add(Duration(days: 7 * interval));
      case 'Custom weekly':
        return date.add(Duration(days: 7 * interval));
      case 'Every 2 weeks':
        return date.add(const Duration(days: 14));
      case 'Every 2 months':
        return _addCalendarMonths(date, 2);
      case 'Every 6 months':
        return _addCalendarMonths(date, 6);
      case 'Custom monthly':
        return _addCalendarMonths(date, interval);
      case 'Quarterly':
        return _addCalendarMonths(date, 3);
      case 'Yearly':
        return _addCalendarMonths(date, 12);
      default:
        return _addCalendarMonths(date, interval);
    }
  }

  DateTime _addCalendarMonths(DateTime date, int months) {
    final target = DateTime(date.year, date.month + months, 1);
    return DateTime(
      target.year,
      target.month,
      min(date.day, DateUtils.getDaysInMonth(target.year, target.month)),
      date.hour,
      date.minute,
      date.second,
      date.millisecond,
      date.microsecond,
    );
  }
}
