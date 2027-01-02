import 'package:flutter/foundation.dart';

import '../../../models/category_model.dart';
import '../../../models/product_model.dart';

enum ProductSortOption {
  popular('Popular'),
  priceLowToHigh('Price: Low-High'),
  priceHighToLow('Price: High-Low'),
  topRated('Top Rated');

  final String label;
  const ProductSortOption(this.label);
}

/// ViewModel managing category-filtered product listings, sorting, and filtering.
class ProductListingViewModel extends ChangeNotifier {
  final List<ProductItem> _allCatalog = [
    // Plumbing
    const ProductItem(
      id: 'plumb_1',
      brand: 'Astral',
      name: 'CPVC Elbow Set',
      price: 249,
      originalPrice: 320,
      discountPercent: 22,
      illustrationType: 'plumbing',
      categoryId: 'plumbing',
      rating: 4.3,
    ),
    const ProductItem(
      id: 'plumb_2',
      brand: 'Finolex',
      name: 'PVC Pipe 1 Inch (3m)',
      price: 380,
      originalPrice: 460,
      discountPercent: 17,
      illustrationType: 'plumbing',
      categoryId: 'plumbing',
      rating: 4.5,
    ),
    const ProductItem(
      id: 'plumb_3',
      brand: 'Jaquar',
      name: 'Brass Ball Valve',
      price: 540,
      originalPrice: 680,
      discountPercent: 21,
      illustrationType: 'faucet',
      categoryId: 'plumbing',
      rating: 4.6,
    ),
    const ProductItem(
      id: 'plumb_4',
      brand: 'Ashirvad',
      name: 'UPVC Tee Connector',
      price: 165,
      originalPrice: 210,
      discountPercent: 21,
      illustrationType: 'plumbing',
      categoryId: 'plumbing',
      rating: 4.4,
    ),

    // Electrical
    const ProductItem(
      id: 'elec_1',
      brand: 'Philips',
      name: 'LED Bulb 12W, 4-pack',
      price: 399,
      originalPrice: 560,
      discountPercent: 29,
      illustrationType: 'electrical',
      categoryId: 'electrical',
      rating: 4.7,
    ),
    const ProductItem(
      id: 'elec_2',
      brand: 'Havells',
      name: 'FR PVC Wire 1.5 sqmm',
      price: 1490,
      originalPrice: 1850,
      discountPercent: 19,
      illustrationType: 'electrical',
      categoryId: 'electrical',
      rating: 4.6,
    ),
    const ProductItem(
      id: 'elec_3',
      brand: 'Schneider',
      name: 'Modular Switch 6A',
      price: 185,
      originalPrice: 240,
      discountPercent: 23,
      illustrationType: 'electrical',
      categoryId: 'electrical',
      rating: 4.5,
    ),
    const ProductItem(
      id: 'elec_4',
      brand: 'Syska',
      name: 'LED Tube Light 20W',
      price: 299,
      originalPrice: 399,
      discountPercent: 25,
      illustrationType: 'electrical',
      categoryId: 'electrical',
      rating: 4.4,
    ),

    // Paints
    const ProductItem(
      id: 'paint_1',
      brand: 'Asian Paints',
      name: 'Interior Emulsion 4L',
      price: 1450,
      originalPrice: 1699,
      discountPercent: 15,
      illustrationType: 'paintBucket',
      categoryId: 'paints',
      rating: 4.7,
    ),
    const ProductItem(
      id: 'paint_2',
      brand: 'Berger',
      name: 'WeatherCoat Exterior 4L',
      price: 1890,
      originalPrice: 2290,
      discountPercent: 17,
      illustrationType: 'paintBucket',
      categoryId: 'paints',
      rating: 4.5,
    ),
    const ProductItem(
      id: 'paint_3',
      brand: 'Nerolac',
      name: 'Wall Primer 4L',
      price: 890,
      originalPrice: 1120,
      discountPercent: 21,
      illustrationType: 'paintBucket',
      categoryId: 'paints',
      rating: 4.4,
    ),
    const ProductItem(
      id: 'paint_4',
      brand: 'Dulux',
      name: 'Velvet Touch 1L',
      price: 620,
      originalPrice: 760,
      discountPercent: 18,
      illustrationType: 'paintBucket',
      categoryId: 'paints',
      rating: 4.6,
    ),

    // Tools
    const ProductItem(
      id: 'tool_1',
      brand: 'Bosch',
      name: 'Impact Drill 13mm',
      price: 3299,
      originalPrice: 4199,
      discountPercent: 21,
      illustrationType: 'drill',
      categoryId: 'tools',
      rating: 4.6,
    ),
    const ProductItem(
      id: 'tool_2',
      brand: 'Stanley',
      name: 'Cordless Driver 12V',
      price: 2799,
      originalPrice: 3499,
      discountPercent: 20,
      illustrationType: 'drill',
      categoryId: 'tools',
      rating: 4.5,
    ),
    const ProductItem(
      id: 'tool_3',
      brand: 'Makita',
      name: 'Hammer Drill 650W',
      price: 4150,
      originalPrice: 5200,
      discountPercent: 20,
      illustrationType: 'drill',
      categoryId: 'tools',
      rating: 4.8,
    ),
    const ProductItem(
      id: 'tool_4',
      brand: 'Taparia',
      name: 'Precision Bit Kit',
      price: 649,
      originalPrice: 850,
      discountPercent: 24,
      illustrationType: 'drill',
      categoryId: 'tools',
      rating: 4.4,
    ),

    // Building Materials
    const ProductItem(
      id: 'build_1',
      brand: 'UltraTech',
      name: 'OPC Cement 50kg',
      price: 410,
      originalPrice: 470,
      discountPercent: 13,
      illustrationType: 'buildingMaterials',
      categoryId: 'building',
      rating: 4.7,
    ),
    const ProductItem(
      id: 'build_2',
      brand: 'ACC',
      name: 'Concrete Block Pack',
      price: 1250,
      originalPrice: 1500,
      discountPercent: 17,
      illustrationType: 'buildingMaterials',
      categoryId: 'building',
      rating: 4.5,
    ),
    const ProductItem(
      id: 'build_3',
      brand: 'Dr. Fixit',
      name: 'Waterproof Seal 5L',
      price: 980,
      originalPrice: 1200,
      discountPercent: 18,
      illustrationType: 'paintBucket',
      categoryId: 'building',
      rating: 4.6,
    ),
    const ProductItem(
      id: 'build_4',
      brand: 'Birla',
      name: 'Wall Putty 20kg',
      price: 720,
      originalPrice: 880,
      discountPercent: 18,
      illustrationType: 'buildingMaterials',
      categoryId: 'building',
      rating: 4.4,
    ),

    // Bathroom Fittings
    const ProductItem(
      id: 'bath_1',
      brand: 'Jaquar',
      name: 'Basin Mixer Tap',
      price: 2190,
      originalPrice: 2750,
      discountPercent: 20,
      illustrationType: 'faucet',
      categoryId: 'bathroom',
      rating: 4.7,
    ),
    const ProductItem(
      id: 'bath_2',
      brand: 'Kohler',
      name: 'Rain Shower Head',
      price: 1850,
      originalPrice: 2400,
      discountPercent: 23,
      illustrationType: 'faucet',
      categoryId: 'bathroom',
      rating: 4.6,
    ),
    const ProductItem(
      id: 'bath_3',
      brand: 'Hindware',
      name: 'Pillar Cock Brass',
      price: 940,
      originalPrice: 1180,
      discountPercent: 20,
      illustrationType: 'faucet',
      categoryId: 'bathroom',
      rating: 4.4,
    ),
    const ProductItem(
      id: 'bath_4',
      brand: 'Cera',
      name: 'Health Faucet Set',
      price: 590,
      originalPrice: 750,
      discountPercent: 21,
      illustrationType: 'faucet',
      categoryId: 'bathroom',
      rating: 4.3,
    ),

    // Kitchen Accessories
    const ProductItem(
      id: 'kit_1',
      brand: 'Franke',
      name: 'Stainless Sink 24x18',
      price: 4299,
      originalPrice: 5499,
      discountPercent: 22,
      illustrationType: 'kitchen',
      categoryId: 'kitchen',
      rating: 4.7,
    ),
    const ProductItem(
      id: 'kit_2',
      brand: 'Nirali',
      name: 'Swivel Sink Mixer',
      price: 1790,
      originalPrice: 2250,
      discountPercent: 20,
      illustrationType: 'faucet',
      categoryId: 'kitchen',
      rating: 4.5,
    ),
    const ProductItem(
      id: 'kit_3',
      brand: 'Hafele',
      name: 'Pull-Out Dish Rack',
      price: 2450,
      originalPrice: 3100,
      discountPercent: 21,
      illustrationType: 'kitchen',
      categoryId: 'kitchen',
      rating: 4.6,
    ),
    const ProductItem(
      id: 'kit_4',
      brand: 'Carysil',
      name: 'Sink Strainer Coupling',
      price: 340,
      originalPrice: 440,
      discountPercent: 23,
      illustrationType: 'kitchen',
      categoryId: 'kitchen',
      rating: 4.3,
    ),

    // Safety Equipment
    const ProductItem(
      id: 'safe_1',
      brand: 'Karam',
      name: 'Safety Helmet',
      price: 329,
      originalPrice: 450,
      discountPercent: 27,
      illustrationType: 'hardHat',
      categoryId: 'safety',
      rating: 4.5,
    ),
    const ProductItem(
      id: 'safe_2',
      brand: '3M',
      name: 'Protective Goggles',
      price: 299,
      originalPrice: 390,
      discountPercent: 23,
      illustrationType: 'hardHat',
      categoryId: 'safety',
      rating: 4.6,
    ),
    const ProductItem(
      id: 'safe_3',
      brand: 'Udyogi',
      name: 'Cut-Resistant Gloves',
      price: 249,
      originalPrice: 340,
      discountPercent: 27,
      illustrationType: 'hardHat',
      categoryId: 'safety',
      rating: 4.4,
    ),
    const ProductItem(
      id: 'safe_4',
      brand: 'Allen Cooper',
      name: 'Reflective Safety Vest',
      price: 199,
      originalPrice: 280,
      discountPercent: 29,
      illustrationType: 'hardHat',
      categoryId: 'safety',
      rating: 4.3,
    ),
  ];

