part of '../../../main.dart';

extension _AccountsShowaccount on _WispenHomeState {
  Future<void> showAccount() async {
    final name = TextEditingController(),
        opening = TextEditingController(text: '0'),
        description = TextEditingController();
    String kind = 'Cash';
    final form = GlobalKey<FormState>();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          24,
          20,
          MediaQuery.of(ctx).viewInsets.bottom + 20,
        ),
        child: Form(
          key: form,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Add account',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: name,
                decoration: InputDecoration(labelText: 'Account name'),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Enter a name' : null,
              ),
              SizedBox(height: 10),
              TextField(
                controller: description,
                decoration: InputDecoration(
                  labelText: 'Description (optional)',
                ),
              ),
              SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: kind,
                decoration: InputDecoration(labelText: 'Account type'),
                items: ['Cash', 'Bank', 'Mobile Money', 'Savings', 'Other']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => kind = v ?? kind,
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: opening,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: 'Opening balance',
                  suffixText: currency,
                ),
              ),
              SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () async {
                    if (!form.currentState!.validate()) return;
                    await db
                        .into(db.financeAccounts)
                        .insert(
                          FinanceAccountsCompanion.insert(
                            id: DateTime.now().microsecondsSinceEpoch
                                .toString(),
                            name: name.text.trim(),
                            kind: kind,
                            currency: Value(currency),
                            description: Value(
                              description.text.trim().isEmpty
                                  ? null
                                  : description.text.trim(),
                            ),
                            openingBalanceMinor: Value(
                              parseMinorUnits(opening.text, currency) ?? 0,
                            ),
                          ),
                        );
                    if (ctx.mounted) Navigator.pop(ctx);
                  },
                  style: FilledButton.styleFrom(backgroundColor: forest),
                  child: Text('Save account'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    name.dispose();
    opening.dispose();
    description.dispose();
  }
}
