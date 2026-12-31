/// Represents a hardware product category displayed on the home and categories screens.
class CategoryItem {
  final String id;
  final String title;
  final String subtitle;
  final String iconType;

  const CategoryItem({
    required this.id,
    required this.title,
    this.subtitle = '',
    required this.iconType,
  });
}
