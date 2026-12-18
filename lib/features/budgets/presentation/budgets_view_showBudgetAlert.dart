part of '../../../main.dart';

extension _BudgetsShowbudgetalert on _WispenHomeState {
  Future<void> _showBudgetAlert(
    FinanceBudget budget,
    DateTime alertDate, {
    required int threshold,
  }) async {
    final period = budgetPeriodRange(
      anchor: budget.startDate,
      date: alertDate,
      period: budget.period,
      customEnd: budget.endDate,
      anchorRule: budget.periodAnchorRule,
    );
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
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('$threshold% of ${budget.name} budget'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'You have spent ${money(spent, budget.currency)} of ${money(budget.amountMinor, budget.currency)}. ${money((budget.amountMinor - spent).abs(), budget.currency)} ${spent > budget.amountMinor ? 'over' : 'remaining'} for this period.',
              ),
              SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.pop(ctx);
                  editBudget(budget);
                },
                icon: Icon(Icons.tune_rounded),
                label: Text('Adjust the budget'),
              ),
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.pop(ctx);
                  info(
                    'Reduce future spending',
                    'Review the transactions in this period and choose which spending to reduce. Wispen will not edit or remove recorded transactions.',
                  );
                },
                icon: Icon(Icons.trending_down_rounded),
                label: Text('Plan to spend less'),
              ),
              OutlinedButton.icon(
                onPressed: () async {
                  await _recordBudgetChange(budget, 'intentionally exceeded');
                  final eventId =
                      'intentional_${budget.id}_${period.start.toIso8601String()}';
                  await db
                      .into(db.financeBudgetAlertEvents)
                      .insertOnConflictUpdate(
                        FinanceBudgetAlertEventsCompanion.insert(
                          id: eventId,
                          budgetId: budget.id,
                          periodStart: period.start,
                          createdAt: DateTime.now(),
                        ),
                      );
                  if (ctx.mounted) Navigator.pop(ctx);
                  if (mounted) {
                    info(
                      'Overspending noted',
                      'Wispen saved that you intentionally exceeded this budget for the current period.',
                    );
                  }
                },
                icon: Icon(Icons.check_circle_outline),
                label: Text('Mark as intentional'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              setState(() {
                tab = 1;
                activityFilter = 'Expenses';
                activityCategory = budget.category;
                activityPeriod = 'Custom period';
                customActivityRange = DateTimeRange(
                  start: period.start,
                  end: period.end.subtract(const Duration(days: 1)),
                );
              });
            },
            child: Text('Review'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              updateBudgetStatus(budget, false);
            },
            child: Text('Pause budget'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx),
            style: FilledButton.styleFrom(backgroundColor: forest),
            child: Text('Continue'),
          ),
        ],
      ),
    );
  }
}
