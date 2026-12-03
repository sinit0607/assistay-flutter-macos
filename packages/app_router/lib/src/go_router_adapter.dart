import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'app_router.dart';
import 'router_observer.dart';
import 'app_route.dart';

/// A concrete implementation of [AppRouter] utilizing `go_router`.
class GoRouterAdapter implements AppRouter {
  static GoRouterAdapter? _instance;

  /// Singleton access to the router adapter. Must be initialized via [init] first.
  static GoRouterAdapter get instance {
    assert(_instance != null,
        'GoRouterAdapter must be initialized via init() before use.');
    return _instance!;
  }

  @override
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  late final GoRouter _router;

  /// Initializes the routing engine. This should be called once from the
  /// composition root (e.g. main.dart) with the app's specific routes.
  static void init({
    String initialLocation = '/',
    required List<AppRouteBase> routes,
    List<NavigatorObserver> observers = const [],
    Widget Function(BuildContext, AppRouterState)? errorBuilder,
    Future<String?> Function(BuildContext, AppRouterState)? redirect,
  }) {
    GoRouter.optionURLReflectsImperativeAPIs = true;
    _instance = GoRouterAdapter._(
      initialLocation: initialLocation,
      routes: routes,
      observers: observers,
      errorBuilder: errorBuilder,
      redirect: redirect,
    );
  }

  GoRouterAdapter._({
    required String initialLocation,
    required List<AppRouteBase> routes,
    List<NavigatorObserver> observers = const [],
    Widget Function(BuildContext, AppRouterState)? errorBuilder,
    Future<String?> Function(BuildContext, AppRouterState)? redirect,
  }) {
    _router = GoRouter(
      navigatorKey: navigatorKey, // Crucial for context-less navigation
      initialLocation: initialLocation,
      // The built-in lifecycle logger plus any app-supplied observers (e.g. the
      // QForm route observer that clears a form when its page is navigated away).
      observers: [AppRouterObserver(), ...observers],
      routes: _mapRoutes(routes),
      redirect: redirect == null
          ? null
          : (context, state) => redirect(context, _mapState(state)),
      errorBuilder: errorBuilder == null
          ? (context, state) => Scaffold(
                body: Center(
                    child:
                        Text('Page not found (404): ${state.uri.toString()}')),
              )
          : (context, state) => errorBuilder(context, _mapState(state)),
    );
  }

  List<RouteBase> _mapRoutes(
    List<AppRouteBase> routes, [
    Widget Function(BuildContext, AppRouterState, Widget child)? parentLayout,
  ]) {
    final List<RouteBase> mapped = [];
    for (final e in routes) {
      if (e is AppRoute) {
        mapped.add(
          GoRoute(
            path: e.path,
            name: e.name,
            routes: _mapRoutes(e.routes, parentLayout),
            pageBuilder: (e.builder == null && e.pageBuilder == null)
                ? null
                : (context, state) {
                    final appState = _mapState(state);
                    Widget page = e.builder != null
                        ? e.builder!(context, appState)
                        : const SizedBox.shrink();
                    if (e.pageBuilder != null) {
                      page = e.pageBuilder!(context, appState, page);
                    }
                    if (parentLayout != null) {
                      page = parentLayout(context, appState, page);
                    }
                    return NoTransitionPage(
                      key: state.pageKey,
                      name: state.name ?? state.path,
                      arguments: <String, String>{
                        ...state.pathParameters,
                        ...state.uri.queryParameters,
                      },
                      restorationId: state.pageKey.value,
                      child: page,
                    );
                  },
          ),
        );
      } else if (e is AppLayoutRoute) {
        Widget Function(BuildContext, AppRouterState, Widget child)? combinedLayout;
        if (parentLayout != null && e.builder != null) {
          combinedLayout = (context, state, child) =>
              parentLayout(context, state, e.builder!(context, state, child));
        } else {
          combinedLayout = e.builder ?? parentLayout;
        }
        mapped.addAll(_mapRoutes(e.routes, combinedLayout));
      } else {
        throw UnimplementedError('Route type not mapped: ${e.runtimeType}');
      }
    }
    return mapped;
  }

  AppRouterState _mapState(GoRouterState state) {
    return AppRouterState(
      pathParameters: state.pathParameters,
      queryParameters: state.uri.queryParameters,
      data: state.extra,
      name: state.name,
      path: state.path,
      fullPath: state.fullPath,
    );
  }

  @override
  get config => _router;

  @override
  void to(String path, {Object? data}) {
    // Equivalent to push: Adds to the stack context-lessly
    _router.push(path, extra: data);
  }

  @override
  void jump(String path, {Object? data}) {
    // Equivalent to go: Declarative jump/Deep-link behavior context-lessly
    _router.go(path, extra: data);
  }

  @override
  void replace(String path, {Object? data}) {
    // Equivalent to replace: Swaps the current top of the stack context-lessly
    _router.replace(path, extra: data);
  }

  @override
  void toNamed(
    String name, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, dynamic> queryParameters = const <String, dynamic>{},
    Object? data,
  }) {
    _router.pushNamed(
      name,
      pathParameters: pathParameters,
      queryParameters: queryParameters,
      extra: data,
    );
  }

  @override
  void jumpNamed(
    String name, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, dynamic> queryParameters = const <String, dynamic>{},
    Object? data,
  }) {
    _router.goNamed(
      name,
      pathParameters: pathParameters,
      queryParameters: queryParameters,
      extra: data,
    );
  }

  @override
  void replaceNamed(
    String name, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, dynamic> queryParameters = const <String, dynamic>{},
    Object? data,
  }) {
    _router.replaceNamed(
      name,
      pathParameters: pathParameters,
      queryParameters: queryParameters,
      extra: data,
    );
  }

  @override
  void back<T>([T? result]) {
    // Equivalent to pop: Moves back in history context-lessly
    if (_router.canPop()) {
      _router.pop(result);
    }
  }

  @override
  void reset(String path) {
    // In GoRouter, calling 'go' to a specific path effectively
    // resets the stack to that location's configuration.
    _router.go(path);
  }
}
