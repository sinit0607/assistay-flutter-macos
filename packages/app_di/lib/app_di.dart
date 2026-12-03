import 'src/dependency_manager.dart';
import 'src/get_it_adapter.dart';

export 'src/dependency_manager.dart';

/// The global DI instance.
/// 
/// Note: Swap [GetItAdapter] with any other implementation (e.g., [RiverpodDIAdapter])
/// to change the underlying DI engine without modifying the application logic.
final DependencyManager di = GetItAdapter();
