import 'package:flutter/foundation.dart';

/// Base ChangeNotifier foundation with safe disposal tracking.
abstract class BaseProvider extends ChangeNotifier {
  bool _disposed = false;

  bool get isDisposed => _disposed;

  /// Safely notifies listeners only if this provider has not been disposed.
  void safeNotifyListeners() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
