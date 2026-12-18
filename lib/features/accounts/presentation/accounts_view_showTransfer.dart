part of '../../../main.dart';

extension _AccountsShowtransfer on _WispenHomeState {
  Future<void> showTransfer() async {
    final accounts = await db.select(db.financeAccounts).get();
    if (!mounted) return;
    if (accounts.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Add at least two accounts before making a transfer.'),
        ),
      );
      return;
    }
    String from = accounts.first.name, to = accounts[1].name;
    final amount = TextEditingController();
    final form = GlobalKey<FormState>();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          22,
          20,
          MediaQuery.of(ctx).viewInsets.bottom + 20,
        ),
        child: Form(
          key: form,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Transfer money',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
              SizedBox(height: 5),
              Text(
                'Transfers move money between your accounts. They do not count as income or spending.',
                style: TextStyle(fontSize: 11, color: muted),
              ),
              SizedBox(height: 14),
              DropdownButtonFormField<String>(
                initialValue: from,
                decoration: InputDecoration(labelText: 'From account'),
                items: accounts
                    .map(
                      (a) =>
                          DropdownMenuItem(value: a.name, child: Text(a.name)),
                    )
                    .toList(),
                onChanged: (v) => from = v ?? from,
              ),
              SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: to,
                decoration: InputDecoration(labelText: 'To account'),
                items: accounts
                    .map(
                      (a) =>
                          DropdownMenuItem(value: a.name, child: Text(a.name)),
                    )
                    .toList(),
                onChanged: (v) => to = v ?? to,
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: amount,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: 'Amount',
                  suffixText: currency,
                ),
                validator: (v) =>
                    v == null ||
                        parseMinorUnits(v, currency) == null ||
                        parseMinorUnits(v, currency)! <= 0
                    ? 'Enter a valid amount'
                    : null,
              ),
              SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () async {
                    if (!form.currentState!.validate()) return;
                    if (from == to) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Choose two different accounts.'),
                        ),
                      );
                      return;
                    }
                    final source = accounts.firstWhere((a) => a.name == from);
                    final target = accounts.firstWhere((a) => a.name == to);
                    if (source.currency != target.currency ||
                        source.currency != currency) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Transfers currently require matching currencies.',
                          ),
                        ),
                      );
                      return;
                    }
                    final amountValue = parseMinorUnits(amount.text, currency)!;
                    if (amountValue > await _accountBalance(source)) {
                      if (ctx.mounted) {
                        ScaffoldMessenger.of(ctx).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'The source account does not have enough recorded funds.',
                            ),
                          ),
                        );
                      }
                      return;
                    }
                    await db
                        .into(db.financeTransfers)
                        .insert(
                          FinanceTransfersCompanion.insert(
                            id: DateTime.now().microsecondsSinceEpoch
                                .toString(),
                            fromAccount: from,
                            toAccount: to,
                            currency: source.currency,
                            amountMinor: amountValue,
                            transferDate: DateTime.now(),
                          ),
                        );
                    if (ctx.mounted) Navigator.pop(ctx);
                  },
                  style: FilledButton.styleFrom(backgroundColor: forest),
                  child: Text('Transfer money'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
