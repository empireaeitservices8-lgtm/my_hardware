import '../config/app_config.dart';

/// Base API and media URL configuration.
class UrlHelpers {
  UrlHelpers._();

  static const String _devBaseUrl = 'https://dev-api.example.com/api/v1';
  static const String _stagingBaseUrl = 'https://staging-api.example.com/api/v1';
  static const String _prodBaseUrl = 'https://api.example.com/api/v1';

  static const String _devMediaUrl = 'https://dev-cdn.example.com';
  static const String _stagingMediaUrl = 'https://staging-cdn.example.com';
  static const String _prodMediaUrl = 'https://cdn.example.com';

  /// Active base API URL based on current environment.
  static String get baseURL {
    if (AppConfig.isProduction) return _prodBaseUrl;
    if (AppConfig.isStaging) return _stagingBaseUrl;
    return _devBaseUrl;
  }

  /// Active base media/CDN URL based on current environment.
  static String get mediaBaseURL {
    if (AppConfig.isProduction) return _prodMediaUrl;
    if (AppConfig.isStaging) return _stagingMediaUrl;
    return _devMediaUrl;
  }

  /// Resolves a relative or absolute media path into a full URL.
  static String resolveMediaUrl(String? path) {
    if (path == null || path.trim().isEmpty) return '';
    final trimmed = path.trim();
    if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
      return trimmed;
    }
    final normalizedPath = trimmed.startsWith('/') ? trimmed : '/$trimmed';
    return '$mediaBaseURL$normalizedPath';
  }
}
