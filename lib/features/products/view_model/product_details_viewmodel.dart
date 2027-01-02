import 'package:flutter/foundation.dart';

import '../../../models/product_model.dart';

/// ViewModel managing the Product Details screen state, quantity, carousel page, and specs.
class ProductDetailsViewModel extends ChangeNotifier {
  ProductItem? _product;
  int _quantity = 1;
  int _currentSlide = 0;

  ProductItem? get product => _product;
  int get quantity => _quantity;
  int get currentSlide => _currentSlide;

  int get reviewCount {
    final p = _product;
    if (p == null) return 0;
    if (p.id == 'tool_1' || p.id == 'prod_drill_13mm') return 218;
    return 84 + (p.name.length * 7);
  }

  String get description {
    final p = _product;
    if (p == null) return '';
    if (p.id == 'tool_1' || p.id == 'prod_drill_13mm') {
      return 'Compact drill for masonry, wood and metal, with variable speed and forward/reverse control.';
    }
    switch (p.illustrationType) {
      case 'paintBucket':
        return 'High-coverage washable emulsion with smooth matte finish, low VOC formula, and long-lasting stain resistance.';
      case 'faucet':
        return 'Precision-engineered solid brass mixer with ceramic disc cartridge for smooth, drip-free water flow.';
      case 'plumbing':
        return 'Heavy-duty heat-resistant CPVC fittings designed for leak-proof hot and cold water plumbing lines.';
      case 'electrical':
        return 'Energy-efficient LED lighting solution with surge protection and instant flicker-free brightness.';
      case 'hardHat':
        return 'Impact-resistant HDPE protective gear engineered to meet industrial safety standards for job sites.';
      case 'buildingMaterials':
        return 'High-strength construction material formulated for superior durability, bonding, and weather resistance.';
      case 'kitchen':
        return 'Corrosion-resistant 304-grade stainless steel kitchen accessory with sound-dampening finish.';
      default:
        return 'Durable, contractor-grade hardware built for reliable everyday performance.';
    }
  }

  List<MapEntry<String, String>> get specifications {
    final p = _product;
    if (p == null) return const [];
    if (p.id == 'tool_1' || p.id == 'prod_drill_13mm') {
      return const [
        MapEntry('Power', '600 W'),
        MapEntry('Chuck size', '13 mm'),
        MapEntry('Warranty', '1 year'),
      ];
    }
    switch (p.illustrationType) {
      case 'paintBucket':
        return const [
          MapEntry('Finish', 'Matte'),
          MapEntry('Coverage', '120 sq.ft/L'),
          MapEntry('Dry time', '2 hours'),
        ];
      case 'faucet':
        return const [
          MapEntry('Material', 'Solid Brass'),
          MapEntry('Finish', 'Chrome'),
          MapEntry('Warranty', '7 years'),
        ];
      case 'plumbing':
        return const [
          MapEntry('Material', 'CPVC'),
          MapEntry('Pressure', 'SDR 11'),
          MapEntry('Warranty', '5 years'),
        ];
      case 'electrical':
        return const [
          MapEntry('Wattage', '12 W'),
          MapEntry('Lumens', '1200 lm'),
          MapEntry('Warranty', '2 years'),
        ];
      case 'hardHat':
        return const [
          MapEntry('Shell', 'HDPE'),
          MapEntry('Standard', 'IS 2925'),
          MapEntry('Warranty', '1 year'),
        ];
      default:
        return [
          MapEntry('Brand', p.brand),
          const MapEntry('Grade', 'Heavy Duty'),
          const MapEntry('Warranty', '1 year'),
        ];
    }
  }

  void loadProduct(ProductItem item) {
    _product = item;
    _quantity = 1;
    _currentSlide = 0;
    notifyListeners();
  }

  void setSlide(int index) {
    if (_currentSlide == index) return;
    _currentSlide = index;
    notifyListeners();
  }

  void incrementQuantity() {
    if (_quantity >= 99) return;
    _quantity++;
    notifyListeners();
  }

  void decrementQuantity() {
    if (_quantity <= 1) return;
    _quantity--;
    notifyListeners();
  }

  void toggleFavorite() {
    if (_product == null) return;
    _product = _product!.copyWith(isFavorite: !_product!.isFavorite);
    notifyListeners();
  }
}
