part of '../../../main.dart';

extension _SecurityConfigurelock on _WispenHomeState {
  Future<void> configureLock() async {
    final existing = await secureStorage.read(key: 'wispen_pin_hash');
    if (existing == null) {
      await setPin();
      return;
    }
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('App lock'),
        content: Text('Wispen asks for your passcode when you reopen the app.'),
        actions: [
          TextButton(
            onPressed: () async {
              await secureStorage.delete(key: 'wispen_pin_hash');
              await secureStorage.delete(key: 'wispen_pin_salt');
              await _savePreference('lock_enabled', 'false');
              if (mounted) setState(() => lockEnabled = false);
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: Text('Turn off'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              setPin();
            },
            child: Text('Change passcode'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx),
            style: FilledButton.styleFrom(backgroundColor: forest),
            child: Text('Done'),
          ),
        ],
      ),
    );
  }
}
