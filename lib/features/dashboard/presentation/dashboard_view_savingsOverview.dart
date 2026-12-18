part of '../../../main.dart';

extension _DashboardSavingsoverview on _WispenHomeState {
  Widget savingsOverview() => StreamBuilder<List<FinanceGoal>>(
    stream: db.select(db.financeGoals).watch(),
    builder: (context, snap) {
      final goals = snap.data ?? [];
      if (goals.isEmpty) {
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: box(),
          child: Row(
            children: [
              Icon(Icons.savings_outlined, color: leaf),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'No savings goals yet',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                ),
              ),
              TextButton(
                onPressed: () => showGoal(),
                child: Text('Create goal'),
              ),
            ],
          ),
        );
      }
      final g = goals.first;
      return Container(
        padding: const EdgeInsets.all(14),
        decoration: box(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.savings_outlined, color: leaf),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    g.name,
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                Text(
                  '${((g.savedMinor / g.targetMinor) * 100).round()}%',
                  style: TextStyle(color: leaf, fontWeight: FontWeight.w800),
                ),
              ],
            ),
            SizedBox(height: 9),
            Text(
              '${money(g.savedMinor, g.currency)} / ${money(g.targetMinor, g.currency)}',
              style: TextStyle(color: muted, fontSize: 11),
            ),
            SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: (g.savedMinor / g.targetMinor).clamp(0, 1),
                minHeight: 7,
                color: leaf,
                backgroundColor: const Color(0xFFEAF0EB),
              ),
            ),
          ],
        ),
      );
    },
  );
}
