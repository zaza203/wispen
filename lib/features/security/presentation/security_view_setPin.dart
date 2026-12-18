part of '../../../main.dart';

extension _SecuritySetpin on _WispenHomeState {
  Future<void> setPin() async {
    final first = TextEditingController(), confirm = TextEditingController();
    final form = GlobalKey<FormState>();
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: Text('Set a passcode'),
        content: Form(
          key: form,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Choose a 4 to 6 digit passcode. Your passcode is never stored as plain text. If you forget it, you will need a backup to recover your data.',
                style: TextStyle(fontSize: 11, color: muted),
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: first,
                obscureText: true,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(6),
                ],
                decoration: InputDecoration(labelText: 'Passcode'),
                validator: (v) =>
                    v == null || v.length < 4 ? 'Use at least 4 digits' : null,
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: confirm,
                obscureText: true,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(6),
                ],
                decoration: InputDecoration(labelText: 'Confirm passcode'),
                validator: (v) =>
                    v != first.text ? 'Passcodes do not match' : null,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              if (!form.currentState!.validate()) return;
              final salt = List<int>.generate(
                16,
                (_) => Random.secure().nextInt(256),
              );
              final digest = await _hashPin(first.text, salt);
              await secureStorage.write(
                key: 'wispen_pin_salt',
                value: base64Encode(salt),
              );
              await secureStorage.write(key: 'wispen_pin_hash', value: digest);
              await _savePreference('lock_enabled', 'true');
              if (mounted) {
                setState(() {
                  lockEnabled = true;
                  isLocked = false;
                });
              }
              if (ctx.mounted) Navigator.pop(ctx);
            },
            style: FilledButton.styleFrom(backgroundColor: forest),
            child: Text('Enable app lock'),
          ),
        ],
      ),
    );
    first.dispose();
    confirm.dispose();
  }
}
