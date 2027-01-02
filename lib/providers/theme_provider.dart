import 'package:material_ui/material_ui.dart';

import '../helpers/sp_helper.dart';
import '../utils/sp_keys.dart';
import '_base.dart';

/// Manages application [ThemeMode] with persistence in SharedPreferences.
class ThemeProvider extends BaseProvider {
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  /// Loads persisted theme preference if present.
  Future<void> loadThemeMode() async {
    final saved = await SPHelper.getString(SPKeys.keyThemeMode);
    switch (saved) {
      case 'dark':
        _themeMode = ThemeMode.dark;
        break;
      case 'system':
        _themeMode = ThemeMode.system;
        break;
      case 'light':
      default:
        _themeMode = ThemeMode.light;
        break;
    }
    safeNotifyListeners();
  }

  /// Updates and persists the current [ThemeMode].
  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    await SPHelper.setString(SPKeys.keyThemeMode, mode.name);
    safeNotifyListeners();
  }

  /// Toggles between light and dark modes.
  Future<void> toggleTheme() =>
      setThemeMode(isDarkMode ? ThemeMode.light : ThemeMode.dark);
}
