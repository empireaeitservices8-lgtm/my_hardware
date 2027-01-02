import 'package:flutter/foundation.dart';

import '../../../models/cart_item_model.dart';
import '../../../models/product_model.dart';

/// ViewModel managing shopping cart items, quantities, and price totals.
class CartViewModel extends ChangeNotifier {
  final List<CartItem> _items = [
    const CartItem(
      product: ProductItem(
        id: 'prod_drill_13mm',
        brand: 'Bosch',
        name: 'Impact Drill 13mm',
        price: 3299,
        originalPrice: 4199,
        discountPercent: 21,
        illustrationType: 'drill',
        categoryId: 'tools',
        rating: 4.6,
      ),
      quantity: 1,
    ),
    const CartItem(
      product: ProductItem(
        id: 'prod_basin_tap',
        brand: 'Jaquar',
        name: 'Basin Mixer Tap',
        price: 2190,
        originalPrice: 2750,
        discountPercent: 20,
        illustrationType: 'faucet',
        categoryId: 'bathroom',
        rating: 4.7,
      ),
      quantity: 1,
    ),
  ];

  List<CartItem> get items => List.unmodifiable(_items);

  int get totalQuantity =>
      _items.fold(0, (sum, item) => sum + item.quantity);

  int get subtotalMrp =>
      _items.fold(0, (sum, item) => sum + item.lineMrpTotal);

  int get totalDiscount =>
      _items.fold(0, (sum, item) => sum + item.lineDiscount);

  int get totalAmount =>
      _items.fold(0, (sum, item) => sum + item.lineTotal);

  void addProduct(ProductItem product, {int quantity = 1}) {
    final index = _items.indexWhere((e) => e.product.id == product.id);
    if (index != -1) {
      _items[index] = _items[index].copyWith(
        quantity: (_items[index].quantity + quantity).clamp(1, 99),
      );
    } else {
      _items.add(CartItem(product: product, quantity: quantity.clamp(1, 99)));
    }
    notifyListeners();
  }

  void incrementItem(String productId) {
    final index = _items.indexWhere((e) => e.product.id == productId);
    if (index == -1) return;
    if (_items[index].quantity >= 99) return;
    _items[index] = _items[index].copyWith(
      quantity: _items[index].quantity + 1,
    );
    notifyListeners();
  }

  void decrementItem(String productId) {
    final index = _items.indexWhere((e) => e.product.id == productId);
    if (index == -1) return;
    if (_items[index].quantity <= 1) {
      _items.removeAt(index);
    } else {
      _items[index] = _items[index].copyWith(
        quantity: _items[index].quantity - 1,
      );
    }
    notifyListeners();
  }

  void removeItem(String productId) {
    _items.removeWhere((e) => e.product.id == productId);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
