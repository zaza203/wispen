part of '../../../main.dart';

extension _ActivityTransactionactivity on _WispenHomeState {
  Widget _transactionActivity() => StreamBuilder<List<FinanceTransaction>>(
    stream:
        (db.select(db.financeTransactions)
              ..where((t) => t.deleted.equals(false))
              ..orderBy([(t) => OrderingTerm.desc(t.transactionDate)]))
            .watch(),
    builder: (context, snapshot) {
      final bounds = _periodBounds(
        DateTime.now(),
        period: activityPeriod,
        customRange: customActivityRange,
      );
      final query = activityQuery;
      final transactions = (snapshot.data ?? <FinanceTransaction>[]).where((
        item,
      ) {
        final typeMatches =
            activityFilter == 'All' ||
            (activityFilter == 'Income' && item.kind == 'income') ||
            (activityFilter == 'Expenses' && item.kind == 'expense');
        final textMatches =
            query.isEmpty ||
            item.description.toLowerCase().contains(query) ||
            (item.source ?? '').toLowerCase().contains(query) ||
            item.category.toLowerCase().contains(query) ||
            item.account.toLowerCase().contains(query);
        return typeMatches &&
            textMatches &&
            (activityPaymentMethod == 'All methods' ||
                item.paymentMethod == activityPaymentMethod) &&
            (activityCategory == 'All categories' ||
                item.category == activityCategory) &&
            !item.transactionDate.isBefore(bounds.$1) &&
            item.transactionDate.isBefore(bounds.$2);
      }).toList();
      if (transactions.isEmpty) {
        return emptyState(
          'No transactions in this period',
          'Try a different filter or add your first income or expense.',
        );
      }
      return ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
        children: [
          for (final transaction in transactions)
            Container(
              margin: const EdgeInsets.only(bottom: 7),
              decoration: box(),
              child: transactionTile(transaction, divider: false),
            ),
        ],
      );
    },
  );
}
