import '../../../models/product_model.dart';
import '../../../providers/view_model.dart';

/// ViewModel managing the customer's saved wishlist items.
class WishlistViewModel extends ViewModel {
  final List<ProductItem> _items = [
    const ProductItem(
      id: 'prod_emulsion_4l',
      brand: 'Asian Paints',
      name: 'Interior Emulsion 4L',
      price: 1450,
      originalPrice: 1699,
      discountPercent: 15,
      illustrationType: 'paintBucket',
      categoryId: 'paints',
      isFavorite: true,
    ),
    const ProductItem(
      id: 'prod_basin_tap',
      brand: 'Jaquar',
      name: 'Basin Mixer Tap',
      price: 2190,
      originalPrice: 2750,
      discountPercent: 20,
      illustrationType: 'faucet',
      categoryId: 'bathroom',
      isFavorite: true,
    ),
    const ProductItem(
      id: 'prod_led_bulb_4pk',
      brand: 'Philips',
      name: 'LED Bulb 12W, 4-pack',
      price: 399,
      originalPrice: 560,
      discountPercent: 29,
      illustrationType: 'electrical',
      categoryId: 'electrical',
      isFavorite: true,
    ),
    const ProductItem(
      id: 'prod_safety_helmet',
      brand: 'Karam',
      name: 'Safety Helmet',
      price: 329,
      originalPrice: 450,
      discountPercent: 27,
      illustrationType: 'hardHat',
      categoryId: 'safety',
      isFavorite: true,
    ),
  ];

  List<ProductItem> get items => List.unmodifiable(_items);

  int get itemCount => _items.length;

  bool contains(String productId) =>
      _items.any((item) => item.id == productId);

  void removeItem(String productId) {
    final beforeCount = _items.length;
    _items.removeWhere((item) => item.id == productId);
    if (_items.length != beforeCount) {
      notifyListeners();
    }
  }

  void toggleWishlist(ProductItem product) {
    if (contains(product.id)) {
      removeItem(product.id);
    } else {
      _items.add(product.copyWith(isFavorite: true));
      notifyListeners();
    }
  }
}
