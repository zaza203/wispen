part of '../../../main.dart';

extension _BudgetsShowbudget on _WispenHomeState {
  Future<void> showBudget() async {
    final form = GlobalKey<FormState>();
    final name = TextEditingController();
    final amount = TextEditingController();
    final description = TextEditingController();
    final customInterval = TextEditingController(text: '4');
    final rolloverCap = TextEditingController();
    String category = expenseCats.first, period = 'Monthly';
    String customUnit = 'days';
    final Set<int> alertThresholds = {80};
    final customAlert = TextEditingController();
    bool rollover = false;
    String anchorRule = 'anchored';
    DateTime startDate = DateTime.now();
    DateTime? endDate;
    final customCategories = await (db.select(
      db.financeCategories,
    )..where((c) => c.type.equals('expense') & c.archived.equals(false))).get();
    if (!mounted) return;
    final categoryChoices = {
      ...expenseCats,
      ...customCategories.map((c) => c.name),
    }.toList();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) => Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            24,
            20,
            MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Form(
            key: form,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Create budget',
                    style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: name,
                    decoration: InputDecoration(labelText: 'Budget name'),
                    validator: (v) =>
                        v == null || v.trim().isEmpty ? 'Enter a name' : null,
                  ),
                  SizedBox(height: 11),
                  TextFormField(
                    controller: amount,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: 'Planned amount',
                      suffixText: currency,
                    ),
                    validator: (v) =>
                        v == null ||
                            parseMinorUnits(v, currency) == null ||
                            parseMinorUnits(v, currency)! <= 0
                        ? 'Enter a valid amount'
                        : null,
                  ),
                  SizedBox(height: 10),
                  TextField(
                    controller: description,
                    decoration: InputDecoration(
                      labelText: 'Description (optional)',
                    ),
                  ),
                  SizedBox(height: 11),
                  DropdownButtonFormField<String>(
                    initialValue: category,
                    decoration: InputDecoration(labelText: 'Expense category'),
                    items: categoryChoices
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (v) => setSheet(() => category = v ?? category),
                  ),
                  SizedBox(height: 11),
                  DropdownButtonFormField<String>(
                    initialValue: period,
                    decoration: InputDecoration(labelText: 'Period'),
                    items:
                        [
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
                              'Custom interval',
                            ]
                            .map(
                              (e) => DropdownMenuItem(value: e, child: Text(e)),
                            )
                            .toList(),
                    onChanged: (v) => setSheet(() => period = v ?? period),
                  ),
                  if (period == 'Custom interval') ...[
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: customInterval,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: 'Repeat every',
                            ),
                            validator: (v) {
                              if (period != 'Custom interval') return null;
                              final value = int.tryParse(v ?? '');
                              return value == null || value < 1 || value > 365
                                  ? 'Enter 1–365'
                                  : null;
                            },
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            initialValue: customUnit,
                            decoration: InputDecoration(labelText: 'Unit'),
                            items: const ['days', 'weeks', 'months']
                                .map(
                                  (v) => DropdownMenuItem(
                                    value: v,
                                    child: Text(v),
                                  ),
                                )
                                .toList(),
                            onChanged: (v) =>
                                setSheet(() => customUnit = v ?? customUnit),
                          ),
                        ),
                      ],
                    ),
                  ],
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
                        setSheet(() => anchorRule = v ?? anchorRule),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text('Start date'),
                    subtitle: Text(DateFormat('d MMM yyyy').format(startDate)),
                    trailing: Icon(Icons.calendar_month_outlined),
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: ctx,
                        initialDate: startDate,
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                      );
                      if (picked != null) setSheet(() => startDate = picked);
                    },
                  ),
                  if (period == 'Custom date range')
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('End date'),
                      subtitle: Text(
                        endDate == null
                            ? 'Choose an end date'
                            : DateFormat('d MMM yyyy').format(endDate!),
                      ),
                      trailing: Icon(Icons.event_outlined),
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: ctx,
                          initialDate:
                              endDate ??
                              startDate.add(const Duration(days: 30)),
                          firstDate: startDate,
                          lastDate: DateTime(2100),
                        );
                        if (picked != null) setSheet(() => endDate = picked);
                      },
                    ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text('Carry unused budget forward'),
                    value: rollover,
                    onChanged: (value) => setSheet(() => rollover = value),
                  ),
                  if (rollover)
                    TextFormField(
                      controller: rolloverCap,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        labelText: 'Maximum carry-forward (optional)',
                        suffixText: currency,
                      ),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return null;
                        return parseMinorUnits(v, currency) == null
                            ? 'Enter a valid cap'
                            : null;
                      },
                    ),
                  SizedBox(height: 11),
                  Padding(
                    padding: EdgeInsets.only(top: 10),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Alert thresholds',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  Wrap(
                    spacing: 5,
                    children: [
                      for (final threshold in [50, 70, 80, 90, 100, 110])
                        FilterChip(
                          label: Text(
                            threshold > 100 ? 'Over 100%' : '$threshold%',
                          ),
                          selected: alertThresholds.contains(threshold),
                          onSelected: (selected) => setSheet(() {
                            if (selected) {
                              alertThresholds.add(threshold);
                            } else if (alertThresholds.length > 1) {
                              alertThresholds.remove(threshold);
                            }
                          }),
                        ),
                    ],
                  ),
                  TextFormField(
                    controller: customAlert,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Custom threshold (%)',
                    ),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return null;
                      final value = int.tryParse(v);
                      return value == null || value < 1 || value > 500
                          ? 'Enter a percentage from 1 to 500'
                          : null;
                    },
                  ),
                  SizedBox(height: 17),
                  SizedBox(
                    width: double.infinity,
                    height: 47,
                    child: FilledButton(
                      onPressed: () async {
                        if (!form.currentState!.validate()) return;
                        if (period == 'Custom date range' &&
                            (endDate == null || !endDate!.isAfter(startDate))) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Choose an end date after the start date.',
                              ),
                            ),
                          );
                          return;
                        }
                        final customEvery =
                            int.tryParse(customInterval.text) ?? 1;
                        final periodValue = period == 'Custom interval'
                            ? 'Every $customEvery $customUnit'
                            : period;
                        await db
                            .into(db.financeBudgets)
                            .insert(
                              FinanceBudgetsCompanion.insert(
                                id: DateTime.now().microsecondsSinceEpoch
                                    .toString(),
                                name: name.text.trim(),
                                category: category,
                                currency: Value(currency),
                                amountMinor: parseMinorUnits(
                                  amount.text,
                                  currency,
                                )!,
                                period: periodValue,
                                alertPercent: Value(
                                  alertThresholds.reduce(max),
                                ),
                                alertThresholds: Value(
                                  jsonEncode(
                                    {
                                      ...alertThresholds,
                                      if (customAlert.text.trim().isNotEmpty)
                                        int.parse(customAlert.text),
                                    }.toList()..sort(),
                                  ),
                                ),
                                startDate: startDate,
                                endDate: Value(endDate),
                                description: Value(
                                  description.text.trim().isEmpty
                                      ? null
                                      : description.text.trim(),
                                ),
                                rollover: Value(rollover),
                                rolloverCapMinor: Value(
                                  rolloverCap.text.trim().isEmpty
                                      ? null
                                      : parseMinorUnits(
                                          rolloverCap.text,
                                          currency,
                                        ),
                                ),
                                periodAnchorRule: Value(anchorRule),
                              ),
                            );
                        if (ctx.mounted) Navigator.pop(ctx);
                      },
                      style: FilledButton.styleFrom(backgroundColor: forest),
                      child: Text('Create budget'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    name.dispose();
    amount.dispose();
    description.dispose();
    customInterval.dispose();
    rolloverCap.dispose();
    customAlert.dispose();
  }
}
