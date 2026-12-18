part of '../../../main.dart';

extension _AccountsShowreconciliationhistory on _WispenHomeState {
  Future<void> showReconciliationHistory(FinanceAccount account) async {
    final entries =
        await (db.select(db.financeReconciliations)
              ..where((r) => r.accountId.equals(account.id))
              ..orderBy([(r) => OrderingTerm.desc(r.reconciledAt)]))
            .get();
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('${account.name} reconciliation history'),
        content: SizedBox(
          width: 360,
          child: entries.isEmpty
              ? Text('No reconciliation records yet.')
              : ListView(
                  shrinkWrap: true,
                  children: [
                    for (final entry in entries)
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          '${DateFormat('d MMM yyyy').format(entry.reconciledAt)} · ${money(entry.differenceMinor, account.currency)} adjustment',
                        ),
                        subtitle: Text(
                          'Recorded ${money(entry.ledgerBalanceMinor, account.currency)} · statement ${money(entry.statementBalanceMinor, account.currency)}${entry.reason == null ? '' : '\n${entry.reason}'}',
                        ),
                        isThreeLine: entry.reason != null,
                      ),
                  ],
                ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Close')),
        ],
      ),
    );
  }
}
