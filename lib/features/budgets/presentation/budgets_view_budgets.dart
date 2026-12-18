part of '../../../main.dart';

extension _BudgetsBudgets on _WispenHomeState {
  Widget budgets() => Column(
    children: [
      pageHeader('Budgets', 'Plan spending and stay on track.'),
      Expanded(
        child: StreamBuilder<List<FinanceBudget>>(
          stream: db.select(db.financeBudgets).watch(),
          builder: (context, snapshot) {
            final items = snapshot.data ?? <FinanceBudget>[];
            if (items.isEmpty) {
              return emptyState(
                'Make a plan for your money',
                'Create a budget for any category and monitor spending as it happens.',
                action: ('Create budget', showBudget),
              );
            }
            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 2, 16, 22),
              children: items.map(_budgetCard).toList(),
            );
          },
        ),
      ),
    ],
  );
}
