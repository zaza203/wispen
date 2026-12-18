part of '../../../main.dart';

extension _DashboardDashboardvisualizations on _WispenHomeState {
  Widget dashboardVisualizations(List<FinanceTransaction> allTransactions) {
    final valid = allTransactions
        .where((t) => !t.deleted && t.currency == currency)
        .toList();
    if (valid.isEmpty) return const SizedBox.shrink();
    final now = DateTime.now();
    final bounds = _periodBounds(
      now,
      period: selectedPeriod,
      customRange: customDashboardRange,
    );
    final selected = valid
        .where(
          (t) =>
              !t.transactionDate.isBefore(bounds.$1) &&
              t.transactionDate.isBefore(bounds.$2),
        )
        .toList();
    final income = selected
        .where((t) => t.kind == 'income')
        .fold<int>(0, (sum, t) => sum + t.amountMinor);
    final expense = selected
        .where((t) => t.kind == 'expense')
        .fold<int>(0, (sum, t) => sum + t.amountMinor);
    final byCategory = <String, int>{};
    for (final transaction in selected.where((t) => t.kind == 'expense')) {
      byCategory.update(
        transaction.category,
        (value) => value + transaction.amountMinor,
        ifAbsent: () => transaction.amountMinor,
      );
    }
    final dailyLabels = List.generate(
      7,
      (i) => DateFormat('E').format(
        DateTime(now.year, now.month, now.day).subtract(Duration(days: 6 - i)),
      ),
    );
    final dailyValues = List.generate(7, (i) {
      final day = DateTime(
        now.year,
        now.month,
        now.day,
      ).subtract(Duration(days: 6 - i));
      return valid
          .where(
            (t) =>
                t.kind == 'expense' &&
                t.transactionDate.year == day.year &&
                t.transactionDate.month == day.month &&
                t.transactionDate.day == day.day,
          )
          .fold<int>(0, (sum, t) => sum + t.amountMinor)
          .toDouble();
    });
    final monthLabels = List.generate(
      6,
      (i) => DateFormat('MMM').format(DateTime(now.year, now.month - (5 - i))),
    );
    final monthIncome = List.generate(6, (i) {
      final month = DateTime(now.year, now.month - (5 - i));
      return valid
          .where(
            (t) =>
                t.kind == 'income' &&
                t.transactionDate.year == month.year &&
                t.transactionDate.month == month.month,
          )
          .fold<int>(0, (sum, t) => sum + t.amountMinor)
          .toDouble();
    });
    final monthExpense = List.generate(6, (i) {
      final month = DateTime(now.year, now.month - (5 - i));
      return valid
          .where(
            (t) =>
                t.kind == 'expense' &&
                t.transactionDate.year == month.year &&
                t.transactionDate.month == month.month,
          )
          .fold<int>(0, (sum, t) => sum + t.amountMinor)
          .toDouble();
    });
    return Column(
      children: [
        chartCard(
          'Income vs expenses · $selectedPeriod',
          _barChart(
            ['Income', 'Expenses'],
            [income.toDouble(), expense.toDouble()],
          ),
        ),
        if (byCategory.isNotEmpty)
          chartCard('Spending by category', _pieChart(byCategory)),
        chartCard(
          'Daily spending · last 7 days',
          _barChart(dailyLabels, dailyValues),
        ),
        chartCard(
          'Monthly financial trend · last 6 months',
          _barChart(monthLabels, monthIncome, second: monthExpense),
        ),
        StreamBuilder<List<FinanceBudget>>(
          stream: db.select(db.financeBudgets).watch(),
          builder: (context, snapshot) {
            final budgets = (snapshot.data ?? [])
                .where((b) => b.currency == currency)
                .toList();
            if (budgets.isEmpty) return const SizedBox.shrink();
            final rates = budgets.map((budget) {
              final range = budgetPeriodRange(
                anchor: budget.startDate,
                date: now,
                period: budget.period,
                customEnd: budget.endDate,
                anchorRule: budget.periodAnchorRule,
              );
              final spent = valid
                  .where(
                    (t) =>
                        _appliesToBudget(t, budget) &&
                        range.contains(t.transactionDate),
                  )
                  .fold<int>(0, (sum, t) => sum + t.amountMinor);
              final allocation = _budgetAllocation(budget, valid, range);
              return allocation <= 0
                  ? 0.0
                  : (spent * 100 / allocation).clamp(0, 200).toDouble();
            }).toList();
            return chartCard(
              'Budget utilization · percent',
              _barChart(budgets.map((b) => b.name).toList(), rates),
            );
          },
        ),
        StreamBuilder<List<FinanceGoal>>(
          stream: db.select(db.financeGoals).watch(),
          builder: (context, goalsSnapshot) =>
              StreamBuilder<List<FinanceGoalContribution>>(
                stream: db.select(db.financeGoalContributions).watch(),
                builder: (context, contributionsSnapshot) {
                  final goals = (goalsSnapshot.data ?? [])
                      .where((g) => g.currency == currency)
                      .toList();
                  if (goals.isEmpty) return const SizedBox.shrink();
                  final goalIds = goals.map((g) => g.id).toSet();
                  final contributions = (contributionsSnapshot.data ?? [])
                      .where((c) => goalIds.contains(c.goalId))
                      .toList();
                  if (contributions.isEmpty) return const SizedBox.shrink();
                  var running = 0;
                  final growth = List.generate(6, (i) {
                    final month = DateTime(now.year, now.month - (5 - i));
                    running += contributions
                        .where(
                          (c) =>
                              c.contributionDate.year == month.year &&
                              c.contributionDate.month == month.month,
                        )
                        .fold<int>(0, (sum, c) => sum + c.amountMinor);
                    return running.toDouble();
                  });
                  return chartCard(
                    'Savings growth · last 6 months',
                    _barChart(monthLabels, growth),
                  );
                },
              ),
        ),
      ],
    );
  }
}
