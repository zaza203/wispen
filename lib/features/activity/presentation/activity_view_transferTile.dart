part of '../../../main.dart';

extension _ActivityTransfertile on _WispenHomeState {
  Widget _transferTile(FinanceTransfer transfer) => Container(
    margin: const EdgeInsets.only(bottom: 7),
    padding: const EdgeInsets.all(13),
    decoration: box(),
    child: Row(
      children: [
        Icon(Icons.swap_horiz_rounded, color: forest),
        SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${transfer.fromAccount} → ${transfer.toAccount}',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 3),
              Text(
                '${DateFormat('d MMM').format(transfer.transferDate)}${transfer.note == null ? '' : ' · ${transfer.note}'}',
                style: TextStyle(color: muted, fontSize: 10),
              ),
            ],
          ),
        ),
        Text(
          '−${money(transfer.amountMinor, transfer.currency)}',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w800,
            color: ink,
          ),
        ),
      ],
    ),
  );
}
