part of '../../../main.dart';

extension _TransactionsTransactiondetails on _WispenHomeState {
  void transactionDetails(FinanceTransaction t) {
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              t.kind == 'income' ? 'Income' : 'Expense',
              style: TextStyle(color: muted, fontSize: 12),
            ),
            SizedBox(height: 4),
            Text(
              money(t.amountMinor, t.currency),
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w800,
                color: ink,
              ),
            ),
            SizedBox(height: 15),
            Text(
              t.description,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            SizedBox(height: 6),
            Text(
              '${t.category}  ·  ${t.account}  ·  ${DateFormat('d MMM yyyy').format(t.transactionDate)}',
              style: TextStyle(color: muted, fontSize: 11),
            ),
            if ((t.source ?? '').isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 7),
                child: Text(
                  'Source: ${t.source}',
                  style: TextStyle(color: muted, fontSize: 11),
                ),
              ),
            if ((t.notes ?? '').isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 9),
                child: Text(t.notes!, style: TextStyle(fontSize: 12)),
              ),
            if (t.attachment != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: OutlinedButton.icon(
                  onPressed: () => SharePlus.instance.share(
                    ShareParams(
                      files: [
                        XFile.fromData(
                          t.attachment!,
                          name: t.attachmentName ?? 'wispen-attachment',
                        ),
                      ],
                      subject: 'Wispen transaction attachment',
                    ),
                  ),
                  icon: Icon(Icons.attach_file_rounded),
                  label: Text(
                    'Open ${t.attachmentName ?? 'attachment'}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pop(ctx);
                      WidgetsBinding.instance.addPostFrameCallback(
                        (_) => showTransaction(existing: t),
                      );
                    },
                    icon: Icon(Icons.edit_outlined),
                    label: Text('Edit'),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      await (db.update(
                        db.financeTransactions,
                      )..where((e) => e.id.equals(t.id))).write(
                        FinanceTransactionsCompanion(
                          deleted: const Value(true),
                          updatedAt: Value(DateTime.now()),
                        ),
                      );
                      if (ctx.mounted) Navigator.pop(ctx);
                    },
                    icon: Icon(Icons.delete_outline, color: coral),
                    label: Text('Delete', style: TextStyle(color: coral)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
