part of '../../../main.dart';

extension _ReportsExportpdf on _WispenHomeState {
  Future<void> exportPdf({bool activityFilters = false}) async {
    final rows = await _exportableTransactions(
      activityFilters: activityFilters,
    );
    if (rows == null) return;
    final document = pw.Document();
    document.addPage(
      pw.MultiPage(
        build: (_) => [
          pw.Text(
            'wispen · Transaction report',
            style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 8),
          pw.Text(
            'Generated ${DateFormat('d MMM yyyy, HH:mm').format(DateTime.now())} · ${rows.length} transactions',
          ),
          pw.SizedBox(height: 18),
          pw.TableHelper.fromTextArray(
            headers: const [
              'Date',
              'Type',
              'Description',
              'Source',
              'Category',
              'Amount',
            ],
            data: rows
                .map(
                  (t) => [
                    DateFormat('yyyy-MM-dd').format(t.transactionDate),
                    t.kind,
                    t.description,
                    t.source ?? '',
                    t.category,
                    '${minorUnitsInput(t.amountMinor, t.currency)} ${t.currency}',
                  ],
                )
                .toList(),
            headerStyle: pw.TextStyle(
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.white,
            ),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.green800),
            cellStyle: const pw.TextStyle(fontSize: 8),
            cellAlignment: pw.Alignment.centerLeft,
          ),
        ],
      ),
    );
    final file = File(
      '${(await getTemporaryDirectory()).path}/wispen-report-${DateFormat('yyyyMMdd-HHmm').format(DateTime.now())}.pdf',
    );
    await file.writeAsBytes(await document.save(), flush: true);
    if (mounted) {
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          subject: 'Wispen PDF transaction report',
        ),
      );
    }
  }
}
