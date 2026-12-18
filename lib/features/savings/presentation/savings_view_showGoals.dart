part of '../../../main.dart';

extension _SavingsShowgoals on _WispenHomeState {
  Future<void> showGoals() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: SizedBox(
          height: MediaQuery.of(ctx).size.height * .7,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 10),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Savings goals',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(ctx),
                      icon: Icon(Icons.close),
                    ),
                  ],
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Goal contributions are allocations. Moving money between accounts is a separate transfer.',
                    style: TextStyle(fontSize: 10, color: muted),
                  ),
                ),
                SizedBox(height: 12),
                Expanded(
                  child: StreamBuilder<List<FinanceGoal>>(
                    stream: db.select(db.financeGoals).watch(),
                    builder: (context, snapshot) {
                      final goals = snapshot.data ?? [];
                      if (goals.isEmpty) {
                        return emptyInline(
                          'Set a target and add contributions as you save.',
                        );
                      }
                      return ListView(
                        children: goals
                            .map(
                              (goal) => Container(
                                margin: const EdgeInsets.only(bottom: 9),
                                padding: const EdgeInsets.all(14),
                                decoration: box(),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            goal.name,
                                            style: TextStyle(
                                              fontWeight: FontWeight.w800,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          '${((goal.savedMinor / goal.targetMinor) * 100).round()}%',
                                          style: TextStyle(
                                            color: leaf,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 5),
                                    Text(
                                      '${money(goal.savedMinor, goal.currency)} saved of ${money(goal.targetMinor, goal.currency)}',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: muted,
                                      ),
                                    ),
                                    if (goal.targetDate != null ||
                                        goal.priority != 'Normal' ||
                                        (goal.notes ?? '').isNotEmpty)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 4),
                                        child: Text(
                                          [
                                            if (goal.targetDate != null)
                                              'Target ${DateFormat('d MMM yyyy').format(goal.targetDate!)}',
                                            'Priority: ${goal.priority}',
                                            if ((goal.notes ?? '').isNotEmpty)
                                              goal.notes!,
                                          ].join(' · '),
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: muted,
                                          ),
                                        ),
                                      ),
                                    SizedBox(height: 8),
                                    LinearProgressIndicator(
                                      value:
                                          (goal.savedMinor / goal.targetMinor)
                                              .clamp(0, 1),
                                      minHeight: 6,
                                      color: leaf,
                                      backgroundColor: const Color(0xFFEAF0EB),
                                    ),
                                    FutureBuilder<
                                      List<FinanceGoalContribution>
                                    >(
                                      future:
                                          (db.select(
                                                db.financeGoalContributions,
                                              )..where(
                                                (c) => c.goalId.equals(goal.id),
                                              ))
                                              .get(),
                                      builder: (context, contributions) {
                                        final records =
                                            contributions.data ?? [];
                                        if (records.isEmpty ||
                                            goal.savedMinor >= goal.targetMinor)
                                          return const SizedBox.shrink();
                                        final first = records
                                            .map((r) => r.contributionDate)
                                            .reduce(
                                              (a, b) => a.isBefore(b) ? a : b,
                                            );
                                        final months = max(
                                          1,
                                          (DateTime.now().year - first.year) *
                                                  12 +
                                              DateTime.now().month -
                                              first.month +
                                              1,
                                        );
                                        final monthlyAverage =
                                            records.fold<int>(
                                              0,
                                              (sum, item) =>
                                                  sum + item.amountMinor,
                                            ) ~/
                                            months;
                                        if (monthlyAverage <= 0)
                                          return const SizedBox.shrink();
                                        final remaining =
                                            goal.targetMinor - goal.savedMinor;
                                        final etaMonths =
                                            (remaining / monthlyAverage).ceil();
                                        final eta = DateTime(
                                          DateTime.now().year,
                                          DateTime.now().month + etaMonths,
                                          1,
                                        );
                                        return Padding(
                                          padding: const EdgeInsets.only(
                                            top: 8,
                                          ),
                                          child: Text(
                                            'Average ${money(monthlyAverage, goal.currency)}/month · estimated ${DateFormat('MMM yyyy').format(eta)}',
                                            style: TextStyle(
                                              fontSize: 10,
                                              color: muted,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                    SizedBox(height: 7),
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: TextButton(
                                        onPressed: () => showContribution(goal),
                                        child: Text('Add contribution'),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                            .toList(),
                      );
                    },
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () {
                      Navigator.pop(ctx);
                      showGoal();
                    },
                    style: FilledButton.styleFrom(backgroundColor: forest),
                    icon: Icon(Icons.add),
                    label: Text('Create savings goal'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
