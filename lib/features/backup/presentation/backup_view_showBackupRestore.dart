part of '../../../main.dart';

extension _BackupShowbackuprestore on _WispenHomeState {
  Future<void> showBackupRestore() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Encrypted backup',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
              SizedBox(height: 8),
              Text(
                'Your records stay on this device unless you choose to share a backup. Backups are encrypted with a passphrase that Wispen never stores. Keep it safe: it cannot be recovered.',
              ),
              SizedBox(height: 14),
              ListTile(
                leading: Icon(Icons.upload_file_outlined),
                title: Text('Create encrypted backup'),
                onTap: () {
                  Navigator.pop(ctx);
                  createBackup();
                },
              ),
              ListTile(
                leading: Icon(Icons.restore_rounded),
                title: Text('Restore from backup'),
                onTap: () {
                  Navigator.pop(ctx);
                  restoreBackup();
                },
              ),
              SwitchListTile.adaptive(
                value: autoBackupEnabled,
                title: Text('Automatic weekly local backup'),
                subtitle: Text(
                  'Keep an encrypted copy on this device. A passphrase is stored in secure device storage for scheduled backups.',
                ),
                onChanged: (enabled) {
                  Navigator.pop(ctx);
                  configureAutomaticBackups(enabled);
                },
              ),
              ListTile(
                leading: Icon(Icons.folder_outlined),
                title: Text('Manage local backup files'),
                onTap: () {
                  Navigator.pop(ctx);
                  showLocalBackups();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
