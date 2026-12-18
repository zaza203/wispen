part of '../../../main.dart';

extension _DashboardTransactiontile on _WispenHomeState {
  Widget transactionTile(
    FinanceTransaction t, {
    bool divider = true,
  }) => InkWell(
    onTap: () => transactionDetails(t),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
      decoration: BoxDecoration(
        border: divider
            ? Border(bottom: BorderSide(color: Color(0xFFF0F2EF)))
            : null,
      ),
      child: Row(
        children: [
          categoryIcon(t.category),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.description,
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 3),
                Text(
                  '${t.category} · ${DateFormat('d MMM').format(t.transactionDate)}',
                  style: TextStyle(color: muted, fontSize: 10),
                ),
              ],
            ),
          ),
          Text(
            '${t.kind == 'income' ? '+' : '−'}${money(t.amountMinor, t.currency)}',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: t.kind == 'income' ? leaf : ink,
            ),
          ),
          SizedBox(width: 3),
        ],
      ),
    ),
  );
}
