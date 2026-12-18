part of '../../../main.dart';

extension _BudgetsShowbudgethistory on _WispenHomeState {
  Future<void> showBudgetHistory(FinanceBudget budget) async {
    final changes =
        await (db.select(db.financeBudgetHistory)
              ..where((h) => h.budgetId.equals(budget.id))
              ..orderBy([(h) => OrderingTerm.desc(h.changedAt)]))
            .get();
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('${budget.name} history'),
        content: SizedBox(
          width: 340,
          child: changes.isEmpty
              ? Text('No budget changes recorded yet.')
              : ListView(
                  shrinkWrap: true,
                  children: changes.map((change) {
                    final old =
                        jsonDecode(change.snapshot) as Map<String, dynamic>;
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(change.changeType),
                      subtitle: Text(
                        '${DateFormat('d MMM yyyy, HH:mm').format(change.changedAt)}\n${old['name']} · ${old['amountMinor']} ${old['currency']} · ${old['period']}',
                      ),
                      isThreeLine: true,
                    );
                  }).toList(),
                ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Close')),
        ],
      ),
    );
  }
}
