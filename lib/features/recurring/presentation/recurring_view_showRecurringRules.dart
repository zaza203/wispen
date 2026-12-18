part of '../../../main.dart';

extension _RecurringShowrecurringrules on _WispenHomeState {
  Future<void> showRecurringRules() async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (screenContext) => Scaffold(
          backgroundColor: paper,
          appBar: AppBar(title: Text('Recurring transactions')),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: createRecurringRule,
            backgroundColor: forest,
            foregroundColor: Theme.of(context).colorScheme.onPrimary,
            icon: Icon(Icons.add_rounded),
            label: Text('Add schedule'),
          ),
          body: StreamBuilder<List<FinanceRecurringRule>>(
            stream: (db.select(
              db.financeRecurringRules,
            )..orderBy([(r) => OrderingTerm.asc(r.nextDate)])).watch(),
            builder: (context, snapshot) {
              final rules = snapshot.data ?? <FinanceRecurringRule>[];
              if (rules.isEmpty) {
                return emptyState(
                  'No recurring transactions',
                  'Add a schedule for expected income or a regular expense. Wispen will wait for you to confirm each occurrence.',
                );
              }
              return ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
                children: [
                  for (final rule in rules)
                    Container(
                      margin: const EdgeInsets.only(bottom: 9),
                      padding: const EdgeInsets.all(14),
                      decoration: box(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              categoryIcon(rule.category),
                              SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      rule.description,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      '${rule.category} · ${rule.frequency}',
                                      style: TextStyle(
                                        color: muted,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                money(rule.amountMinor, rule.currency),
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Text(
                            '${rule.kind == 'income' ? 'Expected' : 'Next expense'} · ${DateFormat('d MMM yyyy').format(rule.nextDate)} · ${rule.account}',
                            style: TextStyle(color: muted, fontSize: 11),
                          ),
                          SizedBox(height: 8),
                          Wrap(
                            spacing: 4,
                            children: [
                              if (rule.active &&
                                  !rule.nextDate.isAfter(DateTime.now()))
                                TextButton(
                                  onPressed: () =>
                                      confirmRecurringOccurrence(rule),
                                  child: Text('Confirm received / paid'),
                                ),
                              TextButton(
                                onPressed: () => db
                                    .update(db.financeRecurringRules)
                                    .replace(
                                      rule.copyWith(active: !rule.active),
                                    ),
                                child: Text(rule.active ? 'Pause' : 'Resume'),
                              ),
                              TextButton(
                                onPressed: () => deleteRecurringRule(rule),
                                child: Text('Delete'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
