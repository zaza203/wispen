part of '../../../main.dart';

extension _ReportsChartcard on _WispenHomeState {
  Widget chartCard(String title, Widget child) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(15),
    decoration: box(),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
        ),
        SizedBox(height: 10),
        child,
      ],
    ),
  );
}
