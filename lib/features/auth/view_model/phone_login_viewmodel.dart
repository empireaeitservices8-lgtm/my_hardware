import 'package:flutter/foundation.dart';

/// ViewModel managing phone number input, country code selection, and OTP request state.
class PhoneLoginViewModel extends ChangeNotifier {
  static const List<String> availableCountryCodes = [
    '+91',
    '+1',
    '+44',
    '+971',
    '+65',
  ];

  String _countryCode = '+91';
  String _phoneNumber = '';
  String? _errorMessage;
  bool _isLoading = false;

  String get countryCode => _countryCode;
  String get phoneNumber => _phoneNumber;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;

  String get fullPhoneNumber => '$_countryCode ${_phoneNumber.trim()}';

  void setCountryCode(String code) {
    if (_countryCode == code) return;
    _countryCode = code;
    notifyListeners();
  }

  void setPhoneNumber(String value) {
    _phoneNumber = value;
    if (_errorMessage != null) {
      _errorMessage = null;
    }
    notifyListeners();
  }

  /// Validates the entered phone number and prepares the OTP request.
  Future<bool> submitPhoneNumber() async {
    final digitsOnly = _phoneNumber.replaceAll(RegExp(r'\D'), '');
    if (digitsOnly.length < 10) {
      _errorMessage = 'Please enter a valid 10-digit phone number.';
      notifyListeners();
      return false;
    }

    _errorMessage = null;
    _isLoading = true;
    notifyListeners();

    // Placeholder delay until OTP API repository is connected.
    await Future<void>.delayed(const Duration(milliseconds: 400));

    _isLoading = false;
    notifyListeners();
    return true;
  }
}
