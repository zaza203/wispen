part of '../../../main.dart';

extension _DashboardBalancecard on _WispenHomeState {
  Widget balanceCard(int amount) => Container(
    padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [forest, leaf],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(18),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'TOTAL BALANCE',
              style: TextStyle(
                color: Theme.of(
                  context,
                ).colorScheme.onPrimary.withValues(alpha: .78),
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: .8,
              ),
            ),
            const Spacer(),
            PopupMenuButton<String>(
              initialValue: selectedPeriod,
              onSelected: _selectDashboardPeriod,
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'Today', child: Text('Today')),
                PopupMenuItem(value: 'Yesterday', child: Text('Yesterday')),
                PopupMenuItem(value: 'This week', child: Text('This week')),
                PopupMenuItem(value: 'Last week', child: Text('Last week')),
                PopupMenuItem(value: 'This month', child: Text('This month')),
                PopupMenuItem(value: 'Last month', child: Text('Last month')),
                PopupMenuItem(
                  value: 'This quarter',
                  child: Text('This quarter'),
                ),
                PopupMenuItem(value: 'This year', child: Text('This year')),
                PopupMenuItem(
                  value: 'Custom period',
                  child: Text('Custom period'),
                ),
              ],
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Theme.of(
                    context,
                  ).colorScheme.onPrimary.withValues(alpha: .14),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      selectedPeriod,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onPrimary,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 5),
                    Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: Theme.of(context).colorScheme.onPrimary,
                      size: 14,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 7),
        Text(
          hideBalance ? '••••••••' : money(amount, currency),
          style: TextStyle(
            color: surfaceColor,
            fontSize: 29,
            fontWeight: FontWeight.w800,
            letterSpacing: -.8,
          ),
        ),
        SizedBox(height: 6),
        Row(
          children: [
            Icon(Icons.trending_up_rounded, color: leaf, size: 15),
            SizedBox(width: 4),
            Text(
              amount == 0
                  ? 'Start by adding a transaction'
                  : 'Calculated from your transactions',
              style: TextStyle(
                color: Theme.of(
                  context,
                ).colorScheme.onPrimary.withValues(alpha: .78),
                fontSize: 10,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
