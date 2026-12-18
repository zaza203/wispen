part of '../../../main.dart';

extension _RecurringCreaterecurringrule on _WispenHomeState {
  Future<void> createRecurringRule() async {
    final accounts = await db.select(db.financeAccounts).get();
    if (accounts.isEmpty) {
      if (mounted) {
        info(
          'Add an account first',
          'Create an account before scheduling an income or expense.',
        );
      }
      return;
    }
    final form = GlobalKey<FormState>();
    final description = TextEditingController();
    final amount = TextEditingController();
    final intervalInput = TextEditingController(text: '1');
    var kind = 'expense';
    var category = expenseCats.first;
    var account = accounts.first.name;
    var currencyCode = accounts.first.currency;
    var frequency = 'Monthly';
    var recurrenceInterval = 1;
    var nextDate = DateTime.now();
    final customCategories = await (db.select(
      db.financeCategories,
    )..where((c) => c.archived.equals(false))).get();
    if (!mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, setSheet) => Container(
          padding: EdgeInsets.fromLTRB(
            20,
            18,
            20,
            MediaQuery.of(sheetContext).viewInsets.bottom + 18,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Form(
            key: form,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Add recurring schedule',
                    style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
                  ),
                  SizedBox(height: 14),
                  DropdownButtonFormField<String>(
                    initialValue: kind,
                    decoration: InputDecoration(labelText: 'Type'),
                    items: const [
                      DropdownMenuItem(
                        value: 'expense',
                        child: Text('Expected expense'),
                      ),
                      DropdownMenuItem(
                        value: 'income',
                        child: Text('Expected income'),
                      ),
                    ],
                    onChanged: (v) {
                      if (v != null) {
                        setSheet(() {
                          kind = v;
                          category = v == 'income'
                              ? incomeCats.first
                              : expenseCats.first;
                        });
                      }
                    },
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: description,
                    decoration: InputDecoration(labelText: 'Description'),
                    validator: (v) => v == null || v.trim().isEmpty
                        ? 'Enter a description'
                        : null,
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: amount,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: 'Amount ($currencyCode)',
                    ),
                    validator: (v) =>
                        v == null ||
                            parseMinorUnits(v, currencyCode) == null ||
                            parseMinorUnits(v, currencyCode)! <= 0
                        ? 'Enter a valid amount'
                        : null,
                  ),
                  SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    initialValue: category,
                    decoration: InputDecoration(labelText: 'Category'),
                    items:
                        [
                              ...(kind == 'income' ? incomeCats : expenseCats),
                              ...customCategories
                                  .where((c) => c.type == kind)
                                  .map((c) => c.name),
                            ]
                            .map(
                              (v) => DropdownMenuItem(value: v, child: Text(v)),
                            )
                            .toList(),
                    onChanged: (v) {
                      if (v != null) setSheet(() => category = v);
                    },
                  ),
                  SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    initialValue: account,
                    decoration: InputDecoration(labelText: 'Account'),
                    items: accounts
                        .map(
                          (a) => DropdownMenuItem(
                            value: a.name,
                            child: Text('${a.name} · ${a.currency}'),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v != null) {
                        setSheet(() {
                          account = v;
                          currencyCode = accounts
                              .firstWhere((a) => a.name == v)
                              .currency;
                        });
                      }
                    },
                  ),
                  SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    initialValue: frequency,
                    decoration: InputDecoration(labelText: 'Repeats'),
                    items:
                        const [
                              'Daily',
                              'Every 2 days',
                              'Every 3 days',
                              'Every 4 days',
                              'Every 5 days',
                              'Weekly',
                              'Every 2 weeks',
                              'Monthly',
                              'Every 2 months',
                              'Every 6 months',
                              'Quarterly',
                              'Yearly',
                              'Custom daily',
                              'Custom weekly',
                              'Custom monthly',
                            ]
                            .map(
                              (v) => DropdownMenuItem(value: v, child: Text(v)),
                            )
                            .toList(),
                    onChanged: (v) {
                      if (v != null) setSheet(() => frequency = v);
                    },
                  ),
                  if (frequency.startsWith('Custom')) ...[
                    SizedBox(height: 10),
                    TextFormField(
                      controller: intervalInput,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText:
                            'Repeat every ${frequency.substring(7).toLowerCase()}',
                      ),
                      validator: (value) {
                        final parsed = int.tryParse(value ?? '');
                        final maxInterval = frequency == 'Custom daily'
                            ? 365
                            : frequency == 'Custom weekly'
                            ? 52
                            : 24;
                        return parsed == null ||
                                parsed < 1 ||
                                parsed > maxInterval
                            ? 'Enter a number from 1 to $maxInterval'
                            : null;
                      },
                      onChanged: (value) =>
                          recurrenceInterval = int.tryParse(value) ?? 1,
                    ),
                  ],
                  SizedBox(height: 10),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text('First expected date'),
                    subtitle: Text(DateFormat('d MMM yyyy').format(nextDate)),
                    trailing: Icon(Icons.calendar_month_outlined),
                    onTap: () async {
                      final selected = await showDatePicker(
                        context: sheetContext,
                        initialDate: nextDate,
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                      );
                      if (selected != null) setSheet(() => nextDate = selected);
                    },
                  ),
                  SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () async {
                        if (!form.currentState!.validate()) return;
                        await db
                            .into(db.financeRecurringRules)
                            .insert(
                              FinanceRecurringRulesCompanion.insert(
                                id: _newRecordId(),
                                kind: kind,
                                description: description.text.trim(),
                                category: category,
                                account: account,
                                currency: currencyCode,
                                amountMinor: parseMinorUnits(
                                  amount.text,
                                  currencyCode,
                                )!,
                                paymentMethod: 'Cash',
                                frequency: frequency,
                                interval: Value(recurrenceInterval),
                                nextDate: nextDate,
                              ),
                            );
                        if (sheetContext.mounted) Navigator.pop(sheetContext);
                      },
                      style: FilledButton.styleFrom(backgroundColor: forest),
                      child: Text('Save schedule'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    description.dispose();
    amount.dispose();
    intervalInput.dispose();
  }
}
