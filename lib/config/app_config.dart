import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

/// Global application configuration, navigator key, design dimensions,
/// and environment flags.
class AppConfig {
  AppConfig._();

  /// Global navigator key for navigation and context access without BuildContext.
  static final GlobalKey<NavigatorState> navKey = GlobalKey<NavigatorState>();

  /// Application display name.
  static const String appName = 'my_hardware';

  /// Base design canvas width for ScreenUtil.
  static const double designWidth = 440;

  /// Base design canvas height for ScreenUtil.
  static const double designHeight = 956;

  /// Base design size helper.
  static const Size designSize = Size(designWidth, designHeight);

  /// Environment flags.
  static const bool isProduction = bool.fromEnvironment(
    'IS_PRODUCTION',
    defaultValue: kReleaseMode,
  );
  static const bool isStaging = bool.fromEnvironment(
    'IS_STAGING',
    defaultValue: false,
  );
  static const bool isDevelopment = !isProduction && !isStaging;
  static const bool enableApiLogging = kDebugMode;

  /// Default network timeout in seconds.
  static const int apiTimeoutSeconds = 30;
}
