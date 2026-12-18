part of '../../../main.dart';

extension _CategoriesDeletecategory on _WispenHomeState {
  Future<void> deleteCategory(FinanceCategory category) async {
    final fallback = category.type == 'income'
        ? 'Other income'
        : 'Other expenses';
    final usedTransactions = await (db.select(
      db.financeTransactions,
    )..where((t) => t.category.equals(category.name))).get();
    final usedBudgets = await (db.select(
      db.financeBudgets,
    )..where((b) => b.category.equals(category.name))).get();
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Delete category?'),
        content: Text(
          usedTransactions.isEmpty && usedBudgets.isEmpty
              ? 'This category is not used and can be deleted.'
              : 'Existing transactions and budgets will be reassigned to “$fallback” so their history is retained.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text('Delete'),
          ),
        ],
      ),
    );
    if (shouldDelete != true) return;
    await db.transaction(() async {
      if (usedTransactions.isNotEmpty) {
        await (db.update(
          db.financeTransactions,
        )..where((t) => t.category.equals(category.name))).write(
          FinanceTransactionsCompanion(
            category: Value(fallback),
            updatedAt: Value(DateTime.now()),
          ),
        );
      }
      if (usedBudgets.isNotEmpty) {
        await (db.update(db.financeBudgets)
              ..where((b) => b.category.equals(category.name)))
            .write(FinanceBudgetsCompanion(category: Value(fallback)));
      }
      await (db.delete(
        db.financeCategories,
      )..where((c) => c.id.equals(category.id))).go();
    });
  }
}
