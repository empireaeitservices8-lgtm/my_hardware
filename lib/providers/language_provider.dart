import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../helpers/sp_helper.dart';
import '_base.dart';

/// Manages the active application [Locale] with persistence and static context helper.
class LanguageProvider extends BaseProvider {
  Locale _locale = const Locale('en');

  Locale get locale => _locale;

  String get languageCode => _locale.languageCode;

  /// Static initializer helper to hydrate saved locale from a [BuildContext].
  static Future<void> initialize(BuildContext context) async {
    final provider = Provider.of<LanguageProvider>(context, listen: false);
    await provider.loadSavedLocale();
  }

  /// Loads persisted language code from SharedPreferences.
  Future<void> loadSavedLocale() async {
    final savedCode = await SPHelper.getLanguage();
    if (savedCode != null && savedCode.isNotEmpty) {
      _locale = Locale(savedCode);
      safeNotifyListeners();
    }
  }

  /// Updates and persists the current [Locale].
  Future<void> setLocale(Locale newLocale) async {
    if (_locale == newLocale) return;
    _locale = newLocale;
    await SPHelper.setLanguage(newLocale.languageCode);
    safeNotifyListeners();
  }

  /// Convenience setter using a language code string (e.g., `'en'`, `'hi'`).
  Future<void> setLanguageCode(String code) => setLocale(Locale(code));
}
