part of '../../../main.dart';

extension _DashboardUpcomingrecurringwidget on _WispenHomeState {
  Widget upcomingRecurringWidget() => StreamBuilder<List<FinanceRecurringRule>>(
    stream:
        (db.select(db.financeRecurringRules)
              ..where((r) => r.active.equals(true) & r.kind.equals('expense'))
              ..orderBy([(r) => OrderingTerm.asc(r.nextDate)]))
            .watch(),
    builder: (context, snapshot) {
      final now = DateTime.now();
      final horizon = now.add(const Duration(days: 30));
      final items = (snapshot.data ?? [])
          .where(
            (rule) =>
                !rule.nextDate.isBefore(now) && !rule.nextDate.isAfter(horizon),
          )
          .take(3)
          .toList();
      if (items.isEmpty) {
        return Container(
          padding: const EdgeInsets.all(15),
          decoration: box(),
          child: emptyInline('No recurring expenses due in the next 30 days.'),
        );
      }
      return Container(
        decoration: box(),
        child: Column(
          children: [
            for (var i = 0; i < items.length; i++)
              ListTile(
                dense: true,
                leading: categoryIcon(items[i].category),
                title: Text(
                  items[i].description,
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                ),
                subtitle: Text(
                  'Expected ${DateFormat('d MMM').format(items[i].nextDate)} · ${items[i].account}',
                  style: TextStyle(fontSize: 10, color: muted),
                ),
                trailing: Text(
                  money(items[i].amountMinor, items[i].currency),
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
                ),
                onTap: showRecurringRules,
                shape: i == items.length - 1
                    ? null
                    : Border(bottom: BorderSide(color: Color(0xFFF0F2EF))),
              ),
          ],
        ),
      );
    },
  );
}
