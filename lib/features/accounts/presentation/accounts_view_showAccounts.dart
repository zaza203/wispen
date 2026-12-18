part of '../../../main.dart';

extension _AccountsShowaccounts on _WispenHomeState {
  Future<void> showAccounts() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: SizedBox(
          height: MediaQuery.of(ctx).size.height * .72,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 8),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Your accounts',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(ctx),
                      icon: Icon(Icons.close),
                    ),
                  ],
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Balances include recorded income, expenses and transfers.',
                    style: TextStyle(fontSize: 11, color: muted),
                  ),
                ),
                SizedBox(height: 12),
                Expanded(
                  child: StreamBuilder<List<FinanceAccount>>(
                    stream: db.select(db.financeAccounts).watch(),
                    builder: (context, snapshot) {
                      final items = snapshot.data ?? [];
                      if (items.isEmpty) {
                        return emptyInline(
                          'No accounts yet. Add cash, bank or Mobile Money.',
                        );
                      }
                      return ListView(
                        children: items
                            .map(
                              (account) => FutureBuilder<int>(
                                future: _accountBalance(account),
                                builder: (context, balance) => Container(
                                  margin: const EdgeInsets.only(bottom: 8),
                                  padding: const EdgeInsets.all(13),
                                  decoration: box(),
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          categoryIcon(account.kind),
                                          SizedBox(width: 10),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  account.name,
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ),
                                                Text(
                                                  '${account.kind} · ${account.currency}',
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    color: muted,
                                                  ),
                                                ),
                                                if ((account.description ?? '')
                                                    .isNotEmpty)
                                                  Text(
                                                    account.description!,
                                                    style: TextStyle(
                                                      fontSize: 10,
                                                      color: muted,
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                          Text(
                                            money(
                                              balance.data ??
                                                  account.openingBalanceMinor,
                                              account.currency,
                                            ),
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w800,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Align(
                                        alignment: Alignment.centerRight,
                                        child: TextButton.icon(
                                          onPressed: balance.hasData
                                              ? () => reconcileAccount(
                                                  account,
                                                  balance.data!,
                                                )
                                              : null,
                                          icon: Icon(
                                            Icons.fact_check_outlined,
                                            size: 16,
                                          ),
                                          label: Text(
                                            account.reconciledAt == null
                                                ? 'Reconcile statement'
                                                : 'Reconcile · ${DateFormat('d MMM').format(account.reconciledAt!)}',
                                          ),
                                        ),
                                      ),
                                      Align(
                                        alignment: Alignment.centerRight,
                                        child: TextButton(
                                          onPressed: () =>
                                              showReconciliationHistory(
                                                account,
                                              ),
                                          child: Text('History'),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      );
                    },
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.pop(ctx);
                          showAccount();
                        },
                        icon: Icon(Icons.add),
                        label: Text('Add account'),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () {
                          Navigator.pop(ctx);
                          showTransfer();
                        },
                        style: FilledButton.styleFrom(backgroundColor: forest),
                        icon: Icon(Icons.swap_horiz_rounded),
                        label: Text('Transfer'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
