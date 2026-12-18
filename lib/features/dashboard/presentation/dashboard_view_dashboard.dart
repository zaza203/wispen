part of '../../../main.dart';

extension _DashboardDashboard on _WispenHomeState {
  Widget dashboard() => StreamBuilder<List<FinanceTransaction>>(
    stream:
        (db.select(db.financeTransactions)
              ..where((t) => t.deleted.equals(false))
              ..orderBy([(t) => OrderingTerm.desc(t.transactionDate)]))
            .watch(),
    builder: (context, snap) {
      final tx = snap.data ?? [];
      final now = DateTime.now();
      final primaryCurrencyTx = tx
          .where((t) => t.currency == currency)
          .toList();
      final bounds = _periodBounds(now, customRange: customDashboardRange);
      final month = primaryCurrencyTx
          .where(
            (t) =>
                !t.transactionDate.isBefore(bounds.$1) &&
                t.transactionDate.isBefore(bounds.$2),
          )
          .toList();
      final inc = month
          .where((t) => t.kind == 'income')
          .fold<int>(0, (a, t) => a + t.amountMinor);
      final exp = month
          .where((t) => t.kind == 'expense')
          .fold<int>(0, (a, t) => a + t.amountMinor);
      return StreamBuilder<List<FinanceAccount>>(
        stream: db.select(db.financeAccounts).watch(),
        builder: (context, accountSnapshot) {
          final accounts = accountSnapshot.data ?? <FinanceAccount>[];
          if (tx.isEmpty && accounts.isEmpty) return firstRunDashboard();
          final opening = accounts
              .where((a) => a.currency == currency)
              .fold<int>(
                0,
                (sum, account) => sum + account.openingBalanceMinor,
              );
          final balance =
              opening +
              primaryCurrencyTx.fold<int>(
                0,
                (a, t) =>
                    a +
                    (t.kind == 'income'
                        ? t.amountMinor
                        : t.kind == 'expense'
                        ? -t.amountMinor
                        : 0),
              );
          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: appHeader(
                  title: 'wispen',
                  subtitle: 'Take control of your money',
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Your money, at a glance',
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: ink,
                                  letterSpacing: -.5,
                                ),
                          ),
                        ),
                        IconButton(
                          onPressed: () =>
                              setState(() => hideBalance = !hideBalance),
                          icon: Icon(
                            hideBalance
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: muted,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    balanceCard(balance),
                    SizedBox(height: 8),
                    availableMoneyCard(balance),
                    SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: metric(
                            'Income',
                            inc,
                            leaf,
                            Icons.south_west_rounded,
                          ),
                        ),
                        SizedBox(width: 9),
                        Expanded(
                          child: metric(
                            'Expenses',
                            exp,
                            coral,
                            Icons.north_east_rounded,
                          ),
                        ),
                        SizedBox(width: 9),
                        Expanded(
                          child: metric(
                            'Net cash flow',
                            inc - exp,
                            forest,
                            Icons.account_balance_wallet_outlined,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 18),
                    financialInsights(primaryCurrencyTx),
                    dashboardVisualizations(primaryCurrencyTx),
                    sectionTitle(
                      'Budget overview',
                      'View all',
                      () => setState(() => tab = 2),
                    ),
                    SizedBox(height: 9),
                    budgetOverview(),
                    SizedBox(height: 17),
                    sectionTitle('Savings progress', 'Goals', showGoals),
                    SizedBox(height: 9),
                    savingsOverview(),
                    SizedBox(height: 15),
                    sectionTitle(
                      'Upcoming expenses',
                      'Manage',
                      showRecurringRules,
                    ),
                    SizedBox(height: 8),
                    upcomingRecurringWidget(),
                    SizedBox(height: 17),
                    sectionTitle(
                      'Recent activity',
                      'See all',
                      () => setState(() => tab = 1),
                    ),
                    SizedBox(height: 8),
                    recentTransactions(tx.take(4).toList()),
                    SizedBox(height: 20),
                    Center(
                      child: Text(
                        '✳  Your financial records stay on this device',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.blueGrey.shade400,
                        ),
                      ),
                    ),
                    SizedBox(height: 12),
                  ]),
                ),
              ),
            ],
          );
        },
      );
    },
  );
}
