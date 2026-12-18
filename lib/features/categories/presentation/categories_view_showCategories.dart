part of '../../../main.dart';

extension _CategoriesShowcategories on _WispenHomeState {
  Future<void> showCategories() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: SizedBox(
          height: MediaQuery.of(ctx).size.height * .72,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 10),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Categories',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(ctx),
                      icon: Icon(Icons.close),
                    ),
                  ],
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Archive categories to keep them out of new entries while retaining transaction history.',
                    style: TextStyle(fontSize: 10, color: muted),
                  ),
                ),
                SizedBox(height: 12),
                Expanded(
                  child: StreamBuilder<List<FinanceCategory>>(
                    stream: db.select(db.financeCategories).watch(),
                    builder: (context, snapshot) {
                      final categories = snapshot.data ?? [];
                      if (categories.isEmpty) {
                        return emptyInline(
                          'Add your own income or spending categories.',
                        );
                      }
                      return ListView(
                        children: categories
                            .map(
                              (category) => ListTile(
                                contentPadding: EdgeInsets.zero,
                                leading: Container(
                                  width: 34,
                                  height: 34,
                                  decoration: BoxDecoration(
                                    color: Color(
                                      category.colorValue,
                                    ).withValues(alpha: .13),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Icon(
                                    _categoryGlyph(category.iconName),
                                    color: Color(category.colorValue),
                                    size: 18,
                                  ),
                                ),
                                title: Text(
                                  category.name,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: category.archived ? muted : ink,
                                  ),
                                ),
                                subtitle: Text(
                                  '${category.type == 'income' ? 'Income' : 'Expense'}${category.archived ? ' · Archived' : ''}',
                                  style: TextStyle(fontSize: 10, color: muted),
                                ),
                                trailing: PopupMenuButton<String>(
                                  onSelected: (action) {
                                    if (action == 'edit')
                                      editCategory(category);
                                    if (action == 'merge')
                                      mergeCategory(category);
                                    if (action == 'delete')
                                      deleteCategory(category);
                                    if (action == 'archive') {
                                      (db.update(db.financeCategories)..where(
                                            (c) => c.id.equals(category.id),
                                          ))
                                          .write(
                                            FinanceCategoriesCompanion(
                                              archived: Value(
                                                !category.archived,
                                              ),
                                            ),
                                          );
                                    }
                                  },
                                  itemBuilder: (_) => [
                                    const PopupMenuItem(
                                      value: 'edit',
                                      child: Text('Edit'),
                                    ),
                                    PopupMenuItem(
                                      value: 'archive',
                                      child: Text(
                                        category.archived
                                            ? 'Restore'
                                            : 'Archive',
                                      ),
                                    ),
                                    const PopupMenuItem(
                                      value: 'merge',
                                      child: Text('Merge into another'),
                                    ),
                                    const PopupMenuItem(
                                      value: 'delete',
                                      child: Text('Delete'),
                                    ),
                                  ],
                                ),
                              ),
                            )
                            .toList(),
                      );
                    },
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () {
                      Navigator.pop(ctx);
                      showNewCategory();
                    },
                    style: FilledButton.styleFrom(backgroundColor: forest),
                    icon: Icon(Icons.add),
                    label: Text('Create category'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
