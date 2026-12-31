enum OrderStatus {
  shipped('Shipped'),
  processing('Processing'),
  delivered('Delivered'),
  cancelled('Cancelled');

  final String label;
  const OrderStatus(this.label);

  bool get isCurrent =>
      this == OrderStatus.shipped || this == OrderStatus.processing;
}

/// Represents a customer order displayed in the My Orders screen.
class OrderItem {
  final String orderId;
  final String itemTitle;
  final String dateAndPayment;
  final int totalAmount;
  final OrderStatus status;
  final String illustrationType;

  const OrderItem({
    required this.orderId,
    required this.itemTitle,
    required this.dateAndPayment,
    required this.totalAmount,
    required this.status,
    required this.illustrationType,
  });
}
