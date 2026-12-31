import 'dart:async';

import 'package:flutter/foundation.dart';

/// ViewModel managing OTP digits, resend countdown timer, and verification state.
class OtpVerificationViewModel extends ChangeNotifier {
  static const int otpLength = 4;
  static const int initialCountdownSeconds = 30;

  Timer? _timer;
  String _phoneNumber = '';
  String _otp = '';
  int _secondsRemaining = initialCountdownSeconds;
  String? _errorMessage;
  bool _isLoading = false;

  String get phoneNumber => _phoneNumber;
  String get otp => _otp;
  int get secondsRemaining => _secondsRemaining;
  bool get canResend => _secondsRemaining == 0;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;

  /// Formats e.g. `+91 9876543210` into `+91 ••••• •3210`.
  String get maskedPhoneNumber {
    final trimmed = _phoneNumber.trim();
    if (trimmed.isEmpty) return '+91 ••••• •3210';

    final parts = trimmed.split(RegExp(r'\s+'));
    final countryCode = parts.first.startsWith('+') ? parts.first : '+91';
    final digits = parts.length > 1
        ? parts.sublist(1).join().replaceAll(RegExp(r'\D'), '')
        : trimmed.replaceAll(RegExp(r'\D'), '');

    if (digits.length >= 4) {
      final lastFour = digits.substring(digits.length - 4);
      return '$countryCode ••••• •$lastFour';
    }
    return trimmed;
  }

  /// Formats remaining seconds as `00:SS`.
  String get formattedCountdown {
    final secs = _secondsRemaining.toString().padLeft(2, '0');
    return '00:$secs';
  }

  void initSession(String fullPhoneNumber) {
    _phoneNumber = fullPhoneNumber;
    _otp = '';
    _errorMessage = null;
    _isLoading = false;
    _startCountdown();
  }

  void updateOtp(String value) {
    _otp = value;
    if (_errorMessage != null) {
      _errorMessage = null;
    }
    notifyListeners();
  }

  void resendOtp() {
    if (!canResend) return;
    _errorMessage = null;
    _startCountdown();
  }

  void _startCountdown() {
    _timer?.cancel();
    _secondsRemaining = initialCountdownSeconds;
    notifyListeners();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining <= 1) {
        _secondsRemaining = 0;
        timer.cancel();
      } else {
        _secondsRemaining--;
      }
      notifyListeners();
    });
  }

  /// Validates the 6-digit OTP and performs verification.
  Future<bool> verifyOtp() async {
    if (_otp.length < otpLength) {
      _errorMessage = 'Please enter the complete 4-digit OTP.';
      notifyListeners();
      return false;
    }

    _errorMessage = null;
    _isLoading = true;
    notifyListeners();

    // Placeholder delay until OTP verification API repository is connected.
    await Future<void>.delayed(const Duration(milliseconds: 400));

    _isLoading = false;
    notifyListeners();
    return true;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
