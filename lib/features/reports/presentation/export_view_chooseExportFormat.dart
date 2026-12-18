part of '../../../main.dart';

extension _ReportsChooseexportformat on _WispenHomeState {
  Future<void> chooseExportFormat({bool activityFilters = false}) async {
    final format = await showModalBottomSheet<String>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(
                'Export transaction history',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
            ListTile(
              leading: Icon(Icons.table_chart_outlined),
              title: Text('CSV'),
              onTap: () => Navigator.pop(ctx, 'csv'),
            ),
            ListTile(
              leading: Icon(Icons.grid_on_outlined),
              title: Text('Excel workbook (.xlsx)'),
              onTap: () => Navigator.pop(ctx, 'xlsx'),
            ),
            ListTile(
              leading: Icon(Icons.picture_as_pdf_outlined),
              title: Text('PDF report'),
              onTap: () => Navigator.pop(ctx, 'pdf'),
            ),
          ],
        ),
      ),
    );
    if (format == 'csv') await exportCsv(activityFilters: activityFilters);
    if (format == 'xlsx') await exportXlsx(activityFilters: activityFilters);
    if (format == 'pdf') await exportPdf(activityFilters: activityFilters);
  }
}
