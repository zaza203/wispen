part of '../../../main.dart';

extension _SettingsShowprofile on _WispenHomeState {
  void showProfile() {
    final controller = TextEditingController(text: profileName);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Your profile'),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(labelText: 'Display name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              setState(
                () => profileName = controller.text.trim().isEmpty
                    ? 'Your money'
                    : controller.text.trim(),
              );
              await _savePreference('profile_name', profileName);
              if (!ctx.mounted) return;
              Navigator.pop(ctx);
            },
            style: FilledButton.styleFrom(backgroundColor: forest),
            child: Text('Save'),
          ),
        ],
      ),
    );
  }
}
