part of '../../../main.dart';

extension _ReportsInfo on _WispenHomeState {
  void info(String title, String text) => showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: Text(text),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Close')),
      ],
    ),
  );
}
