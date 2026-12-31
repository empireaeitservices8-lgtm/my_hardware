import 'product_model.dart';

/// Represents a product line item inside the shopping cart.
class CartItem {
  final ProductItem product;
  final int quantity;

  const CartItem({
    required this.product,
    this.quantity = 1,
  });

  int get lineTotal => product.price * quantity;
  int get lineMrpTotal => product.originalPrice * quantity;
  int get lineDiscount => (product.originalPrice - product.price) * quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(
      product: product,
      quantity: quantity ?? this.quantity,
    );
  }
}
