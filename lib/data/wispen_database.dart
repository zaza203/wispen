import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'wispen_database.g.dart';

class FinanceTransactions extends Table {
  TextColumn get id => text()();
  TextColumn get kind => text()();
  TextColumn get description => text()();
  TextColumn get source => text().nullable()();
  TextColumn get category => text()();
  TextColumn get account => text()();
  TextColumn get currency => text().withDefault(const Constant('XAF'))();
  IntColumn get amountMinor => integer()();
  DateTimeColumn get transactionDate => dateTime()();
  TextColumn get paymentMethod => text().withDefault(const Constant('Cash'))();
  TextColumn get notes => text().nullable()();
  TextColumn get budgetId => text().nullable()();
  BlobColumn get attachment => blob().nullable()();
  TextColumn get attachmentName => text().nullable()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  @override
  Set<Column> get primaryKey => {id};
}

class FinanceBudgets extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get category => text()();
  TextColumn get currency => text().withDefault(const Constant('XAF'))();
  IntColumn get amountMinor => integer()();
  TextColumn get period => text()();
  IntColumn get alertPercent => integer().withDefault(const Constant(80))();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  TextColumn get status => text().withDefault(const Constant('active'))();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime().nullable()();
  TextColumn get description => text().nullable()();
  BoolColumn get rollover => boolean().withDefault(const Constant(false))();
  IntColumn get rolloverCapMinor => integer().nullable()();
  TextColumn get periodAnchorRule =>
      text().withDefault(const Constant('anchored'))();
  TextColumn get alertThresholds =>
      text().withDefault(const Constant('[80]'))();
  @override
  Set<Column> get primaryKey => {id};
}

class FinanceGoals extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get currency => text().withDefault(const Constant('XAF'))();
  IntColumn get targetMinor => integer()();
  IntColumn get savedMinor => integer().withDefault(const Constant(0))();
  DateTimeColumn get targetDate => dateTime().nullable()();
  TextColumn get priority => text().withDefault(const Constant('Normal'))();
  TextColumn get notes => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

class FinanceGoalContributions extends Table {
  TextColumn get id => text()();
  TextColumn get goalId => text()();
  IntColumn get amountMinor => integer()();
  DateTimeColumn get contributionDate => dateTime()();
  TextColumn get notes => text().nullable()();
  TextColumn get method => text().withDefault(const Constant('allocation'))();
  TextColumn get transferId => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

class FinanceBudgetHistory extends Table {
  TextColumn get id => text()();
  TextColumn get budgetId => text()();
  DateTimeColumn get changedAt => dateTime()();
  TextColumn get snapshot => text()();
  TextColumn get changeType => text()();
  @override
  Set<Column> get primaryKey => {id};
}

class FinanceAccounts extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get kind => text()();
  TextColumn get currency => text().withDefault(const Constant('XAF'))();
  IntColumn get openingBalanceMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get reconciledBalanceMinor => integer().nullable()();
  DateTimeColumn get reconciledAt => dateTime().nullable()();
  TextColumn get description => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

class FinanceReconciliations extends Table {
  TextColumn get id => text()();
  TextColumn get accountId => text()();
  IntColumn get ledgerBalanceMinor => integer()();
  IntColumn get statementBalanceMinor => integer()();
  IntColumn get differenceMinor => integer()();
  TextColumn get reason => text().nullable()();
  DateTimeColumn get reconciledAt => dateTime()();
  @override
  Set<Column> get primaryKey => {id};
}

class AppPreferences extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();
  @override
  Set<Column> get primaryKey => {key};
}

