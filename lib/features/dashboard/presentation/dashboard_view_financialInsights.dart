part of '../../../main.dart';

extension _DashboardFinancialinsights on _WispenHomeState {
  Widget financialInsights(List<FinanceTransaction> allTransactions) {
    final records = allTransactions
        .where((t) => !t.deleted && t.currency == currency)
        .toList();
    final expenses = records.where((t) => t.kind == 'expense').toList();
    if (records.isEmpty || expenses.isEmpty) return const SizedBox.shrink();

    final now = DateTime.now();
    final monthStart = DateTime(now.year, now.month);
    final lastMonthStart = DateTime(now.year, now.month - 1);
    final monthExpenses = expenses
        .where((t) => !t.transactionDate.isBefore(monthStart))
        .toList();
    final byCategory = <String, int>{};
    for (final transaction in monthExpenses) {
      byCategory.update(
        transaction.category,
        (amount) => amount + transaction.amountMinor,
        ifAbsent: () => transaction.amountMinor,
      );
    }
    final insights = <String>[];
    if (monthExpenses.isNotEmpty) {
      final spent = monthExpenses.fold<int>(0, (sum, t) => sum + t.amountMinor);
      insights.add(
        'Average daily spending this month is ${money(spent ~/ now.day, currency)}.',
      );
      final top = byCategory.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));
      if (top.isNotEmpty) {
        insights.add(
          '${top.first.key} is your largest recorded expense category this month at ${money(top.first.value, currency)}.',
        );
      }
    }

    final priorMonthExpenses = expenses
        .where(
          (t) =>
              !t.transactionDate.isBefore(lastMonthStart) &&
              t.transactionDate.isBefore(monthStart),
        )
        .fold<int>(0, (sum, t) => sum + t.amountMinor);
    final currentMonthExpenses = monthExpenses.fold<int>(
      0,
      (sum, t) => sum + t.amountMinor,
    );
    if (priorMonthExpenses > 0 && currentMonthExpenses > priorMonthExpenses) {
      final change =
          ((currentMonthExpenses - priorMonthExpenses) *
                  100 /
                  priorMonthExpenses)
              .round();
      insights.add('Spending is $change% higher than last month so far.');
    }

    final weekStart = DateTime(
      now.year,
      now.month,
      now.day,
    ).subtract(Duration(days: now.weekday - 1));
    final incomeThisWeek = records.any(
      (t) => t.kind == 'income' && !t.transactionDate.isBefore(weekStart),
    );
    if (!incomeThisWeek) insights.add('No income has been recorded this week.');
    if (insights.isEmpty) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.only(bottom: 17),
      padding: const EdgeInsets.all(15),
      decoration: box(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.lightbulb_outline_rounded, color: leaf, size: 18),
              SizedBox(width: 7),
              Text(
                'From your records',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800),
              ),
            ],
          ),
          SizedBox(height: 8),
          for (final insight in insights)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                insight,
                style: TextStyle(color: muted, fontSize: 11, height: 1.4),
              ),
            ),
        ],
      ),
    );
  }
}
