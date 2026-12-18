part of '../../../main.dart';

extension _DashboardBudgetoverview on _WispenHomeState {
  Widget budgetOverview() => StreamBuilder<List<FinanceBudget>>(
    stream: db.select(db.financeBudgets).watch(),
    builder: (context, snap) {
      final budgets = snap.data ?? [];
      return Container(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 8),
        decoration: box(),
        child: budgets.isEmpty
            ? emptyInline(
                'No budgets yet. Create one to set your spending plan.',
              )
            : Column(
                children: [
                  for (final b in budgets.take(4))
                    StreamBuilder<List<FinanceTransaction>>(
                      stream:
                          (db.select(db.financeTransactions)..where(
                                (t) =>
                                    t.kind.equals('expense') &
                                    t.deleted.equals(false) &
                                    t.currency.equals(b.currency),
                              ))
                              .watch(),
                      builder: (context, ts) {
                        final range = budgetPeriodRange(
                          anchor: b.startDate,
                          date: DateTime.now(),
                          period: b.period,
                          customEnd: b.endDate,
                          anchorRule: b.periodAnchorRule,
                        );
                        final spent = (ts.data ?? [])
                            .where(
                              (t) =>
                                  t.currency == b.currency &&
                                  _appliesToBudget(t, b) &&
                                  range.contains(t.transactionDate),
                            )
                            .fold<int>(0, (a, t) => a + t.amountMinor);
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            children: [
                              categoryIcon(b.category),
                              SizedBox(width: 9),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            b.name,
                                            style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w700,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        Text(
                                          '${numberFmt.format(spent)} / ${numberFmt.format(b.amountMinor)}',
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w600,
                                            color: muted,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 6),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: LinearProgressIndicator(
                                        value: b.amountMinor == 0
                                            ? 0
                                            : (spent / b.amountMinor).clamp(
                                                0,
                                                1,
                                              ),
                                        minHeight: 5,
                                        backgroundColor: const Color(
                                          0xFFEAF0EB,
                                        ),
                                        color: spent > b.amountMinor
                                            ? coral
                                            : leaf,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                ],
              ),
      );
    },
  );
}
