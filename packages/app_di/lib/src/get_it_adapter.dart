import 'package:get_it/get_it.dart';
import 'dependency_manager.dart';

/// A concrete implementation of [DependencyManager] utilizing `get_it`.
class GetItAdapter extends DependencyManager {
  final _getIt = GetIt.instance;

  @override
  void singleton<T extends Object>(T instance) {
    _getIt.registerSingleton<T>(instance);
  }

  @override
  void lazySingleton<T extends Object>(T Function() builder) {
    _getIt.registerLazySingleton<T>(builder);
  }

  @override
  void factory<T extends Object>(T Function() builder) {
    _getIt.registerFactory<T>(builder);
  }

  @override
  T get<T extends Object>() => _getIt<T>();

  @override
  void dispose<T extends Object>() {
    // Unregisters the instance so it can be re-created later
    _getIt.unregister<T>();
  }

  @override
  void reset() {
    // Completely clears all registered types and instances
    _getIt.reset();
  }
}
