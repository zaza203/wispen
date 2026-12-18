part of '../../../main.dart';

extension _DashboardCategoryicon on _WispenHomeState {
  Widget categoryIcon(String category) {
    final icon = category.contains('Food')
        ? Icons.restaurant_rounded
        : category.contains('Transport')
        ? Icons.directions_bus_rounded
        : category.contains('Home') || category.contains('Rent')
        ? Icons.home_rounded
        : category.contains('Health')
        ? Icons.health_and_safety_outlined
        : category.contains('Salary')
        ? Icons.payments_outlined
        : Icons.auto_awesome_outlined;
    final colors = [
      softSurfaceColor,
      surfaceColor,
      softSurfaceColor,
      surfaceColor,
    ];
    final ix = category.hashCode.abs() % colors.length;
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: colors[ix],
        borderRadius: BorderRadius.circular(11),
      ),
      child: Icon(icon, size: 17, color: ix.isEven ? leaf : forest),
    );
  }

  IconData _categoryGlyph(String iconName) => switch (iconName) {
    'food' => Icons.restaurant_rounded,
    'home' => Icons.home_rounded,
    'transport' => Icons.directions_bus_rounded,
    'health' => Icons.health_and_safety_outlined,
    'education' => Icons.school_outlined,
    'payments' => Icons.payments_outlined,
    'shopping' => Icons.shopping_bag_outlined,
    _ => Icons.category_outlined,
  };
  BoxDecoration box() => BoxDecoration(
    color: surfaceColor,
    borderRadius: BorderRadius.circular(15),
    border: Border.all(color: borderColor),
  );
}
