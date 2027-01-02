import 'package:flutter/foundation.dart';

import '../helpers/sp_helper.dart';

/// Mixin providing a reactive loading indicator state for providers/view models.
mixin MixinProgressProvider on ChangeNotifier {
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  set isLoading(bool value) {
    if (_isLoading == value) return;
    _isLoading = value;
    notifyListeners();
  }
}

/// Mixin providing quick access to persisted API context (token, language, tenant).
mixin MixinAPIProvider {
  Future<String?> getAuthToken() => SPHelper.getToken();

  Future<String> getLanguageCode() async =>
      (await SPHelper.getLanguage()) ?? 'en';

  Future<String?> getTenantId() => SPHelper.getTenant();

  Future<Map<String, String>> getApiContextHeaders() async {
    final token = await getAuthToken();
    final language = await getLanguageCode();
    final tenant = await getTenantId();

    return <String, String>{
      'Accept-Language': language,
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
      if (tenant != null && tenant.isNotEmpty) 'X-Tenant-ID': tenant,
    };
  }
}
