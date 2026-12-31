import 'package:flutter/foundation.dart';

/// ViewModel for the Welcome screen actions.
class WelcomeViewModel extends ChangeNotifier {
  VoidCallback? _onGetStarted;
  VoidCallback? _onLogin;

  void bindNavigation({
    VoidCallback? onGetStarted,
    VoidCallback? onLogin,
  }) {
    _onGetStarted = onGetStarted;
    _onLogin = onLogin;
  }

  void handleGetStarted() {
    _onGetStarted?.call();
  }

  void handleLogin() {
    _onLogin?.call();
  }
}
