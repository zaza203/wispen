part of '../../../main.dart';

extension _ReportsReports on _WispenHomeState {
  Widget reports() => Column(
    children: [
      pageHeader('Reports', 'Your financial picture, clearly.'),
      Expanded(
        child: StreamBuilder<List<FinanceTransaction>>(
          stream: db.select(db.financeTransactions).watch(),
          builder: (context, snap) {
            final tx = snap.data ?? [];
            if (tx.every((transaction) => transaction.deleted)) {
              return emptyState(
                'No reports yet',
                'Reports are calculated from your own records. Add a transaction to see income, spending and trends here.',
                action: ('Add transaction', () => showTransaction()),
              );
            }
            final now = DateTime.now();
            final month = tx
                .where(
                  (t) =>
                      !t.deleted &&
                      t.currency == currency &&
                      t.transactionDate.year == now.year &&
                      t.transactionDate.month == now.month,
                )
                .toList();
            final expenses = month
                .where((t) => t.kind == 'expense')
                .fold<int>(0, (a, t) => a + t.amountMinor);
            final income = month
                .where((t) => t.kind == 'income')
                .fold<int>(0, (a, t) => a + t.amountMinor);
            final categoryTotals = <String, int>{};
            for (final transaction in month.where((t) => t.kind == 'expense')) {
              categoryTotals.update(
                transaction.category,
                (value) => value + transaction.amountMinor,
                ifAbsent: () => transaction.amountMinor,
              );
            }
            final valid = tx
                .where((t) => !t.deleted && t.currency == currency)
                .toList();
            final dailyLabels = List.generate(
              7,
              (i) => DateFormat('E').format(
                DateTime(
                  now.year,
                  now.month,
                  now.day,
                ).subtract(Duration(days: 6 - i)),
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
              (i) => DateFormat(
                'MMM',
              ).format(DateTime(now.year, now.month - (5 - i), 1)),
            );
            final monthIncome = List.generate(6, (i) {
              final m = DateTime(now.year, now.month - (5 - i), 1);
              return valid
                  .where(
                    (t) =>
                        t.kind == 'income' &&
                        t.transactionDate.year == m.year &&
                        t.transactionDate.month == m.month,
                  )
                  .fold<int>(0, (sum, t) => sum + t.amountMinor)
                  .toDouble();
            });
            final monthExpense = List.generate(6, (i) {
              final m = DateTime(now.year, now.month - (5 - i), 1);
              return valid
                  .where(
                    (t) =>
                        t.kind == 'expense' &&
                        t.transactionDate.year == m.year &&
                        t.transactionDate.month == m.month,
                  )
                  .fold<int>(0, (sum, t) => sum + t.amountMinor)
                  .toDouble();
            });
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: box(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'This month',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                        ),
                      ),
                      SizedBox(height: 16),
                      reportRow('Income', income, leaf),
                      reportRow('Expenses', expenses, coral),
                      Divider(height: 24),
                      reportRow('Net cash flow', income - expenses, forest),
                    ],
                  ),
                ),
                if (valid.isNotEmpty) ...[
                  chartCard(
                    'Income vs expenses · this month',
                    _barChart(
                      ['Income', 'Expenses'],
                      [income.toDouble(), expenses.toDouble()],
                    ),
                  ),
                  chartCard(
                    'Daily spending · last 7 days',
                    _barChart(dailyLabels, dailyValues),
                  ),
                  chartCard(
                    'Monthly cash flow · last 6 months',
                    _barChart(monthLabels, monthIncome, second: monthExpense),
                  ),
                ],
                if (categoryTotals.isNotEmpty)
                  chartCard('Spending by category', _pieChart(categoryTotals)),
                StreamBuilder<List<FinanceBudget>>(
                  stream: (db.select(
                    db.financeBudgets,
                  )..where((b) => b.currency.equals(currency))).watch(),
                  builder: (context, budgetSnapshot) {
                    final items = budgetSnapshot.data ?? [];
                    if (items.isEmpty) return const SizedBox.shrink();
                    final rates = items.map((b) {
                      final spent = valid
                          .where(
                            (t) =>
                                _appliesToBudget(t, b) &&
                                t.currency == b.currency,
                          )
                          .fold<int>(0, (sum, t) => sum + t.amountMinor);
                      return (spent * 100 / b.amountMinor)
                          .clamp(0, 200)
                          .toDouble();
                    }).toList();
                    return chartCard(
                      'Budget utilization · percent',
                      _barChart(items.map((b) => b.name).toList(), rates),
                    );
                  },
                ),
                FutureBuilder<List<FinanceGoalContribution>>(
                  future: (db.select(db.financeGoalContributions).get()),
                  builder: (context, contributionSnapshot) {
                    final contributions = (contributionSnapshot.data ?? [])
                        .where(
                          (c) => c.contributionDate.isAfter(
                            DateTime(now.year, now.month - 5, 1),
                          ),
                        )
                        .toList();
                    if (contributions.isEmpty) return const SizedBox.shrink();
                    final labels = List.generate(
                      6,
                      (i) => DateFormat(
                        'MMM',
                      ).format(DateTime(now.year, now.month - (5 - i), 1)),
                    );
                    var running = 0;
                    final totals = List.generate(6, (i) {
                      final month = DateTime(now.year, now.month - (5 - i), 1);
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
                      'Savings growth · contributions',
                      _barChart(labels, totals),
                    );
                  },
                ),
                SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: box(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'By category',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                        ),
                      ),
                      SizedBox(height: 12),
                      ...categoryTotals.entries.map(
                        (entry) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: reportRow(entry.key, entry.value, leaf),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    ],
  );
}
