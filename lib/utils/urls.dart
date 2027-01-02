import '../helpers/url_helpers.dart';

/// Centralized API endpoint constants built on [UrlHelpers.baseURL].
class AppUrls {
  AppUrls._();

  static String get baseUrl => UrlHelpers.baseURL;

  // Auth endpoints
  static String get login => '$baseUrl/auth/login';
  static String get register => '$baseUrl/auth/register';
  static String get verifyOtp => '$baseUrl/auth/verify-otp';
  static String get refreshToken => '$baseUrl/auth/refresh-token';
  static String get logout => '$baseUrl/auth/logout';

  // Profile endpoints
  static String get profile => '$baseUrl/users/profile';
  static String get updateFcmToken => '$baseUrl/users/fcm-token';
}