class FinanceTransfers extends Table {
  TextColumn get id => text()();
  TextColumn get fromAccount => text()();
  TextColumn get toAccount => text()();
  TextColumn get currency => text()();
  IntColumn get amountMinor => integer()();
  DateTimeColumn get transferDate => dateTime()();
  TextColumn get note => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

class FinanceCategories extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get type => text()();
  TextColumn get description => text().nullable()();
  IntColumn get colorValue =>
      integer().withDefault(const Constant(0xFF5A9A78))();
  BoolColumn get archived => boolean().withDefault(const Constant(false))();
  TextColumn get iconName => text().withDefault(const Constant('category'))();
  TextColumn get parentName => text().nullable()();
  TextColumn get defaultBudgetId => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

class FinanceBudgetAlertEvents extends Table {
  TextColumn get id => text()();
  TextColumn get budgetId => text()();
  DateTimeColumn get periodStart => dateTime()();
  DateTimeColumn get createdAt => dateTime()();
  @override
  Set<Column> get primaryKey => {id};
}

class FinanceRecurringRules extends Table {
  TextColumn get id => text()();
  TextColumn get kind => text()();
  TextColumn get description => text()();
  TextColumn get category => text()();
  TextColumn get account => text()();
  TextColumn get currency => text()();
  IntColumn get amountMinor => integer()();
  TextColumn get paymentMethod => text()();
  TextColumn get notes => text().nullable()();
  TextColumn get frequency => text()();
  IntColumn get interval => integer().withDefault(const Constant(1))();
  DateTimeColumn get nextDate => dateTime()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    FinanceTransactions,
    FinanceBudgets,
    FinanceGoals,
    FinanceAccounts,
    AppPreferences,
    FinanceTransfers,
    FinanceCategories,
    FinanceBudgetAlertEvents,
    FinanceRecurringRules,
    FinanceGoalContributions,
    FinanceBudgetHistory,
    FinanceReconciliations,
  ],
)
class WispenDatabase extends _$WispenDatabase {
  WispenDatabase(String key)
    : super(
        driftDatabase(
          name: 'wispen_finance',
          native: DriftNativeOptions(
            shareAcrossIsolates: true,
            setup: (database) {
              database.execute("PRAGMA cipher = 'sqlcipher'");
              database.execute('PRAGMA legacy = 4');
              database.execute("PRAGMA key = '$key'");
              if (database.select('PRAGMA cipher;').isEmpty) {
                throw StateError(
                  'Encrypted SQLite is unavailable in this build.',
                );
              }
            },
          ),
        ),
      );
  @override
  int get schemaVersion => 17;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) await m.createTable(financeRecurringRules);
      if (from < 3) {
        await m.addColumn(
          financeAccounts,
          financeAccounts.reconciledBalanceMinor,
        );
        await m.addColumn(financeAccounts, financeAccounts.reconciledAt);
      }
      if (from < 4)
        await m.addColumn(financeAccounts, financeAccounts.description);
      if (from < 5) {
        await m.addColumn(financeGoals, financeGoals.priority);
        await m.addColumn(financeGoals, financeGoals.notes);
      }
      if (from < 6) await m.createTable(financeGoalContributions);
      if (from < 7) {
        await m.addColumn(financeBudgets, financeBudgets.endDate);
        await m.addColumn(financeBudgets, financeBudgets.description);
        await m.addColumn(financeBudgets, financeBudgets.rollover);
        await m.addColumn(financeBudgets, financeBudgets.rolloverCapMinor);
      }
      if (from < 8) await m.createTable(financeBudgetHistory);
      if (from < 9) await m.addColumn(financeBudgets, financeBudgets.status);
      if (from < 10)
        await m.addColumn(financeBudgets, financeBudgets.periodAnchorRule);
      if (from < 11)
        await m.addColumn(financeBudgets, financeBudgets.alertThresholds);
      if (from < 12) {
        await m.addColumn(financeCategories, financeCategories.iconName);
        await m.addColumn(financeCategories, financeCategories.parentName);
        await m.addColumn(financeCategories, financeCategories.defaultBudgetId);
      }
      if (from < 13) {
        await m.addColumn(financeTransactions, financeTransactions.budgetId);
        await m.addColumn(financeTransactions, financeTransactions.attachment);
        await m.addColumn(
          financeTransactions,
          financeTransactions.attachmentName,
        );
      }
      if (from < 14) await m.createTable(financeReconciliations);
      if (from < 15) {
        await m.addColumn(
          financeGoalContributions,
          financeGoalContributions.method,
        );
        await m.addColumn(
          financeGoalContributions,
          financeGoalContributions.transferId,
        );
      }
      // Older builds have shipped with or without the source column at version 16.
      // Inspect the actual table so migration is safe for both database shapes.
      if (from < 17) {
        final columns = await customSelect(
          "PRAGMA table_info('finance_transactions')",
        ).get();
        final hasSource = columns.any((row) => row.data['name'] == 'source');
        if (!hasSource) {
          await m.addColumn(financeTransactions, financeTransactions.source);
        }
      }
    },
  );
}
