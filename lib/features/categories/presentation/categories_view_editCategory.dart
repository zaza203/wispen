part of '../../../main.dart';

extension _CategoriesEditcategory on _WispenHomeState {
  Future<void> editCategory(FinanceCategory category) async {
    final name = TextEditingController(text: category.name);
    final description = TextEditingController(text: category.description ?? '');
    var color = category.colorValue;
    final form = GlobalKey<FormState>();
    const palette = [
      0xFF5A9A78,
      0xFF7182B0,
      0xFFCA8A4D,
      0xFFA477A7,
      0xFFE47760,
    ];
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, refresh) => AlertDialog(
          title: Text('Edit category'),
          content: Form(
            key: form,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: name,
                  decoration: InputDecoration(labelText: 'Name'),
                  validator: (v) => v == null || v.trim().isEmpty
                      ? 'Enter a category name'
                      : null,
                ),
                SizedBox(height: 10),
                TextField(
                  controller: description,
                  decoration: InputDecoration(
                    labelText: 'Description (optional)',
                  ),
                ),
                SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final value in palette)
                      InkWell(
                        onTap: () => refresh(() => color = value),
                        child: CircleAvatar(
                          radius: 15,
                          backgroundColor: Color(value),
                          child: color == value
                              ? Icon(
                                  Icons.check,
                                  size: 16,
                                  color: Theme.of(ctx).colorScheme.onPrimary,
                                )
                              : null,
                        ),
                      ),
                  ],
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
              onPressed: () async {
                if (!form.currentState!.validate()) return;
                await (db.update(
                  db.financeCategories,
                )..where((c) => c.id.equals(category.id))).write(
                  FinanceCategoriesCompanion(
                    name: Value(name.text.trim()),
                    description: Value(
                      description.text.trim().isEmpty
                          ? null
                          : description.text.trim(),
                    ),
                    colorValue: Value(color),
                  ),
                );
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: Text('Save'),
            ),
          ],
        ),
      ),
    );
    name.dispose();
    description.dispose();
  }
}
