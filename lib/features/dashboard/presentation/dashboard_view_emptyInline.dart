part of '../../../main.dart';

extension _DashboardEmptyinline on _WispenHomeState {
  Widget emptyInline(String text) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Text(text, style: TextStyle(color: muted, fontSize: 11)),
  );
}
