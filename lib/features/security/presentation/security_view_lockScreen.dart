part of '../../../main.dart';

extension _SecurityLockscreen on _WispenHomeState {
  Widget lockScreen() => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(26),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: forest,
              borderRadius: BorderRadius.circular(19),
            ),
            child: Center(
              child: Text(
                'w',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onPrimary,
                  fontSize: 38,
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Welcome back',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: ink,
            ),
          ),
          SizedBox(height: 5),
          Text(
            'Enter your passcode to open Wispen.',
            style: TextStyle(color: muted, fontSize: 12),
          ),
          SizedBox(height: 22),
          SizedBox(
            width: 220,
            child: TextField(
              controller: unlockController,
              obscureText: true,
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(6),
              ],
              decoration: InputDecoration(labelText: 'Passcode'),
            ),
          ),
          SizedBox(height: 14),
          FilledButton(
            onPressed: unlockWithPin,
            style: FilledButton.styleFrom(backgroundColor: forest),
            child: Text('Unlock'),
          ),
          TextButton.icon(
            onPressed: unlockWithBiometrics,
            icon: Icon(Icons.fingerprint),
            label: Text('Use biometrics'),
          ),
          TextButton(
            onPressed: () => restoreBackup(recoverForgottenPin: true),
            child: Text('Forgot PIN? Restore an encrypted backup'),
          ),
        ],
      ),
    ),
  );
}
