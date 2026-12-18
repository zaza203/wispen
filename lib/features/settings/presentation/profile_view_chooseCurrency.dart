part of '../../../main.dart';

extension _SettingsChoosecurrency on _WispenHomeState {
  void chooseCurrency() {
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Preferred currency',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
            ),
            for (final c in ['XAF', 'XOF', 'USD', 'EUR', 'GBP', 'NGN', 'GHS'])
              ListTile(
                title: Text(c),
                subtitle: Text(
                  {
                    'XAF': 'CFA Franc BEAC',
                    'XOF': 'CFA Franc BCEAO',
                    'USD': 'US Dollar',
                    'EUR': 'Euro',
                    'GBP': 'British Pound',
                    'NGN': 'Nigerian Naira',
                    'GHS': 'Ghanaian Cedi',
                  }[c]!,
                ),
                trailing: currency == c
                    ? Icon(Icons.check_circle, color: leaf)
                    : null,
                onTap: () async {
                  setState(() => currency = c);
                  await _savePreference('currency', currency);
                  if (!ctx.mounted) return;
                  Navigator.pop(ctx);
                },
              ),
          ],
        ),
      ),
    );
  }
}
