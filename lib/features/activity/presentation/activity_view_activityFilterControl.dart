part of '../../../main.dart';

extension _ActivityActivityfiltercontrol on _WispenHomeState {
  Widget _activityFilterControl() => PopupMenuButton<String>(
    tooltip: 'Filter transactions',
    onSelected: (value) {
      if (value == 'category') {
        chooseActivityCategory();
      } else {
        setState(() => activityPaymentMethod = value);
      }
    },
    itemBuilder: (_) => [
      const PopupMenuItem(
        value: 'All methods',
        child: Text('All payment methods'),
      ),
      const PopupMenuItem(value: 'Cash', child: Text('Cash')),
      const PopupMenuItem(value: 'Bank', child: Text('Bank')),
      const PopupMenuItem(value: 'Mobile Money', child: Text('Mobile Money')),
      const PopupMenuItem(value: 'Card', child: Text('Card')),
      const PopupMenuDivider(),
      PopupMenuItem(
        value: 'category',
        child: Text(
          activityCategory == 'All categories'
              ? 'Choose category'
              : 'Category: $activityCategory',
        ),
      ),
    ],
    child: Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.tune_rounded,
            size: 18,
            color:
                activityCategory == 'All categories' &&
                    activityPaymentMethod == 'All methods'
                ? muted
                : forest,
          ),
          SizedBox(width: 6),
          Text('Filter', style: TextStyle(fontSize: 12)),
        ],
      ),
    ),
  );
}
