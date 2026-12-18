part of '../../../main.dart';

extension _ReportsExportcsv on _WispenHomeState {
  Future<void> exportCsv({bool activityFilters = false}) async {
    final rows = await _exportableTransactions(
      activityFilters: activityFilters,
    );
    if (!mounted) return;
    if (rows == null) return;
    final data = <List<Object?>>[
      [
        'Date',
        'Type',
        'Description',
        'Source',
        'Category',
        'Account',
        'Amount minor units',
        'Currency',
        'Payment method',
      ],
      ...rows.map(
        (t) => <Object?>[
          DateFormat('yyyy-MM-dd').format(t.transactionDate),
          t.kind,
          t.description,
          t.source ?? '',
          t.category,
          t.account,
          t.amountMinor,
          t.currency,
          t.paymentMethod,
        ],
      ),
    ];
    final csv = Csv().encode(data);
    final directory = await getTemporaryDirectory();
    final file = File(
      '${directory.path}/wispen-transactions-${DateFormat('yyyyMMdd-HHmm').format(DateTime.now())}.csv',
    );
    await file.writeAsString(csv, flush: true);
    if (!mounted) return;
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path)],
        subject: 'Wispen transaction export',
      ),
    );
  }
}
