part of '../../../main.dart';

extension _BudgetsDeletebudget on _WispenHomeState {
  Future<void> deleteBudget(FinanceBudget budget) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Delete budget?'),
        content: Text(
          'Transaction history stays in your ledger. The budget definition and its alert state will be removed.',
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
    if (confirm != true) return;
    await db.transaction(() async {
      await _recordBudgetChange(budget, 'deleted');
      await (db.delete(
        db.financeBudgets,
      )..where((b) => b.id.equals(budget.id))).go();
    });
  }
}
