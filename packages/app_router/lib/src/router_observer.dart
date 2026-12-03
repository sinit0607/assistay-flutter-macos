import 'package:flutter/material.dart';

/// A custom navigator observer to listen to push/pop lifecycle events.
class AppRouterObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    debugPrint(
        'AppRouterObserver: didPush ${route.settings.name ?? route.settings.name}');
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    debugPrint(
        'AppRouterObserver: didPop ${route.settings.name ?? route.settings.name}');
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    debugPrint('AppRouterObserver: didReplace ${newRoute?.settings.name}');
  }
}
