part of '../../../main.dart';

extension _AccountsScreen on _WispenHomeState {
  Widget accountsScreen() => Scaffold(
    backgroundColor: paper,
    body: SafeArea(
      child: StreamBuilder<List<FinanceAccount>>(
        stream: db.select(db.financeAccounts).watch(),
        builder: (context, snapshot) {
          final accounts = snapshot.data ?? [];
          return CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 24),
                sliver: SliverList.list(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Accounts',
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                              color: ink,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: 'View transfers',
                          onPressed: showTransfer,
                          icon: Icon(Icons.swap_horiz_rounded),
                        ),
                      ],
                    ),
                    Text(
                      'Balances by where your money is held.',
                      style: TextStyle(color: muted),
                    ),
                    SizedBox(height: 18),
                    if (accounts.isEmpty)
                      emptyState(
                        'No accounts yet',
                        'Add a cash, bank, or mobile money account to start tracking balances.',
                        action: ('Add account', showAccount),
                      )
                    else ...[
                      for (final account in accounts)
                        FutureBuilder<int>(
                          future: _accountBalance(account),
                          builder: (context, balance) => Card(
                            margin: const EdgeInsets.only(bottom: 10),
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.account_balance_wallet_outlined,
                                        color: leaf,
                                      ),
                                      SizedBox(width: 10),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              account.name,
                                              style: TextStyle(
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                            Text(
                                              '${account.kind} · ${account.currency}',
                                              style: TextStyle(
                                                fontSize: 11,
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
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      IconButton(
                                        tooltip: 'Edit account name',
                                        onPressed: () => renameAccount(account),
                                        icon: Icon(
                                          Icons.edit_outlined,
                                          size: 19,
                                        ),
                                      ),
                                    ],
                                  ),
                                  if (account.description?.isNotEmpty == true)
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        account.description!,
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: muted,
                                        ),
                                      ),
                                    ),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: Wrap(
                                      children: [
                                        TextButton(
                                          onPressed: balance.hasData
                                              ? () => reconcileAccount(
                                                  account,
                                                  balance.data!,
                                                )
                                              : null,
                                          child: Text('Reconcile'),
                                        ),
                                        TextButton(
                                          onPressed: () =>
                                              showReconciliationHistory(
                                                account,
                                              ),
                                          child: Text('History'),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      SizedBox(height: 10),
                      FilledButton.icon(
                        onPressed: showAccount,
                        icon: Icon(Icons.add),
                        label: Text('Add account'),
                      ),
                      OutlinedButton.icon(
                        onPressed: showTransfer,
                        icon: Icon(Icons.swap_horiz),
                        label: Text('Transfer between accounts'),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          );
        },
      ),
    ),
  );

  Future<void> renameAccount(FinanceAccount account) async {
    final controller = TextEditingController(text: account.name);
    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Edit account name'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(labelText: 'Account name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: Text('Save'),
          ),
        ],
      ),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => controller.dispose());
    if (name == null || name.isEmpty || !mounted) return;
    await (db.update(db.financeAccounts)
          ..where((row) => row.id.equals(account.id)))
        .write(FinanceAccountsCompanion(name: Value(name)));
  }
}
