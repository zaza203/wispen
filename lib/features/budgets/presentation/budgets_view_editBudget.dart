part of '../../../main.dart';

extension _BudgetsEditbudget on _WispenHomeState {
  Future<void> editBudget(FinanceBudget budget) async {
    final name = TextEditingController(text: budget.name);
    final amount = TextEditingController(
      text: minorUnitsInput(budget.amountMinor, budget.currency),
    );
    final description = TextEditingController(text: budget.description ?? '');
    final form = GlobalKey<FormState>();
    String period = budget.period;
    String status = budget.status;
    String anchorRule = budget.periodAnchorRule;
    DateTime? endDate = budget.endDate;
    final periods = {
      ...[
        'Daily',
        'Every 2 days',
        'Every 3 days',
        'Every 4 days',
        'Every 5 days',
        'Weekly',
        'Every 2 weeks',
        'Monthly',
        'Every 2 months',
        'Quarterly',
        'Every 6 months',
        'Annually',
        'Custom date range',
      ],
      budget.period,
    }.toList();
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, refresh) => AlertDialog(
          title: Text('Edit budget'),
          content: Form(
            key: form,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: name,
                    decoration: InputDecoration(labelText: 'Budget name'),
                    validator: (v) =>
                        v == null || v.trim().isEmpty ? 'Enter a name' : null,
                  ),
                  TextFormField(
                    controller: amount,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: 'Amount (${budget.currency})',
                    ),
                    validator: (v) =>
                        v == null ||
                            parseMinorUnits(v, budget.currency) == null ||
                            parseMinorUnits(v, budget.currency)! <= 0
                        ? 'Enter a valid amount'
                        : null,
                  ),
                  TextField(
                    controller: description,
                    decoration: InputDecoration(
                      labelText: 'Description (optional)',
                    ),
                  ),
                  DropdownButtonFormField<String>(
                    initialValue: periods.contains(period) ? period : 'Monthly',
                    decoration: InputDecoration(labelText: 'Period'),
                    items: periods
                        .map((v) => DropdownMenuItem(value: v, child: Text(v)))
                        .toList(),
                    onChanged: (v) => refresh(() => period = v ?? period),
                  ),
                  DropdownButtonFormField<String>(
                    initialValue: anchorRule,
                    decoration: InputDecoration(labelText: 'Cycle alignment'),
                    items: const [
                      DropdownMenuItem(
                        value: 'anchored',
                        child: Text('Count from the start date'),
                      ),
                      DropdownMenuItem(
                        value: 'calendar',
                        child: Text('Reset to calendar boundaries'),
                      ),
                    ],
                    onChanged: (v) =>
                        refresh(() => anchorRule = v ?? anchorRule),
                  ),
                  DropdownButtonFormField<String>(
                    initialValue: status,
                    decoration: InputDecoration(labelText: 'Status'),
                    items: const ['active', 'paused', 'completed', 'archived']
                        .map(
                          (v) => DropdownMenuItem(
                            value: v,
                            child: Text(v[0].toUpperCase() + v.substring(1)),
                          ),
                        )
                        .toList(),
                    onChanged: (v) => refresh(() => status = v ?? status),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text('End date (optional)'),
                    subtitle: Text(
                      endDate == null
                          ? 'No end date'
                          : DateFormat('d MMM yyyy').format(endDate!),
                    ),
                    trailing: Icon(Icons.calendar_month_outlined),
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: ctx,
                        initialDate:
                            endDate ??
                            DateTime.now().add(const Duration(days: 30)),
                        firstDate: budget.startDate,
                        lastDate: DateTime(2100),
                      );
                      if (picked != null) refresh(() => endDate = picked);
                    },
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
                await db.transaction(() async {
                  await _recordBudgetChange(budget, 'edited');
                  await (db.update(
                    db.financeBudgets,
                  )..where((b) => b.id.equals(budget.id))).write(
                    FinanceBudgetsCompanion(
                      name: Value(name.text.trim()),
                      amountMinor: Value(
                        parseMinorUnits(amount.text, budget.currency)!,
                      ),
                      period: Value(period),
                      endDate: Value(endDate),
                      description: Value(
                        description.text.trim().isEmpty
                            ? null
                            : description.text.trim(),
                      ),
                      status: Value(status),
                      active: Value(status == 'active'),
                      periodAnchorRule: Value(anchorRule),
                    ),
                  );
                });
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: Text('Save changes'),
            ),
          ],
        ),
      ),
    );
    name.dispose();
    amount.dispose();
    description.dispose();
  }
}
