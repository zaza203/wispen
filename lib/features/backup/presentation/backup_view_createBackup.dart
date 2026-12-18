part of '../../../main.dart';

extension _BackupCreatebackup on _WispenHomeState {
  Future<void> createBackup() async {
    final passphrase = await _askBackupPassphrase(creating: true);
    if (passphrase == null) return;
    final file = await _writeLocalBackup(passphrase);
    if (!mounted) return;
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path)],
        subject: 'Encrypted Wispen backup',
      ),
    );
  }
}
