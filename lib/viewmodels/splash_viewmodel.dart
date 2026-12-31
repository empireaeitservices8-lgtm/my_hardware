import 'dart:async';

import 'package:flutter/foundation.dart';

/// ViewModel responsible for splash screen initialization and completion state.
class SplashViewModel extends ChangeNotifier {
  static const Duration splashDuration = Duration(milliseconds: 2400);
  static const int _totalSteps = 48;

  Timer? _timer;
  double _progress = 0.0;
  bool _isCompleted = false;
  bool _hasStarted = false;

  double get progress => _progress;
  bool get isCompleted => _isCompleted;

  /// Starts the splash initialization sequence once.
  void startSplash() {
    if (_hasStarted) return;
    _hasStarted = true;

    final stepInterval = Duration(
      milliseconds: splashDuration.inMilliseconds ~/ _totalSteps,
    );

    int currentStep = 0;
    _timer = Timer.periodic(stepInterval, (timer) {
      currentStep++;
      _progress = (currentStep / _totalSteps).clamp(0.0, 1.0);
      notifyListeners();

      if (currentStep >= _totalSteps) {
        timer.cancel();
        _isCompleted = true;
        notifyListeners();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
