import 'package:flutter/foundation.dart';

import '../../../models/address_model.dart';

/// ViewModel managing the customer's saved delivery addresses.
class SavedAddressesViewModel extends ChangeNotifier {
  final List<AddressItem> _addresses = [
    const AddressItem(
      id: 'addr_home',
      label: 'Home',
      contactName: 'Anil Kumar',
      contactPhone: '+91 98765 43210',
      line1: '12 Rose Villa, Temple Road',
      line2: 'Perumbavoor, Kerala 683542',
      isDefault: true,
    ),
    const AddressItem(
      id: 'addr_work',
      label: 'Work',
      contactName: 'Anil Kumar',
      contactPhone: '+91 98765 43210',
      line1: '4th Floor, Metro Plaza, MC Road',
      line2: 'Perumbavoor, Kerala 683542',
      isDefault: false,
    ),
  ];

  List<AddressItem> get addresses => List.unmodifiable(_addresses);

  void setDefault(String id) {
    for (int i = 0; i < _addresses.length; i++) {
      _addresses[i] = _addresses[i].copyWith(
        isDefault: _addresses[i].id == id,
      );
    }
    notifyListeners();
  }

  void addAddress({
    required String label,
    required String contactName,
    required String contactPhone,
    required String line1,
    required String line2,
  }) {
    final newAddress = AddressItem(
      id: 'addr_${DateTime.now().millisecondsSinceEpoch}',
      label: label.trim().isEmpty ? 'Other' : label.trim(),
      contactName: contactName.trim().isEmpty ? 'Anil Kumar' : contactName.trim(),
      contactPhone:
          contactPhone.trim().isEmpty ? '+91 98765 43210' : contactPhone.trim(),
      line1: line1.trim(),
      line2: line2.trim(),
      isDefault: _addresses.isEmpty,
    );
    _addresses.add(newAddress);
    notifyListeners();
  }

  void updateAddress({
    required String id,
    required String label,
    required String contactName,
    required String contactPhone,
    required String line1,
    required String line2,
  }) {
    final index = _addresses.indexWhere((a) => a.id == id);
    if (index == -1) return;
    _addresses[index] = _addresses[index].copyWith(
      label: label.trim().isEmpty ? _addresses[index].label : label.trim(),
      contactName: contactName.trim(),
      contactPhone: contactPhone.trim(),
      line1: line1.trim(),
      line2: line2.trim(),
    );
    notifyListeners();
  }

  void deleteAddress(String id) {
    final index = _addresses.indexWhere((a) => a.id == id);
    if (index == -1) return;
    final wasDefault = _addresses[index].isDefault;
    _addresses.removeAt(index);
    if (wasDefault && _addresses.isNotEmpty) {
      _addresses[0] = _addresses[0].copyWith(isDefault: true);
    }
    notifyListeners();
  }
}
