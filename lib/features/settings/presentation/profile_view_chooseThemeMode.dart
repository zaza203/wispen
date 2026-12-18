part of '../../../main.dart';

extension _SettingsChoosethememode on _WispenHomeState {
  Future<void> chooseThemeMode() async {
    var selected = wispenThemeMode.value;
    final result = await showDialog<ThemeMode>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, refresh) => AlertDialog(
          title: Text('Appearance'),
          content: SegmentedButton<ThemeMode>(
            segments: const [
              ButtonSegment(value: ThemeMode.light, label: Text('Light')),
              ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
              ButtonSegment(value: ThemeMode.system, label: Text('System')),
            ],
            selected: {selected},
            onSelectionChanged: (modes) =>
                refresh(() => selected = modes.first),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, selected),
              child: Text('Apply'),
            ),
          ],
        ),
      ),
    );
    if (result == null) return;
    wispenThemeMode.value = result;
    await _savePreference('theme_mode', result.name);
    if (mounted) setState(() {});
  }
}
