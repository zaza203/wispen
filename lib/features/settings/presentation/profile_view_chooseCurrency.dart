part of '../../../main.dart';

extension _SettingsChoosecurrency on _WispenHomeState {
  Future<void> chooseCurrency() async {
    showCurrencyPicker(
      context: context,
      showFlag: true,
      showCurrencyName: true,
      showCurrencyCode: true,
      favorite: const ['XAF', 'XOF', 'USD', 'EUR'],
      onSelect: (selected) async {
        setState(() => currency = selected.code);
        await _savePreference('currency', currency);
      },
    );
  }
}
