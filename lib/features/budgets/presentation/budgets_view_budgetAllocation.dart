part of '../../../main.dart';

extension _BudgetsBudgetallocation on _WispenHomeState {
  int _budgetAllocation(
    FinanceBudget budget,
    List<FinanceTransaction> all,
    BudgetPeriodRange current,
  ) {
    if (!budget.rollover || budget.startDate.isAfter(current.start))
      return budget.amountMinor;
    var cursor = DateTime(
      budget.startDate.year,
      budget.startDate.month,
      budget.startDate.day,
    );
    var carry = 0;
    var loops = 0;
    while (cursor.isBefore(current.start) && loops < 1000) {
      final prior = budgetPeriodRange(
        anchor: budget.startDate,
        date: cursor,
        period: budget.period,
        customEnd: budget.endDate,
        anchorRule: budget.periodAnchorRule,
      );
      if (!prior.end.isAfter(cursor)) break;
      final priorSpent = all
          .where(
            (t) =>
                t.currency == budget.currency &&
                _appliesToBudget(t, budget) &&
                prior.contains(t.transactionDate),
          )
          .fold<int>(0, (sum, t) => sum + t.amountMinor);
      final remaining = budget.amountMinor + carry - priorSpent;
      carry = remaining < 0
          ? remaining
          : budget.rolloverCapMinor == null
          ? remaining
          : min(remaining, budget.rolloverCapMinor!);
      cursor = prior.end;
      loops++;
    }
    return max(0, budget.amountMinor + carry);
  }
}
