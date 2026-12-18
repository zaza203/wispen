part of '../../../main.dart';

extension _RecurringDeleterecurringrule on _WispenHomeState {
  Future<void> deleteRecurringRule(FinanceRecurringRule rule) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Delete schedule?'),
        content: Text(
          'This removes the schedule. Previously confirmed transactions remain.',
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
    if (confirm == true) {
      await (db.delete(
        db.financeRecurringRules,
      )..where((r) => r.id.equals(rule.id))).go();
    }
  }
}
