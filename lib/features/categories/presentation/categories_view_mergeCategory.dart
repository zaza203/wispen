part of '../../../main.dart';

extension _CategoriesMergecategory on _WispenHomeState {
  Future<void> mergeCategory(FinanceCategory source) async {
    final choices =
        await (db.select(db.financeCategories)..where(
              (c) => c.id.isNotValue(source.id) & c.type.equals(source.type),
            ))
            .get();
    if (choices.isEmpty) {
      if (mounted) {
        info(
          'No merge destination',
          'Create another ${source.type} category before merging this one.',
        );
      }
      return;
    }
    FinanceCategory? destination;
    final selected = await showDialog<FinanceCategory>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Merge ${source.name}'),
        content: DropdownButtonFormField<FinanceCategory>(
          decoration: InputDecoration(labelText: 'Move records to'),
          items: choices
              .map((c) => DropdownMenuItem(value: c, child: Text(c.name)))
              .toList(),
          onChanged: (value) => destination = value,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, destination),
            child: Text('Merge'),
          ),
        ],
      ),
    );
    if (selected == null) return;
    await db.transaction(() async {
      await (db.update(
        db.financeTransactions,
      )..where((t) => t.category.equals(source.name))).write(
        FinanceTransactionsCompanion(
          category: Value(selected.name),
          updatedAt: Value(DateTime.now()),
        ),
      );
      await (db.update(db.financeBudgets)
            ..where((b) => b.category.equals(source.name)))
          .write(FinanceBudgetsCompanion(category: Value(selected.name)));
      await (db.delete(
        db.financeCategories,
      )..where((c) => c.id.equals(source.id))).go();
    });
  }
}
