part of '../../../main.dart';

extension _BudgetsRecordbudgetchange on _WispenHomeState {
  Future<void> _recordBudgetChange(FinanceBudget budget, String action) async {
    await db
        .into(db.financeBudgetHistory)
        .insert(
          FinanceBudgetHistoryCompanion.insert(
            id: _newRecordId(),
            budgetId: budget.id,
            changedAt: DateTime.now(),
            snapshot: jsonEncode(budget.toJson()),
            changeType: action,
          ),
        );
  }
}
