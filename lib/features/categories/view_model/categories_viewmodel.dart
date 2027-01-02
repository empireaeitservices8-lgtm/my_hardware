import 'package:flutter/foundation.dart';

import '../../../models/category_model.dart';

/// ViewModel managing the Categories page list and selection state.
class CategoriesViewModel extends ChangeNotifier {
  final List<CategoryItem> _categories = const [
    CategoryItem(
      id: 'plumbing',
      title: 'Plumbing',
      subtitle: 'Pipes, fittings',
      iconType: 'plumbing',
    ),
    CategoryItem(
      id: 'electrical',
      title: 'Electrical',
      subtitle: 'Wires, switches',
      iconType: 'electrical',
    ),
    CategoryItem(
      id: 'paints',
      title: 'Paints',
      subtitle: 'Emulsion, brushes',
      iconType: 'paintBucket',
    ),
    CategoryItem(
      id: 'tools',
      title: 'Tools',
      subtitle: 'Power, hand tools',
      iconType: 'drill',
    ),
    CategoryItem(
      id: 'building',
      title: 'Building Materials',
      subtitle: 'Cement, bricks',
      iconType: 'buildingMaterials',
    ),
    CategoryItem(
      id: 'bathroom',
      title: 'Bathroom Fittings',
      subtitle: 'Taps, showers',
      iconType: 'faucet',
    ),
    CategoryItem(
      id: 'kitchen',
      title: 'Kitchen Accessories',
      subtitle: 'Sinks, racks',
      iconType: 'kitchen',
    ),
    CategoryItem(
      id: 'safety',
      title: 'Safety Equipment',
      subtitle: 'Helmets, gloves',
      iconType: 'hardHat',
    ),
  ];

  String? _selectedCategoryId;

  List<CategoryItem> get categories => List.unmodifiable(_categories);
  String? get selectedCategoryId => _selectedCategoryId;

  void selectCategory(String categoryId) {
    _selectedCategoryId = categoryId;
    notifyListeners();
  }
}
