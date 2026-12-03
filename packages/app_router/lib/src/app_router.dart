import 'package:flutter/material.dart';

/// The core abstract router interface for decoupled navigation.
abstract class AppRouter {
  /// The underlying adapter-specific configuration (e.g., GoRouter, BeamerDelegate).
  /// Used to configure point of integration like `MaterialApp.router`.
  dynamic get config;

  /// Global key for context-less navigation.
  GlobalKey<NavigatorState> get navigatorKey;

  /// Adds a new page to the stack (Equivalent to push)
  void to(String path, {Object? data});

  /// Changes the navigation state/root (Equivalent to go/navigate)
  /// Useful for deep-links or switching modules
  void jump(String path, {Object? data});

  /// Replaces the current page with a new one
  void replace(String path, {Object? data});

  /// Adds a new page to the stack by name
  void toNamed(String name, {Map<String, String> pathParameters = const <String, String>{}, Map<String, dynamic> queryParameters = const <String, dynamic>{}, Object? data});

  /// Changes the navigation state by name
  void jumpNamed(String name, {Map<String, String> pathParameters = const <String, String>{}, Map<String, dynamic> queryParameters = const <String, dynamic>{}, Object? data});

  /// Replaces the current page with a new one by name
  void replaceNamed(String name, {Map<String, String> pathParameters = const <String, String>{}, Map<String, dynamic> queryParameters = const <String, dynamic>{}, Object? data});

  /// Goes back to the previous screen
  void back<T>([T? result]);

  /// State Reset" (Equivalent to popUntil or go)
  void reset(String path);
}
