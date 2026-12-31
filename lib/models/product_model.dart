/// Represents a hardware product item displayed in featured and catalog lists.
class ProductItem {
  final String id;
  final String brand;
  final String name;
  final int price;
  final int originalPrice;
  final int discountPercent;
  final String illustrationType;
  final String categoryId;
  final double? rating;
  final bool isFavorite;

  const ProductItem({
    required this.id,
    required this.brand,
    required this.name,
    required this.price,
    required this.originalPrice,
    required this.discountPercent,
    required this.illustrationType,
    this.categoryId = '',
    this.rating,
    this.isFavorite = false,
  });

  ProductItem copyWith({bool? isFavorite}) {
    return ProductItem(
      id: id,
      brand: brand,
      name: name,
      price: price,
      originalPrice: originalPrice,
      discountPercent: discountPercent,
      illustrationType: illustrationType,
      categoryId: categoryId,
      rating: rating,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
