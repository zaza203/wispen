part of '../../../main.dart';

extension _AccountsReconcileaccount on _WispenHomeState {
  Future<void> reconcileAccount(
    FinanceAccount account,
    int ledgerBalance,
  ) async {
    final controller = TextEditingController(
      text: minorUnitsInput(ledgerBalance, account.currency),
    );
    final reasonController = TextEditingController();
    final form = GlobalKey<FormState>();
    final statement = await showDialog<int>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Reconcile ${account.name}'),
        content: Form(
          key: form,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Enter the balance shown by your bank or wallet statement in ${account.currency}.',
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: controller,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(labelText: 'Statement balance'),
                validator: (value) =>
                    value == null ||
                        parseMinorUnits(value, account.currency) == null
                    ? 'Enter a valid amount'
                    : null,
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: reasonController,
                minLines: 2,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Adjustment reason (required for a difference)',
                ),
                validator: (value) {
                  final entered = parseMinorUnits(
                    controller.text,
                    account.currency,
                  );
                  return entered != null &&
                          entered != ledgerBalance &&
                          (value == null || value.trim().isEmpty)
                      ? 'Explain this balance difference'
                      : null;
                },
              ),
              SizedBox(height: 8),
              Text(
                'Recorded balance: ${money(ledgerBalance, account.currency)}',
                style: TextStyle(color: muted, fontSize: 12),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (form.currentState!.validate()) {
                Navigator.pop(
                  ctx,
                  parseMinorUnits(controller.text, account.currency),
                );
              }
            },
            child: Text('Compare'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (statement == null) {
      reasonController.dispose();
      return;
    }
    final variance = statement - ledgerBalance;
    await db
        .into(db.financeReconciliations)
        .insert(
          FinanceReconciliationsCompanion.insert(
            id: _newRecordId(),
            accountId: account.id,
            ledgerBalanceMinor: ledgerBalance,
            statementBalanceMinor: statement,
            differenceMinor: variance,
            reason: Value(
              reasonController.text.trim().isEmpty
                  ? null
                  : reasonController.text.trim(),
            ),
            reconciledAt: DateTime.now(),
          ),
        );
    reasonController.dispose();
    await (db.update(
      db.financeAccounts,
    )..where((a) => a.id.equals(account.id))).write(
      FinanceAccountsCompanion(
        openingBalanceMinor: Value(account.openingBalanceMinor + variance),
        reconciledBalanceMinor: Value(statement),
        reconciledAt: Value(DateTime.now()),
      ),
    );
    if (mounted) {
      if (variance == 0) {
        info('Reconciliation saved', 'Statement and recorded balance match.');
      } else {
        await showDialog<void>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text('Balance difference found'),
            content: Text(
              'The difference is ${variance > 0 ? '+' : '−'}${money(variance.abs(), account.currency)}. Did you miss recording a transaction? Wispen saved your stated reason as a balance adjustment and did not invent an income or expense.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text('Done'),
              ),
              FilledButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  setState(() {
                    tab = 1;
                    activityQuery = account.name.toLowerCase();
                    activityPeriod = 'Custom period';
                    customActivityRange = DateTimeRange(
                      start: DateTime(2000),
                      end: DateTime.now(),
                    );
                  });
                },
                style: FilledButton.styleFrom(backgroundColor: forest),
                child: Text('Review account activity'),
              ),
            ],
          ),
        );
      }
    }
  }
}
