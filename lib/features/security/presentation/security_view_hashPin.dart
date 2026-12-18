part of '../../../main.dart';

extension _SecurityHashpin on _WispenHomeState {
  Future<String> _hashPin(String pin, List<int> salt) async {
    final algorithm = Pbkdf2(
      macAlgorithm: Hmac.sha256(),
      iterations: 120000,
      bits: 256,
    );
    final derived = await algorithm.deriveKey(
      secretKey: SecretKey(utf8.encode(pin)),
      nonce: salt,
    );
    return base64Encode(await derived.extractBytes());
  }
}
