part of '../../../main.dart';

extension _ActivityPageheader on _WispenHomeState {
  Widget pageHeader(String title, String _subtitle) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
    child: Align(
      alignment: AlignmentDirectional.centerStart,
      child: Text(
        title,
        textAlign: TextAlign.start,
        style: TextStyle(
          fontSize: 25,
          fontWeight: FontWeight.w800,
          color: ink,
          letterSpacing: -.5,
        ),
      ),
    ),
  );
}
