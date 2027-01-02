import 'package:flutter/foundation.dart';

import '_mixins.dart';

/// Base abstract ViewModel to be extended by every feature ViewModel.
abstract class ViewModel extends ChangeNotifier with MixinProgressProvider {
  bool _disposed = false;

  bool get isDisposed => _disposed;

  /// Optional lifecycle hook called when the screen initializes.
  Future<void> init() async {}

  /// Safely notifies listeners if the ViewModel is still mounted.
  void safeNotifyListeners() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void notifyListeners() {
    if (!_disposed) {
      super.notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
