/// The core contract for dependency injection management.
abstract class DependencyManager {
  /// Registers a pre-existing [instance]. (Created immediately)
  void singleton<T extends Object>(T instance);

  /// Registers a [builder] that creates the instance only when first requested.
  void lazySingleton<T extends Object>(T Function() builder);

  /// Registers a [builder] that creates a new instance every time it is requested.
  void factory<T extends Object>(T Function() builder);

  /// Retrieves the instance of type [T].
  T get<T extends Object>();

  /// Alias for [get] to allow syntax: di<MyService>()
  T call<T extends Object>() => get<T>();

  /// Clears a specific instance of type [T] from the container.
  void dispose<T extends Object>();

  /// Wipes the entire DI container.
  void reset();
}
