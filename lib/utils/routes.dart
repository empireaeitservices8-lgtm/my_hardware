import 'package:material_ui/material_ui.dart';

import 'connection_failed_screen.dart';

/// Centralized route names. Plug feature routes in here as modules are created.
class AppRouteNames {
  AppRouteNames._();

  static const String initial = '/';
  static const String connectionFailed = '/connection-failed';
}

/// Static named route table ready for feature screens.
Map<String, WidgetBuilder> appRoutes() => <String, WidgetBuilder>{
      AppRouteNames.connectionFailed: (_) => const ConnectionFailedScreen(),
    };

/// Centralized route generator using a smooth [FadeTransition] [PageRouteBuilder].
Route<dynamic>? onAppGenerateRoute(RouteSettings settings) {
  final routes = appRoutes();
  final builder = routes[settings.name];

  if (builder != null) {
    return buildFadeRoute(
      builder: builder,
      settings: settings,
    );
  }

  return null;
}

/// Helper to create a consistent [FadeTransition] route for dynamic navigation.
PageRouteBuilder<T> buildFadeRoute<T>({
  required WidgetBuilder builder,
  RouteSettings? settings,
  Duration duration = const Duration(milliseconds: 240),
}) {
  return PageRouteBuilder<T>(
    settings: settings,
    transitionDuration: duration,
    reverseTransitionDuration: duration,
    pageBuilder: (context, animation, secondaryAnimation) => builder(context),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: CurvedAnimation(
          parent: animation,
          curve: Curves.easeInOut,
        ),
        child: child,
      );
    },
  );
}
