part of '../../../main.dart';

extension _BudgetsResetbudgetalerts on _WispenHomeState {
  Future<void> resetBudgetAlerts(FinanceBudget budget) async {
    final period = budgetPeriodRange(
      anchor: budget.startDate,
      date: DateTime.now(),
      period: budget.period,
      customEnd: budget.endDate,
      anchorRule: budget.periodAnchorRule,
    );
    await (db.delete(db.financeBudgetAlertEvents)..where(
          (event) =>
              event.budgetId.equals(budget.id) &
              event.periodStart.equals(period.start),
        ))
        .go();
    final transactions =
        await (db.select(db.financeTransactions)..where(
              (t) =>
                  t.currency.equals(budget.currency) &
                  t.kind.equals('expense') &
                  t.deleted.equals(false),
            ))
            .get();
    final spent = transactions
        .where(
          (t) =>
              _appliesToBudget(t, budget) && period.contains(t.transactionDate),
        )
        .fold<int>(0, (sum, t) => sum + t.amountMinor);
    final percent = budget.amountMinor <= 0
        ? budget.alertPercent
        : (spent * 100 / budget.amountMinor).floor();
    final thresholds = <int>[];
    try {
      thresholds.addAll(
        (jsonDecode(budget.alertThresholds) as List).cast<int>(),
      );
    } catch (_) {
      thresholds.add(budget.alertPercent);
    }
    final eligible =
        thresholds.where((threshold) => threshold <= percent).toList()..sort();
    if (eligible.isNotEmpty && mounted) {
      await _showBudgetAlert(budget, DateTime.now(), threshold: eligible.last);
    }
  }
}
