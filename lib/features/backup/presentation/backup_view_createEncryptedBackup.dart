part of '../../../main.dart';

extension _BackupCreateencryptedbackup on _WispenHomeState {
  Future<Uint8List> _createEncryptedBackup(String passphrase) async {
    final payload = <String, Object?>{};
    for (final table in _backupTables) {
      final rows = await db.customSelect('SELECT * FROM "$table"').get();
      payload[table] = rows.map((row) => row.data).toList();
    }
    final salt = List<int>.generate(16, (_) => Random.secure().nextInt(256));
    final nonce = List<int>.generate(12, (_) => Random.secure().nextInt(256));
    final key = await Pbkdf2(
      macAlgorithm: Hmac.sha256(),
      iterations: 310000,
      bits: 256,
    ).deriveKey(secretKey: SecretKey(utf8.encode(passphrase)), nonce: salt);
    final box = await AesGcm.with256bits().encrypt(
      utf8.encode(
        jsonEncode({
          'application': 'wispen',
          'schema_version': 1,
          'created_at': DateTime.now().toUtc().toIso8601String(),
          'tables': payload,
        }),
      ),
      secretKey: key,
      nonce: nonce,
    );
    return Uint8List.fromList(
      utf8.encode(
        jsonEncode({
          'format': 'wispen-encrypted-backup',
          'version': 1,
          'kdf': 'PBKDF2-HMAC-SHA256',
          'iterations': 310000,
          'cipher': 'AES-256-GCM',
          'salt': base64Encode(salt),
          'nonce': base64Encode(nonce),
          'mac': base64Encode(box.mac.bytes),
          'ciphertext': base64Encode(box.cipherText),
        }),
      ),
    );
  }
}
