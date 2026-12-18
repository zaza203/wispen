part of '../../../main.dart';

extension _SecurityConfigurelocktiming on _WispenHomeState {
  Future<void> configureLockTiming() async {
    var selected = lockMode;
    final value = await showDialog<String>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text('When should Wispen lock?'),
          content: RadioGroup<String>(
            groupValue: selected,
            onChanged: (value) => setDialogState(() {
              selected = value ?? selected;
            }),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final mode in [
                  'immediately',
                  '30 seconds',
                  '1 minute',
                  '5 minutes',
                  'manual',
                ])
                  RadioListTile<String>(
                    value: mode,
                    title: Text(switch (mode) {
                      'immediately' => 'Immediately when leaving',
                      '30 seconds' => 'After 30 seconds',
                      '1 minute' => 'After one minute',
                      '5 minutes' => 'After five minutes',
                      _ => 'Only when I lock it manually',
                    }),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, selected),
              child: Text('Save'),
            ),
          ],
        ),
      ),
    );
    if (value == null) return;
    setState(() => lockMode = value);
    await _savePreference('lock_mode', value);
  }
}
