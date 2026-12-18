part of '../../../main.dart';

extension _SettingsSettingsrow on _WispenHomeState {
  Widget settingsRow(
    IconData icon,
    String title,
    String sub, {
    required VoidCallback onTap,
  }) => Material(
    color: surfaceColor,
    child: ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 13, vertical: 2),
      leading: Icon(icon, color: leaf, size: 20),
      title: Text(
        title,
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
      ),
      subtitle: Text(sub, style: TextStyle(fontSize: 10, color: muted)),
      trailing: Icon(Icons.chevron_right, color: Color(0xFF9AA8A1), size: 20),
    ),
  );
}
