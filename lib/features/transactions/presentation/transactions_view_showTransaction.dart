part of '../../../main.dart';

extension _TransactionsShowtransaction on _WispenHomeState {
  Future<void> showTransaction({FinanceTransaction? existing}) async {
    final form = GlobalKey<FormState>();
    final amount = TextEditingController(
      text: existing == null
          ? ''
          : minorUnitsInput(existing.amountMinor, existing.currency),
    );
    final desc = TextEditingController(text: existing?.description ?? '');
    final source = TextEditingController(text: existing?.source ?? '');
    final note = TextEditingController(text: existing?.notes ?? '');
    Uint8List? attachment = existing?.attachment;
    String? attachmentName = existing?.attachmentName;
    String? budgetId = existing?.budgetId;
    String kind = existing?.kind ?? 'expense',
        cat = existing?.category ?? expenseCats.first,
        account = existing?.account ?? '',
        method = existing?.paymentMethod ?? 'Cash',
        curr = existing?.currency ?? currency;
    DateTime date = existing?.transactionDate ?? DateTime.now();
    final customCategories = await (db.select(
      db.financeCategories,
    )..where((c) => c.archived.equals(false))).get();
    final accounts = await db.select(db.financeAccounts).get();
    final allBudgets = await db.select(db.financeBudgets).get();
    if (!mounted) return;
    List<String> categoryChoices(String type) => {
      ...(type == 'income' ? incomeCats : expenseCats),
      ...customCategories.where((c) => c.type == type).map((c) => c.name),
    }.toList();
    if (accounts.isEmpty) {
      info(
        'Add an account first',
        'Create your cash, bank or mobile money account before recording a transaction.',
      );
      await showAccount();
      return;
    }
    if (existing == null) {
      account = accounts.first.name;
      curr = accounts.first.currency;
    }
    if (budgetId == null) {
      final linkedCategory = customCategories
          .where((c) => c.name == cat)
          .toList();
      if (linkedCategory.isNotEmpty)
        budgetId = linkedCategory.first.defaultBudgetId;
    }
    if (!mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) => Container(
          padding: const EdgeInsets.fromLTRB(20, 15, 20, 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Form(
            key: form,
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 36,
                      height: 4,
                      decoration: BoxDecoration(
                        color: const Color(0xFFDDE5DE),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${existing == null ? 'Add' : 'Edit'} ${kind == 'income' ? 'income' : 'expense'}',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.w800,
                            color: ink,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(ctx),
                        icon: Icon(Icons.close),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(
                        value: 'expense',
                        label: Text('Expense'),
                        icon: Icon(Icons.north_east_rounded),
                      ),
                      ButtonSegment(
                        value: 'income',
                        label: Text('Income'),
                        icon: Icon(Icons.south_west_rounded),
                      ),
                    ],
                    selected: {kind},
                    onSelectionChanged: (s) => setSheet(() {
                      kind = s.first;
                      cat = categoryChoices(kind).first;
                    }),
                  ),
                  if (kind == 'income') ...[
                    SizedBox(height: 12),
                    TextFormField(
                      controller: source,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: InputDecoration(
                        labelText: 'Income source',
                        hintText: 'Employer, client, gift giver…',
                      ),
                      validator: (value) =>
                          kind == 'income' &&
                              (value == null || value.trim().isEmpty)
                          ? 'Enter where this income came from'
                          : null,
                    ),
                  ],
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: amount,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[0-9.]'),
                            ),
                          ],
                          decoration: InputDecoration(labelText: 'Amount'),
                          validator: (v) =>
                              v == null ||
                                  parseMinorUnits(v, curr) == null ||
                                  parseMinorUnits(v, curr)! <= 0
                              ? 'Enter a valid amount for $curr'
                              : null,
                        ),
                      ),
                      SizedBox(width: 10),
                      SizedBox(
                        width: 124,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => showCurrencyPicker(
                            context: ctx,
                            showFlag: true,
                            showCurrencyName: true,
                            showCurrencyCode: true,
                            favorite: const ['XAF', 'XOF', 'USD', 'EUR'],
                            onSelect: (selected) =>
                                setSheet(() => curr = selected.code),
                          ),
                          child: InputDecorator(
                            decoration: InputDecoration(
                              labelText: 'Currency',
                              suffixIcon: Icon(Icons.expand_more_rounded),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 14,
                              ),
                            ),
                            child: Text(
                              curr,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    controller: desc,
                    decoration: InputDecoration(
                      labelText: kind == 'expense'
                          ? 'Description'
                          : 'Description (optional)',
                    ),
                    validator: (v) =>
                        kind == 'expense' && (v == null || v.trim().isEmpty)
                        ? 'Add a description'
                        : null,
                  ),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: cat,
                          isExpanded: true,
                          decoration: InputDecoration(
                            labelText: 'Category',
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 14,
                            ),
                          ),
                          items: categoryChoices(kind)
                              .map(
                                (c) => DropdownMenuItem(
                                  value: c,
                                  child: Text(
                                    c,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (v) => setSheet(() {
                            cat = v ?? cat;
                            final linked = customCategories
                                .where((c) => c.name == cat)
                                .toList();
                            budgetId = linked.isEmpty
                                ? null
                                : linked.first.defaultBudgetId;
                          }),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: account,
                          isExpanded: true,
                          decoration: InputDecoration(
                            labelText: 'Account',
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 14,
                            ),
                          ),
                          items: [
                            ...accounts.map(
                              (a) => DropdownMenuItem(
                                value: a.name,
                                child: Text(
                                  a.name,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                            if (accounts.isEmpty)
                              const DropdownMenuItem(
                                value: 'Cash wallet',
                                child: Text('Cash wallet'),
                              ),
                          ],
                          onChanged: (v) =>
                              setSheet(() => account = v ?? account),
                        ),
                      ),
                    ],
                  ),
                  if (kind == 'expense') ...[
                    SizedBox(height: 10),
                    DropdownButtonFormField<String?>(
                      initialValue: budgetId,
                      decoration: InputDecoration(
                        labelText: 'Budget (optional)',
                      ),
                      items: [
                        const DropdownMenuItem<String?>(
                          value: null,
                          child: Text('No budget'),
                        ),
                        ...allBudgets
                            .where(
                              (b) =>
                                  b.active &&
                                  b.category == cat &&
                                  b.currency == curr,
                            )
                            .map(
                              (b) => DropdownMenuItem<String?>(
                                value: b.id,
                                child: Text(b.name),
                              ),
                            ),
                      ],
                      onChanged: (value) => setSheet(() => budgetId = value),
                    ),
                  ],
                  SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: method,
                          decoration: InputDecoration(
                            labelText: 'Payment method',
                          ),
                          items: ['Cash', 'Bank', 'Mobile Money', 'Card']
                              .map(
                                (m) =>
                                    DropdownMenuItem(value: m, child: Text(m)),
                              )
                              .toList(),
                          onChanged: (v) =>
                              setSheet(() => method = v ?? method),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: InkWell(
                          onTap: () async {
                            final d = await showDatePicker(
                              context: ctx,
                              initialDate: date,
                              firstDate: DateTime(2000),
                              lastDate: DateTime.now().add(
                                const Duration(days: 1),
                              ),
                            );
                            if (d != null) setSheet(() => date = d);
                          },
                          child: InputDecorator(
                            decoration: InputDecoration(labelText: 'Date'),
                            child: Text(
                              DateFormat('d MMM yyyy').format(date),
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    controller: note,
                    decoration: InputDecoration(labelText: 'Notes (optional)'),
                    maxLines: 2,
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          attachmentName == null
                              ? 'Receipt or attachment (optional)'
                              : attachmentName!,
                          style: TextStyle(fontSize: 11, color: muted),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (attachment != null)
                        IconButton(
                          tooltip: 'Remove attachment',
                          onPressed: () => setSheet(() {
                            attachment = null;
                            attachmentName = null;
                          }),
                          icon: Icon(Icons.close_rounded, size: 18),
                        ),
                      OutlinedButton.icon(
                        onPressed: () async {
                          final picked = await FilePicker.pickFiles(
                            type: FileType.any,
                          );
                          if (picked.isEmpty) return;
                          final file = picked.first;
                          final bytes = await file.readAsBytes();
                          if (bytes.length > 20 * 1024 * 1024) {
                            if (ctx.mounted) {
                              ScaffoldMessenger.of(ctx).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Attachments must be 20 MB or smaller.',
                                  ),
                                ),
                              );
                            }
                            return;
                          }
                          setSheet(() {
                            attachment = bytes;
                            attachmentName = file.name;
                          });
                        },
                        icon: Icon(Icons.attach_file_rounded, size: 17),
                        label: Text(attachment == null ? 'Attach' : 'Replace'),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: FilledButton(
                      onPressed: () async {
                        if (!form.currentState!.validate()) return;
                        final selectedAccountCurrency = accounts.isEmpty
                            ? currency
                            : accounts
                                  .firstWhere((a) => a.name == account)
                                  .currency;
                        if (selectedAccountCurrency != curr) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Choose an account that uses the selected currency.',
                              ),
                            ),
                          );
                          return;
                        }
                        final val = parseMinorUnits(amount.text, curr)!;
                        final now = DateTime.now();
                        final noteValue = note.text.trim().isEmpty
                            ? null
                            : note.text.trim();
                        if (kind == 'expense' && budgetId == null) {
                          final matches = allBudgets
                              .where(
                                (b) =>
                                    b.active &&
                                    b.category == cat &&
                                    b.currency == curr,
                              )
                              .toList();
                          if (matches.length == 1) budgetId = matches.single.id;
                        }
                        if (existing == null) {
                          await db
                              .into(db.financeTransactions)
                              .insert(
                                FinanceTransactionsCompanion.insert(
                                  id: '${now.microsecondsSinceEpoch}',
                                  kind: kind,
                                  description: desc.text.trim().isEmpty
                                      ? source.text.trim()
                                      : desc.text.trim(),
                                  source: Value(
                                    kind == 'income'
                                        ? source.text.trim()
                                        : null,
                                  ),
                                  category: cat,
                                  account: account,
                                  currency: Value(curr),
                                  amountMinor: val,
                                  transactionDate: date,
                                  paymentMethod: Value(method),
                                  notes: Value(noteValue),
                                  budgetId: Value(budgetId),
                                  attachment: Value(attachment),
                                  attachmentName: Value(attachmentName),
                                  createdAt: now,
                                  updatedAt: now,
                                ),
                              );
                        } else {
                          await (db.update(
                            db.financeTransactions,
                          )..where((t) => t.id.equals(existing.id))).write(
                            FinanceTransactionsCompanion(
                              kind: Value(kind),
                              description: Value(
                                desc.text.trim().isEmpty
                                    ? source.text.trim()
                                    : desc.text.trim(),
                              ),
                              source: Value(
                                kind == 'income' ? source.text.trim() : null,
                              ),
                              category: Value(cat),
                              account: Value(account),
                              currency: Value(curr),
                              amountMinor: Value(val),
                              transactionDate: Value(date),
                              paymentMethod: Value(method),
                              notes: Value(noteValue),
                              budgetId: Value(budgetId),
                              attachment: Value(attachment),
                              attachmentName: Value(attachmentName),
                              updatedAt: Value(now),
                            ),
                          );
                        }
                        FinanceBudget? crossedBudget;
                        int? crossedThreshold;
                        if (kind == 'expense') {
                          final applicable =
                              await (db.select(db.financeBudgets)..where(
                                    (b) =>
                                        b.category.equals(cat) &
                                        b.currency.equals(curr) &
                                        b.active.equals(true),
                                  ))
                                  .get();
                          for (final budget in applicable) {
                            final range = budgetPeriodRange(
                              anchor: budget.startDate,
                              date: date,
                              period: budget.period,
                              customEnd: budget.endDate,
                              anchorRule: budget.periodAnchorRule,
                            );
                            final transactions =
                                await (db.select(db.financeTransactions)..where(
                                      (t) =>
                                          t.category.equals(cat) &
                                          t.currency.equals(curr) &
                                          t.kind.equals('expense') &
                                          t.deleted.equals(false),
                                    ))
                                    .get();
                            final spent = transactions
                                .where((t) => range.contains(t.transactionDate))
                                .fold<int>(0, (sum, t) => sum + t.amountMinor);
                            final allocation = _budgetAllocation(
                              budget,
                              transactions,
                              range,
                            );
                            List<int> thresholds;
                            try {
                              thresholds =
                                  (jsonDecode(budget.alertThresholds) as List)
                                      .cast<int>();
                            } catch (_) {
                              thresholds = [budget.alertPercent];
                            }
                            for (final threshold in thresholds..sort()) {
                              if (spent * 100 < allocation * threshold)
                                continue;
                              final eventId =
                                  '${budget.id}_${range.start.toIso8601String()}_$threshold';
                              final priorAlert =
                                  await (db.select(db.financeBudgetAlertEvents)
                                        ..where((e) => e.id.equals(eventId)))
                                      .getSingleOrNull();
                              if (priorAlert == null) {
                                await db
                                    .into(db.financeBudgetAlertEvents)
                                    .insert(
                                      FinanceBudgetAlertEventsCompanion.insert(
                                        id: eventId,
                                        budgetId: budget.id,
                                        periodStart: range.start,
                                        createdAt: now,
                                      ),
                                    );
                                if (threshold > (crossedThreshold ?? 0)) {
                                  crossedBudget = budget;
                                  crossedThreshold = threshold;
                                }
                              }
                            }
                          }
                        }
                        if (ctx.mounted) Navigator.pop(ctx);
                        if (mounted) setState(() => tab = 1);
                        if (mounted && crossedBudget != null) {
                          _showBudgetAlert(
                            crossedBudget,
                            date,
                            threshold:
                                crossedThreshold ?? crossedBudget.alertPercent,
                          );
                        }
                      },
                      style: FilledButton.styleFrom(backgroundColor: forest),
                      child: Text(
                        'Save transaction',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      amount.dispose();
      desc.dispose();
      source.dispose();
      note.dispose();
    });
  }
}
