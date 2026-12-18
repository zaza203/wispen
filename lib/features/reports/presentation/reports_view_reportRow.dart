part of '../../../main.dart';

extension _ReportsReportrow on _WispenHomeState {
  Widget reportRow(String title, int amount, Color color) => Padding(
    padding: const EdgeInsets.only(bottom: 9),
    child: Row(
      children: [
        Expanded(
          child: Text(title, style: TextStyle(color: muted, fontSize: 12)),
        ),
        Text(
          money(amount, currency),
          style: TextStyle(
            color: color,
            fontSize: 13,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    ),
  );
}
