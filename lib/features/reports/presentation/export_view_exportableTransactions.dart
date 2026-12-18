part of '../../../main.dart';

extension _ReportsExportabletransactions on _WispenHomeState {
  Future<List<FinanceTransaction>?> _exportableTransactions({
    bool activityFilters = false,
  }) async {
    var rows =
        await (db.select(db.financeTransactions)
              ..where((t) => t.deleted.equals(false))
              ..orderBy([(t) => OrderingTerm.desc(t.transactionDate)]))
            .get();
    if (activityFilters) {
      final bounds = _periodBounds(
        DateTime.now(),
        period: activityPeriod,
        customRange: customActivityRange,
      );
      rows = rows.where((item) {
        final typeMatches =
            activityFilter == 'All' ||
            (activityFilter == 'Income' && item.kind == 'income') ||
            (activityFilter == 'Expenses' && item.kind == 'expense');
        final queryMatches =
            activityQuery.isEmpty ||
            item.description.toLowerCase().contains(activityQuery) ||
            (item.source ?? '').toLowerCase().contains(activityQuery) ||
            item.category.toLowerCase().contains(activityQuery) ||
            item.account.toLowerCase().contains(activityQuery);
        final methodMatches =
            activityPaymentMethod == 'All methods' ||
            item.paymentMethod == activityPaymentMethod;
        final categoryMatches =
            activityCategory == 'All categories' ||
            item.category == activityCategory;
        return typeMatches &&
            queryMatches &&
            methodMatches &&
            categoryMatches &&
            !item.transactionDate.isBefore(bounds.$1) &&
            item.transactionDate.isBefore(bounds.$2);
      }).toList();
    }
    if (rows.isEmpty && mounted) {
      info(
        'Nothing to export',
        'Add transactions before exporting your history.',
      );
    }
    return rows.isEmpty ? null : rows;
  }
}
