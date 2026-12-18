part of '../../../main.dart';

extension _SettingsEmptystate on _WispenHomeState {
  Widget emptyState(
    String title,
    String body, {
    (String, VoidCallback)? action,
  }) => Center(
    child: Padding(
      padding: const EdgeInsets.all(30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: Color(0xFFEAF3EC),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.savings_outlined, color: forest, size: 26),
          ),
          SizedBox(height: 16),
          Text(
            title,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: ink,
            ),
          ),
          SizedBox(height: 6),
          Text(
            body,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: muted, height: 1.45),
          ),
          if (action != null) ...[
            SizedBox(height: 16),
            FilledButton(
              onPressed: action.$2,
              style: FilledButton.styleFrom(backgroundColor: forest),
              child: Text(action.$1),
            ),
          ],
        ],
      ),
    ),
  );
}
