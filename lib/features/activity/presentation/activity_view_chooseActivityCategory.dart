part of '../../../main.dart';

extension _ActivityChooseactivitycategory on _WispenHomeState {
  Future<void> chooseActivityCategory() async {
    final custom = await (db.select(
      db.financeCategories,
    )..where((c) => c.archived.equals(false))).get();
    final names = <String>{
      'All categories',
      ...expenseCats,
      ...incomeCats,
      ...custom.map((c) => c.name),
    }.toList();
    if (!mounted) return;
    final selected = await showModalBottomSheet<String>(
      context: context,
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            ListTile(
              title: Text(
                'Filter by category',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
            for (final name in names)
              ListTile(
                title: Text(name),
                trailing: name == activityCategory
                    ? Icon(Icons.check, color: leaf)
                    : null,
                onTap: () => Navigator.pop(ctx, name),
              ),
          ],
        ),
      ),
    );
    if (selected != null) setState(() => activityCategory = selected);
  }
}
