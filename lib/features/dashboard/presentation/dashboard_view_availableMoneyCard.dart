part of '../../../main.dart';

extension _DashboardAvailablemoneycard on _WispenHomeState {
  Widget availableMoneyCard(int balance) => StreamBuilder<List<FinanceGoal>>(
    stream: (db.select(
      db.financeGoals,
    )..where((g) => g.currency.equals(currency))).watch(),
    builder: (context, goals) => StreamBuilder<List<FinanceRecurringRule>>(
      stream:
          (db.select(db.financeRecurringRules)..where(
                (r) =>
                    r.active.equals(true) &
                    r.kind.equals('expense') &
                    r.currency.equals(currency),
              ))
              .watch(),
      builder: (context, recurring) {
        final now = DateTime.now();
        final horizon = now.add(const Duration(days: 30));
        final savings = (goals.data ?? []).fold<int>(
          0,
          (sum, goal) => sum + goal.savedMinor,
        );
        final reserved = (recurring.data ?? [])
            .where(
              (rule) =>
                  !rule.nextDate.isBefore(now) &&
                  !rule.nextDate.isAfter(horizon),
            )
            .fold<int>(0, (sum, rule) => sum + rule.amountMinor);
        final available = balance - savings - reserved;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
          decoration: box(),
          child: Row(
            children: [
              Icon(
                Icons.account_balance_wallet_outlined,
                color: leaf,
                size: 19,
              ),
              SizedBox(width: 9),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'AVAILABLE TO SPEND',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: muted,
                        letterSpacing: .5,
                      ),
                    ),
                    Text(
                      'Savings ${money(savings, currency)} · next 30 days ${money(reserved, currency)}',
                      style: TextStyle(fontSize: 10, color: muted),
                    ),
                  ],
                ),
              ),
              Text(
                money(available, currency),
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: forest,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}
