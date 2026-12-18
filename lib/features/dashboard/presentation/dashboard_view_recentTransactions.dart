part of '../../../main.dart';

extension _DashboardRecenttransactions on _WispenHomeState {
  Widget recentTransactions(List<FinanceTransaction> tx) => Container(
    decoration: box(),
    child: tx.isEmpty
        ? Padding(
            padding: const EdgeInsets.all(18),
            child: emptyInline(
              'Your activity will appear here after your first entry.',
            ),
          )
        : Column(
            children: [
              for (var i = 0; i < tx.length; i++)
                transactionTile(tx[i], divider: i < tx.length - 1),
            ],
          ),
  );
}
