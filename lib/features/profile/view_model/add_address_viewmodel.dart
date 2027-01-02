import '../../../models/address_model.dart';
import '../../../providers/view_model.dart';

/// ViewModel managing state and validation for the Add / Edit Address screen.
class AddAddressViewModel extends ViewModel {
  static const List<String> indianStates = <String>[
    'Andhra Pradesh',
    'Arunachal Pradesh',
    'Assam',
    'Bihar',
    'Chhattisgarh',
    'Goa',
    'Gujarat',
    'Haryana',
    'Himachal Pradesh',
    'Jharkhand',
    'Karnataka',
    'Kerala',
    'Madhya Pradesh',
    'Maharashtra',
    'Manipur',
    'Meghalaya',
    'Mizoram',
    'Nagaland',
    'Odisha',
    'Punjab',
    'Rajasthan',
    'Sikkim',
    'Tamil Nadu',
    'Telangana',
    'Tripura',
    'Uttar Pradesh',
    'Uttarakhand',
    'West Bengal',
    'Delhi',
    'Puducherry',
  ];

  static const List<String> addressTypes = <String>[
    'Home',
    'Work',
    'Other',
  ];

  String _selectedState = 'Kerala';
  String _selectedAddressType = 'Home';

  String get selectedState => _selectedState;
  String get selectedAddressType => _selectedAddressType;

  /// Hydrates state and address type when editing an existing [AddressItem].
  void initializeFromExisting(AddressItem? existing) {
    if (existing == null) return;

    if (addressTypes.contains(existing.label)) {
      _selectedAddressType = existing.label;
    } else {
      _selectedAddressType = 'Other';
    }

    final parsedState = extractState(existing.line2);
    if (parsedState != null && indianStates.contains(parsedState)) {
      _selectedState = parsedState;
    }
    notifyListeners();
  }

  void setStateName(String state) {
    if (_selectedState == state) return;
    _selectedState = state;
    notifyListeners();
  }

  void setAddressType(String type) {
    if (_selectedAddressType == type) return;
    _selectedAddressType = type;
    notifyListeners();
  }

  /// Validates the address form and returns an error message, or null if valid.
  String? validate({
    required String fullName,
    required String phone,
    required String house,
    required String street,
    required String city,
    required String pinCode,
  }) {
    if (fullName.trim().isEmpty) {
      return 'Please enter full name.';
    }
    if (phone.trim().isEmpty) {
      return 'Please enter phone number.';
    }
    if (house.trim().isEmpty) {
      return 'Please enter house or building details.';
    }
    if (street.trim().isEmpty) {
      return 'Please enter street and area.';
    }
    if (city.trim().isEmpty) {
      return 'Please enter city.';
    }
    final cleanPin = pinCode.trim();
    if (cleanPin.length != 6 || int.tryParse(cleanPin) == null) {
      return 'Please enter a valid 6-digit PIN code.';
    }
    return null;
  }

  /// Formats line1 from house and street inputs.
  String buildLine1(String house, String street) {
    final parts = [house.trim(), street.trim()]
        .where((part) => part.isNotEmpty)
        .toList();
    return parts.join(', ');
  }

  /// Formats line2 from city, selected state, and PIN code.
  String buildLine2(String city, String pinCode) {
    return '${city.trim()}, $_selectedState ${pinCode.trim()}';
  }

  /// Helper to extract state from a formatted line2 like "Perumbavoor, Kerala 683542".
  static String? extractState(String line2) {
    for (final state in indianStates) {
      if (line2.toLowerCase().contains(state.toLowerCase())) {
        return state;
      }
    }
    return null;
  }

  /// Helper to extract city from a formatted line2 like "Perumbavoor, Kerala 683542".
  static String extractCity(String line2) {
    final commaIndex = line2.indexOf(',');
    if (commaIndex == -1) return line2.trim();
    return line2.substring(0, commaIndex).trim();
  }

  /// Helper to extract a 6-digit PIN code from line2.
  static String extractPin(String line2) {
    final match = RegExp(r'\b(\d{6})\b').firstMatch(line2);
    return match?.group(1) ?? '';
  }
}
