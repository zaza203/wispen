part of '../../../main.dart';

extension _ActivityTransferactivity on _WispenHomeState {
  Widget _transferActivity() => StreamBuilder<List<FinanceTransfer>>(
    stream: db.select(db.financeTransfers).watch(),
    builder: (context, snapshot) {
      final bounds = _periodBounds(
        DateTime.now(),
        period: activityPeriod,
        customRange: customActivityRange,
      );
      final query = activityQuery;
      final transfers = (snapshot.data ?? <FinanceTransfer>[]).where((
        transfer,
      ) {
        return !transfer.transferDate.isBefore(bounds.$1) &&
            transfer.transferDate.isBefore(bounds.$2) &&
            (query.isEmpty ||
                transfer.fromAccount.toLowerCase().contains(query) ||
                transfer.toAccount.toLowerCase().contains(query) ||
                (transfer.note ?? '').toLowerCase().contains(query));
      }).toList()..sort((a, b) => b.transferDate.compareTo(a.transferDate));
      if (transfers.isEmpty) {
        return emptyState(
          'No transfers in this period',
          'Account transfers will appear here.',
        );
      }
      return ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
        children: [for (final transfer in transfers) _transferTile(transfer)],
      );
    },
  );
}
