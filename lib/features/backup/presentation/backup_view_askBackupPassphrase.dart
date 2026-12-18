part of '../../../main.dart';

extension _BackupAskbackuppassphrase on _WispenHomeState {
  Future<String?> _askBackupPassphrase({required bool creating}) async {
    var passphrase = '';
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(creating ? 'Encrypt backup' : 'Unlock backup'),
        content: TextField(
          obscureText: true,
          onChanged: (value) => passphrase = value,
          autofocus: true,
          decoration: InputDecoration(
            labelText: creating
                ? 'Choose a strong passphrase'
                : 'Backup passphrase',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (passphrase.length >= 10) {
                Navigator.pop(ctx, passphrase);
              }
            },
            child: Text('Continue'),
          ),
        ],
      ),
    );
    return result;
  }
}
