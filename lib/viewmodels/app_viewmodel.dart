import 'package:flutter/foundation.dart';

/// Root application ViewModel for global app state.
class AppViewModel extends ChangeNotifier {
  bool _isInitialized = true;

  bool get isInitialized => _isInitialized;

  void setInitialized(bool value) {
    if (_isInitialized == value) return;
    _isInitialized = value;
    notifyListeners();
  }
}
