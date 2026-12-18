part of '../../../main.dart';

extension _BackupRunscheduledlocalbackup on _WispenHomeState {
  Future<void> _runScheduledLocalBackup({bool force = false}) async {
    if (!autoBackupEnabled) return;
    final passphrase = await secureStorage.read(
      key: 'wispen_auto_backup_passphrase',
    );
    if (passphrase == null) return;
    final last =
        await (db.select(db.appPreferences)
              ..where((p) => p.key.equals('auto_backup_last_created_at')))
            .getSingleOrNull();
    if (!force && last != null) {
      final lastDate = DateTime.tryParse(last.value);
      if (lastDate != null &&
          DateTime.now().difference(lastDate) < const Duration(days: 7)) {
        return;
      }
    }
    try {
      await _writeLocalBackup(passphrase);
      await _savePreference(
        'auto_backup_last_created_at',
        DateTime.now().toIso8601String(),
      );
    } catch (_) {
      // The next app launch will retry; local records remain unchanged.
    }
  }
}
