part of '../../../main.dart';

extension _BackupShowlocalbackups on _WispenHomeState {
  Future<void> showLocalBackups() async {
    final directory = await getApplicationSupportDirectory();
    final files = await directory
        .list()
        .where(
          (entity) =>
              entity is File &&
              entity.path.split('/').last.startsWith('wispen-backup-') &&
              entity.path.endsWith('.wispbak'),
        )
        .cast<File>()
        .toList();
    files.sort((a, b) => b.path.compareTo(a.path));
    if (!mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: SizedBox(
          height: MediaQuery.of(ctx).size.height * .72,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Local backups',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(ctx),
                      icon: Icon(Icons.close),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: files.isEmpty
                    ? emptyState(
                        'No local backups',
                        'Create an encrypted backup to keep a copy on this device or save it elsewhere.',
                        action: (
                          'Create backup',
                          () {
                            Navigator.pop(ctx);
                            createBackup();
                          },
                        ),
                      )
                    : ListView.builder(
                        itemCount: files.length,
                        itemBuilder: (context, index) {
                          final file = files[index];
                          final filename = file.path.split('/').last;
                          final stamp = RegExp(
                            r'wispen-backup-(\d{8}-\d{4})',
                          ).firstMatch(filename)?.group(1);
                          DateTime? created;
                          if (stamp != null) {
                            try {
                              created = DateFormat(
                                'yyyyMMdd-HHmm',
                              ).parse(stamp);
                            } catch (_) {}
                          }
                          return ListTile(
                            leading: Icon(Icons.lock_outline, color: leaf),
                            title: Text(
                              created == null
                                  ? filename
                                  : DateFormat(
                                      'd MMM yyyy, HH:mm',
                                    ).format(created),
                            ),
                            subtitle: Text(
                              '${(file.lengthSync() / 1024).toStringAsFixed(0)} KB · encrypted backup',
                            ),
                            trailing: PopupMenuButton<String>(
                              onSelected: (action) async {
                                if (action == 'share') {
                                  await SharePlus.instance.share(
                                    ShareParams(
                                      files: [XFile(file.path)],
                                      subject: 'Encrypted Wispen backup',
                                    ),
                                  );
                                } else if (action == 'restore') {
                                  Navigator.pop(ctx);
                                  restoreBackup(backupFile: file);
                                } else if (action == 'delete') {
                                  final confirmed = await showDialog<bool>(
                                    context: context,
                                    builder: (dialogContext) => AlertDialog(
                                      title: Text('Delete this backup?'),
                                      content: Text(
                                        'This removes the selected local file. It cannot be restored from Wispen afterward.',
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () => Navigator.pop(
                                            dialogContext,
                                            false,
                                          ),
                                          child: Text('Cancel'),
                                        ),
                                        FilledButton(
                                          onPressed: () => Navigator.pop(
                                            dialogContext,
                                            true,
                                          ),
                                          child: Text('Delete'),
                                        ),
                                      ],
                                    ),
                                  );
                                  if (confirmed == true) {
                                    await file.delete();
                                    if (ctx.mounted) {
                                      Navigator.pop(ctx);
                                      showLocalBackups();
                                    }
                                  }
                                }
                              },
                              itemBuilder: (_) => const [
                                PopupMenuItem(
                                  value: 'restore',
                                  child: Text('Restore this backup'),
                                ),
                                PopupMenuItem(
                                  value: 'share',
                                  child: Text('Save or share'),
                                ),
                                PopupMenuItem(
                                  value: 'delete',
                                  child: Text('Delete'),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
