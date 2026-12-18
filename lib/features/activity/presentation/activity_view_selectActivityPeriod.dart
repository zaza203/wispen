part of '../../../main.dart';

extension _ActivitySelectactivityperiod on _WispenHomeState {
  Future<void> _selectActivityPeriod(String value) async {
    if (value == 'Custom period') {
      final range = await _pickCustomRange(customActivityRange);
      if (range == null) return;
      setState(() {
        activityPeriod = value;
        customActivityRange = range;
      });
    } else {
      setState(() => activityPeriod = value);
    }
  }
}
