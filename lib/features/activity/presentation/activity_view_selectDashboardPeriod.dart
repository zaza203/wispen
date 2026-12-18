part of '../../../main.dart';

extension _ActivitySelectdashboardperiod on _WispenHomeState {
  Future<void> _selectDashboardPeriod(String value) async {
    if (value == 'Custom period') {
      final range = await _pickCustomRange(customDashboardRange);
      if (range == null) return;
      setState(() {
        selectedPeriod = value;
        customDashboardRange = range;
      });
    } else {
      setState(() => selectedPeriod = value);
    }
  }
}
