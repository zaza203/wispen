part of '../../../main.dart';

extension _SavingsShowcontribution on _WispenHomeState {
  Future<void> showContribution(FinanceGoal goal) async {
    final controller = TextEditingController();
    final form = GlobalKey<FormState>();
    final accounts = (await db.select(db.financeAccounts).get())
        .where((account) => account.currency == goal.currency)
        .toList();
    final savingsAccounts = accounts
        .where((account) => account.kind == 'Savings')
        .toList();
    var contributionMethod = 'allocation';
    String? savingsAccount = savingsAccounts.isEmpty
        ? null
        : savingsAccounts.first.name;
    String? sourceAccount = accounts.isEmpty
        ? null
        : accounts
              .firstWhere(
                (account) => account.name != savingsAccount,
                orElse: () => accounts.first,
              )
              .name;
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, refresh) => AlertDialog(
          title: Text('Add to ${goal.name}'),
          content: Form(
            key: form,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(
                        value: 'allocation',
                        label: Text('Set aside'),
                      ),
                      ButtonSegment(
                        value: 'transfer',
                        label: Text('Move to account'),
                      ),
                    ],
                    selected: {contributionMethod},
                    onSelectionChanged: (values) =>
                        refresh(() => contributionMethod = values.first),
                  ),
                  SizedBox(height: 10),
                  Text(
                    contributionMethod == 'allocation'
                        ? 'Set this amount aside for the goal. Account balances will not move.'
                        : 'Record a real transfer from your account into a Savings account. Both the transfer and goal contribution are saved together.',
                    style: TextStyle(color: muted, fontSize: 11),
                  ),
                  if (contributionMethod == 'transfer') ...[
                    SizedBox(height: 12),
                    if (accounts.length < 2 || savingsAccounts.isEmpty)
                      Text(
                        'Create a source account and a Savings account in this currency before recording a moved contribution.',
                        style: TextStyle(color: coral, fontSize: 11),
                      )
                    else ...[
                      DropdownButtonFormField<String>(
                        initialValue: sourceAccount,
                        decoration: InputDecoration(labelText: 'From account'),
                        items: accounts
                            .where((a) => a.name != savingsAccount)
                            .map(
                              (a) => DropdownMenuItem(
                                value: a.name,
                                child: Text(a.name),
                              ),
                            )
                            .toList(),
                        onChanged: (value) => refresh(() {
                          sourceAccount = value;
                          if (sourceAccount == savingsAccount) {
                            sourceAccount = accounts
                                .firstWhere((a) => a.name != savingsAccount)
                                .name;
                          }
                        }),
                      ),
                      SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        initialValue: savingsAccount,
                        decoration: InputDecoration(
                          labelText: 'Savings account',
                        ),
                        items: savingsAccounts
                            .where((a) => a.name != sourceAccount)
                            .map(
                              (a) => DropdownMenuItem(
                                value: a.name,
                                child: Text(a.name),
                              ),
                            )
                            .toList(),
                        onChanged: (value) => refresh(() {
                          savingsAccount = value;
                          if (sourceAccount == savingsAccount) {
                            sourceAccount = accounts
                                .firstWhere((a) => a.name != savingsAccount)
                                .name;
                          }
                        }),
                      ),
                    ],
                  ],
                  SizedBox(height: 12),
                  TextFormField(
                    controller: controller,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: 'Contribution',
                      suffixText: goal.currency,
                    ),
                    validator: (v) =>
                        v == null ||
                            parseMinorUnits(v, goal.currency) == null ||
                            parseMinorUnits(v, goal.currency)! <= 0
                        ? 'Enter a valid amount'
                        : null,
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                if (!form.currentState!.validate()) return;
                if (contributionMethod == 'transfer' &&
                    (sourceAccount == null ||
                        savingsAccount == null ||
                        sourceAccount == savingsAccount)) {
                  return;
                }
                final amount = parseMinorUnits(controller.text, goal.currency)!;
                final contributionId = _newRecordId();
                final transferId = contributionMethod == 'transfer'
                    ? _newRecordId()
                    : null;
                if (transferId != null) {
                  final source = accounts.firstWhere(
                    (account) => account.name == sourceAccount,
                  );
                  if (amount > await _accountBalance(source)) {
                    if (ctx.mounted) {
                      ScaffoldMessenger.of(ctx).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'The source account has insufficient funds.',
                          ),
                        ),
                      );
                    }
                    return;
                  }
                }
                await db.transaction(() async {
                  await (db.update(
                    db.financeGoals,
                  )..where((g) => g.id.equals(goal.id))).write(
                    FinanceGoalsCompanion(
                      savedMinor: Value(goal.savedMinor + amount),
                    ),
                  );
                  if (transferId != null) {
                    await db
                        .into(db.financeTransfers)
                        .insert(
                          FinanceTransfersCompanion.insert(
                            id: transferId,
                            fromAccount: sourceAccount!,
                            toAccount: savingsAccount!,
                            currency: goal.currency,
                            amountMinor: amount,
                            transferDate: DateTime.now(),
                            note: Value('Contribution to ${goal.name}'),
                          ),
                        );
                  }
                  await db
                      .into(db.financeGoalContributions)
                      .insert(
                        FinanceGoalContributionsCompanion.insert(
                          id: contributionId,
                          goalId: goal.id,
                          amountMinor: amount,
                          contributionDate: DateTime.now(),
                          method: Value(contributionMethod),
                          transferId: Value(transferId),
                        ),
                      );
                });
                if (ctx.mounted) Navigator.pop(ctx);
              },
              style: FilledButton.styleFrom(backgroundColor: forest),
              child: Text('Save contribution'),
            ),
          ],
        ),
      ),
    );
  }
}
