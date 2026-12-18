part of '../../../main.dart';

extension _RecurringNewrecordid on _WispenHomeState {
  String _newRecordId() =>
      '${DateTime.now().microsecondsSinceEpoch}-${Random.secure().nextInt(1 << 32)}';
}
