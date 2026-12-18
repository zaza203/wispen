part of '../../../main.dart';

extension _ActivityActivityresults on _WispenHomeState {
  Widget _activityResults() => activityFilter == 'Transfers'
      ? _transferActivity()
      : _transactionActivity();
}
