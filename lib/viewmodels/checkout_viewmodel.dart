import 'package:flutter/foundation.dart';

enum PaymentMethod {
  online,
  cod,
}

/// ViewModel managing customer info, delivery address, and payment method on Checkout.
class CheckoutViewModel extends ChangeNotifier {
  String _customerName = 'Anil Kumar';
  String _customerPhone = '+91 98765 43210';
  String _addressLabel = 'Home';
  String _addressLine1 = '12 Rose Villa, Temple Road';
  String _addressLine2 = 'Perumbavoor, Kerala 683542';
  PaymentMethod _paymentMethod = PaymentMethod.online;
  bool _isPlacingOrder = false;

  String get customerName => _customerName;
  String get customerPhone => _customerPhone;
  String get addressLabel => _addressLabel;
  String get addressLine1 => _addressLine1;
  String get addressLine2 => _addressLine2;
  PaymentMethod get paymentMethod => _paymentMethod;
  bool get isPlacingOrder => _isPlacingOrder;

  void setCustomerInfo({required String name, required String phone}) {
    _customerName = name;
    _customerPhone = phone;
    notifyListeners();
  }

  void updateAddress({
    required String label,
    required String line1,
    required String line2,
  }) {
    _addressLabel = label.trim().isEmpty ? 'Home' : label.trim();
    _addressLine1 = line1.trim();
    _addressLine2 = line2.trim();
    notifyListeners();
  }

  void selectPaymentMethod(PaymentMethod method) {
    if (_paymentMethod == method) return;
    _paymentMethod = method;
    notifyListeners();
  }

  Future<bool> placeOrder() async {
    _isPlacingOrder = true;
    notifyListeners();

    await Future<void>.delayed(const Duration(milliseconds: 450));

    _isPlacingOrder = false;
    notifyListeners();
    return true;
  }
}
