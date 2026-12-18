part of '../../../main.dart';

extension _CategoriesShownewcategory on _WispenHomeState {
  Future<void> showNewCategory() async {
    final name = TextEditingController();
    final description = TextEditingController();
    final existingCategories = await db.select(db.financeCategories).get();
    final budgets = await db.select(db.financeBudgets).get();
    String type = 'expense';
    String iconName = 'category';
    int colorValue = 0xFF5A9A78;
    String? parentName;
    String? defaultBudgetId;
    final form = GlobalKey<FormState>();
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, refresh) => AlertDialog(
          title: Text('New category'),
          content: Form(
            key: form,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: name,
                    decoration: InputDecoration(labelText: 'Category name'),
                    validator: (v) => v == null || v.trim().isEmpty
                        ? 'Enter a category name'
                        : null,
                  ),
                  SizedBox(height: 12),
                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(value: 'expense', label: Text('Expense')),
                      ButtonSegment(value: 'income', label: Text('Income')),
                    ],
                    selected: {type},
                    onSelectionChanged: (v) => refresh(() => type = v.first),
                  ),
                  SizedBox(height: 10),
                  TextField(
                    controller: description,
                    decoration: InputDecoration(
                      labelText: 'Description (optional)',
                    ),
                  ),
                  DropdownButtonFormField<String>(
                    initialValue: iconName,
                    decoration: InputDecoration(labelText: 'Icon'),
                    items:
                        const [
                              'category',
                              'food',
                              'home',
                              'transport',
                              'health',
                              'education',
                              'payments',
                              'shopping',
                            ]
                            .map(
                              (v) => DropdownMenuItem(value: v, child: Text(v)),
                            )
                            .toList(),
                    onChanged: (v) => refresh(() => iconName = v ?? iconName),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.only(top: 8),
                      child: Text(
                        'Colour',
                        style: TextStyle(fontSize: 12, color: muted),
                      ),
                    ),
                  ),
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final color in const [
                        0xFF5A9A78,
                        0xFF7182B0,
                        0xFFCA8A4D,
                        0xFFA477A7,
                        0xFFE47760,
                      ])
                        InkWell(
                          onTap: () => refresh(() => colorValue = color),
                          child: CircleAvatar(
                            radius: 14,
                            backgroundColor: Color(color),
                            child: colorValue == color
                                ? Icon(
                                    Icons.check,
                                    size: 15,
                                    color: Theme.of(ctx).colorScheme.onPrimary,
                                  )
                                : null,
                          ),
                        ),
                    ],
                  ),
                  DropdownButtonFormField<String?>(
                    initialValue: parentName,
                    decoration: InputDecoration(
                      labelText: 'Parent category (optional)',
                    ),
                    items: [
                      const DropdownMenuItem<String?>(
                        value: null,
                        child: Text('None'),
                      ),
                      ...existingCategories
                          .where((c) => c.type == type && !c.archived)
                          .map(
                            (c) => DropdownMenuItem<String?>(
                              value: c.name,
                              child: Text(c.name),
                            ),
                          ),
                    ],
                    onChanged: (v) => refresh(() => parentName = v),
                  ),
                  DropdownButtonFormField<String?>(
                    initialValue: defaultBudgetId,
                    decoration: InputDecoration(
                      labelText: 'Default budget (optional)',
                    ),
                    items: [
                      const DropdownMenuItem<String?>(
                        value: null,
                        child: Text('None'),
                      ),
                      ...budgets
                          .where(
                            (b) =>
                                b.category == name.text ||
                                b.currency == currency,
                          )
                          .map(
                            (b) => DropdownMenuItem<String?>(
                              value: b.id,
                              child: Text(b.name),
                            ),
                          ),
                    ],
                    onChanged: (v) => refresh(() => defaultBudgetId = v),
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
                await db
                    .into(db.financeCategories)
                    .insert(
                      FinanceCategoriesCompanion.insert(
                        id: DateTime.now().microsecondsSinceEpoch.toString(),
                        name: name.text.trim(),
                        type: type,
                        description: Value(
                          description.text.trim().isEmpty
                              ? null
                              : description.text.trim(),
                        ),
                        colorValue: Value(colorValue),
                        iconName: Value(iconName),
                        parentName: Value(parentName),
                        defaultBudgetId: Value(defaultBudgetId),
                      ),
                    );
                if (ctx.mounted) Navigator.pop(ctx);
              },
              style: FilledButton.styleFrom(backgroundColor: forest),
              child: Text('Create'),
            ),
          ],
        ),
      ),
    );
    name.dispose();
    description.dispose();
  }
}
