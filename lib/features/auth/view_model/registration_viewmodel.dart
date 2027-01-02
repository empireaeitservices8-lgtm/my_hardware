import 'package:flutter/foundation.dart';

/// ViewModel managing user registration form fields, validation, and submission.
class RegistrationViewModel extends ChangeNotifier {
  String _fullName = '';
  String _verifiedPhoneNumber = '';
  String _email = '';
  String? _fullNameError;
  String? _emailError;
  bool _isLoading = false;

  String get fullName => _fullName;
  String get verifiedPhoneNumber => _verifiedPhoneNumber;
  String get email => _email;
  String? get fullNameError => _fullNameError;
  String? get emailError => _emailError;
  bool get isLoading => _isLoading;

  void initPhoneNumber(String phoneNumber) {
    _verifiedPhoneNumber = phoneNumber;
    _fullNameError = null;
    _emailError = null;
    _isLoading = false;
    notifyListeners();
  }

  void setFullName(String value) {
    _fullName = value;
    if (_fullNameError != null) {
      _fullNameError = null;
    }
    notifyListeners();
  }

  void setEmail(String value) {
    _email = value;
    if (_emailError != null) {
      _emailError = null;
    }
    notifyListeners();
  }

  /// Validates required fields and submits the registration request.
  Future<bool> submitRegistration() async {
    bool isValid = true;

    if (_fullName.trim().isEmpty) {
      _fullNameError = 'Please enter your full name.';
      isValid = false;
    } else {
      _fullNameError = null;
    }

    final trimmedEmail = _email.trim();
    if (trimmedEmail.isNotEmpty &&
        !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(trimmedEmail)) {
      _emailError = 'Please enter a valid email address.';
      isValid = false;
    } else {
      _emailError = null;
    }

    if (!isValid) {
      notifyListeners();
      return false;
    }

    _isLoading = true;
    notifyListeners();

    // Placeholder delay until registration API repository is connected.
    await Future<void>.delayed(const Duration(milliseconds: 400));

    _isLoading = false;
    notifyListeners();
    return true;
  }
}
