part of '../../../main.dart';

extension _BudgetsBudgetcard on _WispenHomeState {
  Widget _budgetCard(FinanceBudget budget) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(15),
    decoration: box(),
    child: StreamBuilder<List<FinanceTransaction>>(
      stream:
          (db.select(db.financeTransactions)..where(
                (t) =>
                    t.kind.equals('expense') &
                    t.deleted.equals(false) &
                    t.currency.equals(budget.currency),
              ))
              .watch(),
      builder: (context, snapshot) {
        final range = budgetPeriodRange(
          anchor: budget.startDate,
          date: DateTime.now(),
          period: budget.period,
          customEnd: budget.endDate,
          anchorRule: budget.periodAnchorRule,
        );
        final matching = (snapshot.data ?? <FinanceTransaction>[])
            .where(
              (t) =>
                  t.currency == budget.currency &&
                  _appliesToBudget(t, budget) &&
                  range.contains(t.transactionDate),
            )
            .toList();
        final spent = matching.fold<int>(0, (sum, t) => sum + t.amountMinor);
        final allocated = _budgetAllocation(budget, snapshot.data ?? [], range);
        final summary = BudgetSummary(
          allocated: allocated,
          spent: spent,
          transactionCount: matching.length,
          period: range,
          asOf: DateTime.now(),
        );
        final left = summary.remaining;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                categoryIcon(budget.category),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    budget.name,
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                  ),
                ),
                PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'edit') editBudget(budget);
                    if (value == 'history') showBudgetHistory(budget);
                    if (value == 'toggle')
                      updateBudgetStatus(budget, !budget.active);
                    if (value == 're-alert') resetBudgetAlerts(budget);
                    if (value == 'delete') deleteBudget(budget);
                  },
                  itemBuilder: (_) => [
                    const PopupMenuItem(
                      value: 'edit',
                      child: Text('Edit budget'),
                    ),
                    PopupMenuItem(
                      value: 'toggle',
                      child: Text(
                        budget.active ? 'Pause budget' : 'Resume budget',
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'history',
                      child: Text('Change history'),
                    ),
                    const PopupMenuItem(
                      value: 're-alert',
                      child: Text('Reset alerts for this period'),
                    ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Text('Delete budget'),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: Text(
                    money(spent, budget.currency),
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 18,
                      color: ink,
                    ),
                  ),
                ),
                Text(
                  '${(summary.utilization * 100).round()}%',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: spent >= budget.amountMinor ? coral : leaf,
                  ),
                ),
              ],
            ),
            SizedBox(height: 3),
            Text(
              'of ${money(allocated, budget.currency)} · ${budget.period}',
              style: TextStyle(fontSize: 10, color: muted),
            ),
            SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: summary.utilization.clamp(0, 1),
                minHeight: 7,
                color: spent >= budget.amountMinor ? coral : leaf,
                backgroundColor: const Color(0xFFEAF0EB),
              ),
            ),
            SizedBox(height: 8),
            Text(
              left >= 0
                  ? '${money(left, budget.currency)} remaining'
                  : '${money(-left, budget.currency)} over budget',
              style: TextStyle(
                fontSize: 10,
                color: left >= 0 ? muted : coral,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 5),
            Text(
              '${summary.transactionCount} transactions · projected ${money(summary.projected, budget.currency)} this period',
              style: TextStyle(fontSize: 10, color: muted),
            ),
            Text(
              'Average ${money(summary.spent ~/ max(1, min(max(1, DateTime.now().difference(range.start).inDays + 1), max(1, range.end.difference(range.start).inDays))), budget.currency)} per day',
              style: TextStyle(fontSize: 10, color: muted),
            ),
          ],
        );
      },
    ),
  );
}
