part of '../../../main.dart';

extension _AccountsAccountbalance on _WispenHomeState {
  Future<int> _accountBalance(FinanceAccount account) async {
    final transactions =
        await (db.select(db.financeTransactions)..where(
              (t) =>
                  t.account.equals(account.name) &
                  t.currency.equals(account.currency) &
                  t.deleted.equals(false),
            ))
            .get();
    final transfers = await db.select(db.financeTransfers).get();
    return account.openingBalanceMinor +
        transactions.fold<int>(
          0,
          (sum, t) =>
              sum +
              (t.kind == 'income'
                  ? t.amountMinor
                  : t.kind == 'expense'
                  ? -t.amountMinor
                  : 0),
        ) +
        transfers
            .where(
              (t) =>
                  t.currency == account.currency && t.toAccount == account.name,
            )
            .fold<int>(0, (sum, t) => sum + t.amountMinor) -
        transfers
            .where(
              (t) =>
                  t.currency == account.currency &&
                  t.fromAccount == account.name,
            )
            .fold<int>(0, (sum, t) => sum + t.amountMinor);
  }
}
