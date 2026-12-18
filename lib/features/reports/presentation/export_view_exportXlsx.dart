part of '../../../main.dart';

extension _ReportsExportxlsx on _WispenHomeState {
  Future<void> exportXlsx({bool activityFilters = false}) async {
    final rows = await _exportableTransactions(
      activityFilters: activityFilters,
    );
    if (rows == null) return;
    final book = xlsx.Excel.createExcel();
    final sheet = book['Transactions'];
    for (final row in <List<String>>[
      [
        'Date',
        'Type',
        'Description',
        'Source',
        'Category',
        'Account',
        'Amount',
        'Currency',
        'Payment method',
      ],
      ...rows.map(
        (t) => [
          DateFormat('yyyy-MM-dd').format(t.transactionDate),
          t.kind,
          t.description,
          t.source ?? '',
          t.category,
          t.account,
          minorUnitsInput(t.amountMinor, t.currency),
          t.currency,
          t.paymentMethod,
        ],
      ),
    ]) {
      sheet.appendRow(
        row.map<xlsx.CellValue?>((value) => xlsx.TextCellValue(value)).toList(),
      );
    }
    final bytes = book.save();
    if (bytes == null) {
      if (mounted) {
        info('Export failed', 'Wispen could not create the Excel file.');
      }
      return;
    }
    final file = File(
      '${(await getTemporaryDirectory()).path}/wispen-transactions-${DateFormat('yyyyMMdd-HHmm').format(DateTime.now())}.xlsx',
    );
    await file.writeAsBytes(bytes, flush: true);
    if (mounted) {
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          subject: 'Wispen Excel transaction export',
        ),
      );
    }
  }
}
