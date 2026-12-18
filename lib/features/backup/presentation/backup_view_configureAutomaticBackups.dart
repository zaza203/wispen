part of '../../../main.dart';

extension _BackupConfigureautomaticbackups on _WispenHomeState {
  Future<void> configureAutomaticBackups(bool enabled) async {
    if (!enabled) {
      final confirm = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text('Disable automatic backups?'),
          content: Text(
            'Wispen will stop creating weekly local backups and remove the saved backup passphrase. Existing backup files will remain.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text('Keep enabled'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text('Disable'),
            ),
          ],
        ),
      );
      if (confirm != true) return;
      await secureStorage.delete(key: 'wispen_auto_backup_passphrase');
      await _savePreference('auto_backup_enabled', 'false');
      if (mounted) setState(() => autoBackupEnabled = false);
      return;
    }

    final passphrase = await _askBackupPassphrase(creating: true);
    if (passphrase == null) return;
    await secureStorage.write(
      key: 'wispen_auto_backup_passphrase',
      value: passphrase,
    );
    await _savePreference('auto_backup_enabled', 'true');
    if (mounted) setState(() => autoBackupEnabled = true);
    await _runScheduledLocalBackup(force: true);
  }
}
