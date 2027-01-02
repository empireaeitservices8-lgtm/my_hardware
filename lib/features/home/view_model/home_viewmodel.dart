import 'package:flutter/foundation.dart';

import '../../../models/category_model.dart';
import '../../../models/product_model.dart';

/// ViewModel managing the Home Dashboard state, categories, featured products, and cart badge.
class HomeViewModel extends ChangeNotifier {
  String _location = 'Perumbavoor 683542';
  String _searchQuery = '';
  int _selectedNavIndex = 0;
  int _cartCount = 2;

  final List<CategoryItem> _categories = const [
    CategoryItem(id: 'plumbing', title: 'Plumbing', iconType: 'plumbing'),
    CategoryItem(id: 'electrical', title: 'Electrical', iconType: 'electrical'),
    CategoryItem(id: 'paints', title: 'Paints', iconType: 'paintBucket'),
    CategoryItem(id: 'tools', title: 'Tools', iconType: 'drill'),
    CategoryItem(
      id: 'building',
      title: 'Building\nMaterials',
      iconType: 'buildingMaterials',
    ),
    CategoryItem(
      id: 'bathroom',
      title: 'Bathroom\nFittings',
      iconType: 'faucet',
    ),
    CategoryItem(
      id: 'kitchen',
      title: 'Kitchen\nAccessories',
      iconType: 'kitchen',
    ),
    CategoryItem(
      id: 'safety',
      title: 'Safety\nEquipment',
      iconType: 'hardHat',
    ),
  ];

  final List<ProductItem> _featuredProducts = [
    const ProductItem(
      id: 'prod_drill_13mm',
      brand: 'Bosch',
      name: 'Impact Drill 13mm',
      price: 3299,
      originalPrice: 4199,
      discountPercent: 21,
      illustrationType: 'drill',
    ),
    const ProductItem(
      id: 'prod_paint_4l',
      brand: 'Asian Paints',
      name: 'Interior Emulsion 4L',
      price: 1450,
      originalPrice: 1699,
      discountPercent: 15,
      illustrationType: 'paintBucket',
    ),
  ];

  final List<ProductItem> _bestSellers = [
    const ProductItem(
      id: 'prod_basin_tap',
      brand: 'Jaquar',
      name: 'Basin Mixer Tap',
      price: 2190,
      originalPrice: 2750,
      discountPercent: 20,
      illustrationType: 'faucet',
    ),
    const ProductItem(
      id: 'prod_led_bulb',
      brand: 'Philips',
      name: 'LED Bulb 12W, 4-pack',
      price: 399,
      originalPrice: 560,
      discountPercent: 29,
      illustrationType: 'electrical',
    ),
  ];

  final List<ProductItem> _newArrivals = [
    const ProductItem(
      id: 'prod_cpvc_elbow',
      brand: 'Astral',
      name: 'CPVC Elbow Set',
      price: 249,
      originalPrice: 320,
      discountPercent: 22,
      illustrationType: 'plumbing',
    ),
    const ProductItem(
      id: 'prod_safety_helmet',
      brand: 'Karam',
      name: 'Safety Helmet',
      price: 329,
      originalPrice: 450,
      discountPercent: 27,
      illustrationType: 'hardHat',
    ),
  ];

  String get location => _location;
  String get searchQuery => _searchQuery;
  int get selectedNavIndex => _selectedNavIndex;
  int get cartCount => _cartCount;
  List<CategoryItem> get categories => List.unmodifiable(_categories);
  List<ProductItem> get featuredProducts =>
      List.unmodifiable(_featuredProducts);
  List<ProductItem> get bestSellers => List.unmodifiable(_bestSellers);
  List<ProductItem> get newArrivals => List.unmodifiable(_newArrivals);

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setLocation(String newLocation) {
    if (_location == newLocation) return;
    _location = newLocation;
    notifyListeners();
  }

  void setNavIndex(int index) {
    if (_selectedNavIndex == index) return;
    _selectedNavIndex = index;
    notifyListeners();
  }

  void toggleFavorite(String productId) {
    for (final list in [_featuredProducts, _bestSellers, _newArrivals]) {
      final index = list.indexWhere((p) => p.id == productId);
      if (index != -1) {
        list[index] = list[index].copyWith(isFavorite: !list[index].isFavorite);
        notifyListeners();
        return;
      }
    }
  }

  void addToCart(ProductItem product) {
    _cartCount++;
    notifyListeners();
  }
}
