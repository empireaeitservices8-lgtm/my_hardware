import 'package:flutter/foundation.dart';

import '../../../models/order_model.dart';

/// ViewModel managing current and previous customer orders.
class OrdersViewModel extends ChangeNotifier {
  final List<OrderItem> _orders = [
    const OrderItem(
      orderId: '#MH-24871',
      itemTitle: 'Impact Drill 13mm',
      dateAndPayment: '28 Dec 2026, Online',
      totalAmount: 5489,
      status: OrderStatus.shipped,
      illustrationType: 'drill',
    ),
    const OrderItem(
      orderId: '#MH-24790',
      itemTitle: 'Interior Emulsion 4L',
      dateAndPayment: '29 Dec 2026, COD',
      totalAmount: 1450,
      status: OrderStatus.processing,
      illustrationType: 'paintBucket',
    ),
    const OrderItem(
      orderId: '#MH-23115',
      itemTitle: 'LED Bulb 12W, 4-pack',
      dateAndPayment: '2 Dec 2026, COD',
      totalAmount: 399,
      status: OrderStatus.delivered,
      illustrationType: 'electrical',
    ),
    const OrderItem(
      orderId: '#MH-22904',
      itemTitle: 'CPVC Elbow Set',
      dateAndPayment: '14 Nov 2026, Online',
      totalAmount: 249,
      status: OrderStatus.cancelled,
      illustrationType: 'plumbing',
    ),
  ];

  List<OrderItem> get currentOrders =>
      _orders.where((o) => o.status.isCurrent).toList(growable: false);

  List<OrderItem> get previousOrders =>
      _orders.where((o) => !o.status.isCurrent).toList(growable: false);

  void addOrder(OrderItem order) {
    _orders.insert(0, order);
    notifyListeners();
  }
}