  String _categoryId = '';
  String _categoryTitle = 'Products';
  ProductSortOption _sortOption = ProductSortOption.popular;
  String? _selectedBrand;
  int _minDiscountPercent = 0;

  String get categoryTitle => _categoryTitle;
  ProductSortOption get sortOption => _sortOption;
  String? get selectedBrand => _selectedBrand;
  int get minDiscountPercent => _minDiscountPercent;
  bool get hasActiveFilters =>
      _selectedBrand != null || _minDiscountPercent > 0;

  List<String> get availableBrands {
    final brands = _categoryProducts.map((p) => p.brand).toSet().toList()
      ..sort();
    return brands;
  }

  List<ProductItem> get _categoryProducts {
    if (_categoryId.isEmpty) return _allCatalog;
    return _allCatalog.where((p) => p.categoryId == _categoryId).toList();
  }

  int get totalCategoryCount => _categoryProducts.length * 12;

  List<ProductItem> get products {
    var result = _categoryProducts.where((p) {
      if (_selectedBrand != null && p.brand != _selectedBrand) return false;
      if (_minDiscountPercent > 0 && p.discountPercent < _minDiscountPercent) {
        return false;
      }
      return true;
    }).toList();

    switch (_sortOption) {
      case ProductSortOption.popular:
        break;
      case ProductSortOption.priceLowToHigh:
        result.sort((a, b) => a.price.compareTo(b.price));
      case ProductSortOption.priceHighToLow:
        result.sort((a, b) => b.price.compareTo(a.price));
      case ProductSortOption.topRated:
        result.sort((a, b) => (b.rating ?? 0).compareTo(a.rating ?? 0));
    }
    return result;
  }

  void loadCategory(CategoryItem category) {
    _categoryId = category.id;
    _categoryTitle = category.title.replaceAll('\n', ' ');
    _sortOption = ProductSortOption.popular;
    _selectedBrand = null;
    _minDiscountPercent = 0;
    notifyListeners();
  }

  void setSortOption(ProductSortOption option) {
    if (_sortOption == option) return;
    _sortOption = option;
    notifyListeners();
  }

  void applyFilters({String? brand, int minDiscount = 0}) {
    _selectedBrand = brand;
    _minDiscountPercent = minDiscount;
    notifyListeners();
  }

  void clearFilters() {
    _selectedBrand = null;
    _minDiscountPercent = 0;
    notifyListeners();
  }

  void toggleFavorite(String productId) {
    final index = _allCatalog.indexWhere((p) => p.id == productId);
    if (index == -1) return;
    _allCatalog[index] = _allCatalog[index].copyWith(
      isFavorite: !_allCatalog[index].isFavorite,
    );
    notifyListeners();
  }
}
