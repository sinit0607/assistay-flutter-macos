import 'package:app_di/app_di.dart';
import 'package:app_router/app_router.dart';
import 'package:app_network/app_network.dart';
import 'dio_client.dart';
import '../state/app/app_bloc.dart';
import '../state/app_constants/app_constants_bloc.dart';

/// Registers all application-wide dependencies.
void setupDependencies() {
  // Register Blocs in the DI container
  di.singleton<AppBloc>(AppBloc());
  di.singleton<AppConstantsBloc>(AppConstantsBloc());

  // Initialize QDioClient
  QDioClient.init(
    baseUrl: '', // Provide baseUrl here if configured
    tokenProvider: () async {
      try {
        final dynamicState = di<AppBloc>().state as dynamic;
        final token = dynamicState.token;
        if (token != null && token.isNotEmpty) {
          return token.startsWith("Bearer ") ? token : "Bearer $token";
        }
      } catch (_) {}
      return null;
    },
    onUnauthorized: () {
      // Handle unauthorized errors (e.g., clear session, logout user)
    },
  );

  // Initialize QNetworkCalls
  QNetworkCalls.init(QDioClient.instance);

  // Register the Router. We register it as the interface [AppRouter]
  // but provide the concrete [GoRouterAdapter] instance.
  di.singleton<AppRouter>(GoRouterAdapter.instance);

  // Register network dependencies in the DI container
  di.singleton<AppNetworkClient>(QDioClient.instance);
  di.singleton<NetworkCalls>(QNetworkCalls.instance);
}
