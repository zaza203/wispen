part of '../../../main.dart';

extension _BudgetsAppliestobudget on _WispenHomeState {
  bool _appliesToBudget(FinanceTransaction transaction, FinanceBudget budget) =>
      transaction.kind == 'expense' &&
      !transaction.deleted &&
      (transaction.budgetId == budget.id ||
          (transaction.budgetId == null &&
              transaction.category == budget.category));
}
