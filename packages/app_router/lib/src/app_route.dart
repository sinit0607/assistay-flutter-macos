import 'package:flutter/widgets.dart';

/// The base class for all routes in the application.
abstract class AppRouteBase {
  const AppRouteBase();
}

/// A standard route definition that maps a path to a builder.
class AppRoute extends AppRouteBase {
  final String path;
  final String? name;
  final Widget Function(BuildContext, AppRouterState)? builder;
  final Widget Function(BuildContext, AppRouterState, Widget)? pageBuilder;
  final List<AppRouteBase> routes;

  const AppRoute({
    required this.path,
    this.name,
    this.builder,
    this.pageBuilder,
    this.routes = const [],
  });
}

/// A layout route definition for rendering a UI component (like BottomNavigationBar) around child routes.
class AppLayoutRoute extends AppRouteBase {
  final Widget Function(BuildContext, AppRouterState, Widget child)? builder;
  final List<AppRouteBase> routes;

  const AppLayoutRoute({
    this.builder,
    this.routes = const [],
  });
}

/// Holds the current state of the router (parameters, path, extras).
/// Passed to route builders to extract path variables or extra payloads.
class AppRouterState {
  final Map<String, String> pathParameters;
  final Map<String, String> queryParameters;
  final Object? data;
  final String? name;
  final String? path;
  final String? fullPath;

  const AppRouterState({
    this.pathParameters = const {},
    this.queryParameters = const {},
    this.data,
    this.name,
    this.path,
    this.fullPath,
  });
}
