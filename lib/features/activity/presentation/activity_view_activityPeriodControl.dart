part of '../../../main.dart';

extension _ActivityActivityperiodcontrol on _WispenHomeState {
  Widget _activityPeriodControl() => PopupMenuButton<String>(
    tooltip: 'Choose period',
    initialValue: activityPeriod,
    onSelected: _selectActivityPeriod,
    itemBuilder: (_) => [
      for (final period in [
        'Today',
        'Yesterday',
        'This week',
        'Last week',
        'This month',
        'Last month',
        'This quarter',
        'This year',
        'Custom period',
      ])
        PopupMenuItem(value: period, child: Text(period)),
    ],
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          Icon(Icons.calendar_month_outlined, size: 17),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              activityPeriod,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ),
          Icon(Icons.expand_more_rounded, size: 18),
        ],
      ),
    ),
  );
}
