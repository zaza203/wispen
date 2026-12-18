part of '../../../main.dart';

extension _BudgetsUpdatebudgetstatus on _WispenHomeState {
  Future<void> updateBudgetStatus(FinanceBudget budget, bool active) async {
    await db.transaction(() async {
      await _recordBudgetChange(budget, active ? 'resumed' : 'paused');
      await (db.update(
        db.financeBudgets,
      )..where((b) => b.id.equals(budget.id))).write(
        FinanceBudgetsCompanion(
          active: Value(active),
          status: Value(active ? 'active' : 'paused'),
        ),
      );
    });
  }
}
