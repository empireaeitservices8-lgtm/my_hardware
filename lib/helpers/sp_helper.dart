import 'package:shared_preferences/shared_preferences.dart';

import '../utils/sp_keys.dart';

/// SharedPreferences wrapper for reading, writing, and clearing app session data.
class SPHelper {
  SPHelper._();

  static SharedPreferences? _prefs;

  /// Ensures SharedPreferences instance is initialized and cached.
  static Future<SharedPreferences> get instance async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  /// Explicitly initialize during app startup if desired.
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // ---------------------------------------------------------------------------
  // Generic getters / setters
  // ---------------------------------------------------------------------------

  static Future<bool> setString(String key, String value) async {
    final prefs = await instance;
    return prefs.setString(key, value);
  }

  static Future<String?> getString(String key) async {
    final prefs = await instance;
    return prefs.getString(key);
  }

  static Future<bool> setBool(String key, bool value) async {
    final prefs = await instance;
    return prefs.setBool(key, value);
  }

  static Future<bool?> getBool(String key) async {
    final prefs = await instance;
    return prefs.getBool(key);
  }

  static Future<bool> setInt(String key, int value) async {
    final prefs = await instance;
    return prefs.setInt(key, value);
  }

  static Future<int?> getInt(String key) async {
    final prefs = await instance;
    return prefs.getInt(key);
  }

  static Future<bool> remove(String key) async {
    final prefs = await instance;
    return prefs.remove(key);
  }

  // ---------------------------------------------------------------------------
  // Auth & Session helpers
  // ---------------------------------------------------------------------------

  static Future<bool> setToken(String token) => setString(SPKeys.keyToken, token);

  static Future<String?> getToken() => getString(SPKeys.keyToken);

  static Future<bool> setRole(String role) => setString(SPKeys.keyRole, role);

  static Future<String?> getRole() => getString(SPKeys.keyRole);

  static Future<bool> setLanguage(String languageCode) =>
      setString(SPKeys.keyLanguage, languageCode);

  static Future<String?> getLanguage() => getString(SPKeys.keyLanguage);

  static Future<bool> setTenant(String tenant) =>
      setString(SPKeys.keyTenant, tenant);

  static Future<String?> getTenant() => getString(SPKeys.keyTenant);

  static Future<bool> setUserId(String userId) =>
      setString(SPKeys.keyUserId, userId);

  static Future<String?> getUserId() => getString(SPKeys.keyUserId);

  static Future<bool> setIsLoggedIn(bool value) =>
      setBool(SPKeys.keyIsLoggedIn, value);

  static Future<bool> getIsLoggedIn() async =>
      (await getBool(SPKeys.keyIsLoggedIn)) ?? false;

  /// Clears user session keys while preserving non-session preferences (e.g. theme/language).
  static Future<void> clearSession() async {
    final prefs = await instance;
    await Future.wait([
      prefs.remove(SPKeys.keyToken),
      prefs.remove(SPKeys.keyRefreshToken),
      prefs.remove(SPKeys.keyRole),
      prefs.remove(SPKeys.keyUserId),
      prefs.remove(SPKeys.keyTenant),
      prefs.remove(SPKeys.keyIsLoggedIn),
    ]);
  }

  /// Clears all persisted SharedPreferences keys.
  static Future<bool> clearAll() async {
    final prefs = await instance;
    return prefs.clear();
  }
}
