part of '../../../main.dart';

extension _BackupWritelocalbackup on _WispenHomeState {
  Future<File> _writeLocalBackup(String passphrase) async {
    final bytes = await _createEncryptedBackup(passphrase);
    final directory = await getApplicationSupportDirectory();
    final file = File(
      '${directory.path}/wispen-backup-${DateFormat('yyyyMMdd-HHmm').format(DateTime.now())}.wispbak',
    );
    await file.writeAsBytes(bytes, flush: true);
    return file;
  }
}
