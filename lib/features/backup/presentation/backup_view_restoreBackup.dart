part of '../../../main.dart';

extension _BackupRestorebackup on _WispenHomeState {
  Future<void> restoreBackup({
    bool recoverForgottenPin = false,
    File? backupFile,
  }) async {
    if (backupFile == null) {
      final picked = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ['wispbak'],
      );
      if (picked.isEmpty) return;
      final path = picked.first.path;
      if (path == null) return;
      backupFile = File(path);
    }
    final bytes = await backupFile.readAsBytes();
    final passphrase = await _askBackupPassphrase(creating: false);
    if (passphrase == null) return;
    try {
      final envelope = jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
      if (envelope['format'] != 'wispen-encrypted-backup' ||
          envelope['version'] != 1 ||
          envelope['iterations'] != 310000) {
        throw const FormatException('Unsupported backup format');
      }
      final salt = base64Decode(envelope['salt'] as String);
      final nonce = base64Decode(envelope['nonce'] as String);
      final mac = Mac(base64Decode(envelope['mac'] as String));
      final cipherText = base64Decode(envelope['ciphertext'] as String);
      final key = await Pbkdf2(
        macAlgorithm: Hmac.sha256(),
        iterations: 310000,
        bits: 256,
      ).deriveKey(secretKey: SecretKey(utf8.encode(passphrase)), nonce: salt);
      final clear = await AesGcm.with256bits().decrypt(
        SecretBox(cipherText, nonce: nonce, mac: mac),
        secretKey: key,
      );
      final decoded = jsonDecode(utf8.decode(clear)) as Map<String, dynamic>;
      if (decoded['application'] != 'wispen' ||
          decoded['schema_version'] != 1) {
        throw const FormatException('Unsupported Wispen data version');
      }
      final tables = decoded['tables'] as Map<String, dynamic>;
      if (_backupTables.any(
        (name) => name != 'finance_reconciliations' && tables[name] is! List,
      )) {
        throw const FormatException('Backup is missing required data');
      }
      tables.putIfAbsent('finance_reconciliations', () => <Object?>[]);
      for (final table in _backupTables) {
        for (final raw in tables[table] as List) {
          if (raw is! Map ||
              raw.keys.any((key) => key is! String || key.contains('"'))) {
            throw const FormatException('Invalid row in backup');
          }
        }
      }
      if (!mounted) return;
      final proceed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text('Replace local data?'),
          content: Text(
            'Restoring replaces all current Wispen records with the backup. A protected safety copy will be kept on this device first.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text('Restore'),
            ),
          ],
        ),
      );
      if (proceed != true) return;
      final safety = await _createEncryptedBackup(passphrase);
      final support = await getApplicationSupportDirectory();
      await File(
        '${support.path}/wispen-pre-restore-safety.wispbak',
      ).writeAsBytes(safety, flush: true);
      await db.transaction(() async {
        for (final table in _backupTables) {
          await db.customStatement('DELETE FROM "$table"');
        }
        for (final table in _backupTables) {
          for (final raw in tables[table] as List) {
            final row = Map<String, Object?>.from(raw as Map);
            final columns = row.keys.toList();
            if (columns.isEmpty) continue;
            final values = columns.map((column) {
              final value = row[column];
              if (column == 'attachment' && value is List)
                return Uint8List.fromList(List<int>.from(value));
              return value;
            }).toList();
            await db.customStatement(
              'INSERT INTO "$table" (${columns.map((c) => '"$c"').join(',')}) VALUES (${List.filled(columns.length, '?').join(',')})',
              values,
            );
          }
        }
      });
      if (recoverForgottenPin) {
        await secureStorage.delete(key: 'wispen_pin_hash');
        await secureStorage.delete(key: 'wispen_pin_salt');
        await _savePreference('lock_enabled', 'false');
        if (mounted) {
          setState(() {
            lockEnabled = false;
            isLocked = false;
          });
        }
      }
      if (mounted) {
        info('Restore complete', 'Your encrypted backup has been restored.');
      }
    } catch (_) {
      if (mounted) {
        info(
          'Could not restore backup',
          'The passphrase may be incorrect, or this file may be damaged or from an incompatible Wispen version. No records were changed.',
        );
      }
    }
  }
}
