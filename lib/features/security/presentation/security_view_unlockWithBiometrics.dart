part of '../../../main.dart';

extension _SecurityUnlockwithbiometrics on _WispenHomeState {
  Future<void> unlockWithBiometrics() async {
    try {
      final success = await LocalAuthentication().authenticate(
        localizedReason: 'Unlock Wispen',
        biometricOnly: false,
        persistAcrossBackgrounding: true,
      );
      if (success && mounted) setState(() => isLocked = false);
    } on PlatformException {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Biometric unlock is not available on this device.'),
          ),
        );
      }
    }
  }
}
