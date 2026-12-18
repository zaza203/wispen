part of '../../../main.dart';

extension _SecurityUnlockwithpin on _WispenHomeState {
  Future<void> unlockWithPin() async {
    final encodedSalt = await secureStorage.read(key: 'wispen_pin_salt');
    final expected = await secureStorage.read(key: 'wispen_pin_hash');
    if (encodedSalt == null || expected == null) return;
    final actual = await _hashPin(
      unlockController.text,
      base64Decode(encodedSalt),
    );
    if (!mounted) return;
    if (actual == expected) {
      unlockController.clear();
      setState(() => isLocked = false);
    } else {
      unlockController.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('That passcode did not match.')),
      );
    }
  }
}
