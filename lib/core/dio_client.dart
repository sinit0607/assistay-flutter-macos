import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:app_network/app_network.dart';

typedef DioClient = QDioClient;

/// A robust, stable, and easy-to-use Dio HTTP client implementation of [AppNetworkClient].
/// Headers the browser sets itself and forbids script from overriding.
/// See the fetch spec's forbidden request headers.
const Set<String> _browserControlledHeaders = {
  'accept-charset',
  'accept-encoding',
  'access-control-request-headers',
  'access-control-request-method',
  'connection',
  'content-length',
  'cookie',
  'cookie2',
  'date',
  'dnt',
  'expect',
  'host',
  'keep-alive',
  'origin',
  'referer',
  'te',
  'trailer',
  'transfer-encoding',
  'upgrade',
  'via',
  'user-agent',
};

class QDioClient implements AppNetworkClient {
  static QDioClient? _instance;

  /// Singleton access to the concrete client adapter.
  static QDioClient get instance {
    assert(_instance != null,
        'QDioClient must be initialized via init() before use.');
    return _instance!;
  }

  late final Dio _dio;

  // Configuration options for token, logging, response, and error handling
  static Future<String?> Function()? tokenProvider;
  static void Function(Response response)? responseHandler;
  static void Function(DioException error)? errorHandler;
  static void Function(String message, {String? label})? logger;
  static String? baseUrl;

  /// Initializes the client. This should be called once from the
  /// composition root (e.g. main.dart or di.dart) before setup.
  static void init({
    String? baseUrl,
    Future<String?> Function()? tokenProvider,
    void Function(Response response)? responseHandler,
    void Function(DioException error)? errorHandler,
    void Function(String message, {String? label})? logger,
    void Function()? onUnauthorized,
  }) {
    QDioClient.baseUrl = baseUrl;
    QDioClient.tokenProvider = tokenProvider;
    QDioClient.responseHandler = responseHandler;
    QDioClient.errorHandler = errorHandler;
    QDioClient.logger = logger;
    AppNetworkClient.onUnauthorized = onUnauthorized;

    _instance = QDioClient._internal();
  }

  QDioClient._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl ?? '',
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        validateStatus: (status) =>
            status != null && ((status >= 200 && status < 300) || status == 304),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Logging interceptor matching standard LogInterceptor
    _dio.interceptors.add(QQuietLogInterceptor(responseBody: true, requestBody: true));

    // Dynamic interceptor matching standard InterceptorsWrapper logic
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // If a custom baseUrl is set after initialization, apply it
          if (baseUrl != null && (options.baseUrl.isEmpty || options.baseUrl != baseUrl)) {
            options.baseUrl = baseUrl!;
          }

          final quiet = options.extra[kQQuietLog] == true;
          final headers = await _headers(quiet: quiet);
          options.headers.addAll(
            headers.headers ?? {'Content-Type': 'application/json'},
          );

          // Dynamically replace credential placeholders. CMS API definitions
          // spell these several ways ({{token}}, {{access_token}}, ...), and any
          // spelling we miss is sent to the server verbatim and comes back 401.
          final rawToken = await getRawToken(quiet: quiet);
          if (rawToken != null) {
            const tokenPlaceholders = [
              "{{token}}",
              "{{access_token}}",
              "{{bearer_token}}",
            ];
            options.headers.forEach((key, value) {
              if (value is! String) return;
              var resolved = value;
              for (final placeholder in tokenPlaceholders) {
                if (resolved.contains(placeholder)) {
                  resolved = resolved.replaceAll(placeholder, rawToken);
                }
              }
              if (!identical(resolved, value)) options.headers[key] = resolved;
            });
          }

          // Browsers own these headers and refuse to let script set them, so on
          // web every request logged three console errors. Dropping them there
          // keeps the console clean while native builds, where they are legal,
          // still send what the CMS defined.
          if (kIsWeb) {
            options.headers.removeWhere(
              (key, _) => _browserControlledHeaders.contains(key.toLowerCase()),
            );
          }

          if (!quiet) _logInfo(options.headers.toString(), label: "API headers");
          return handler.next(options);
        },
        onResponse: (response, handler) {
          if (responseHandler != null) {
            responseHandler!(response);
          }
          ReturnResponse.handler(response: response);
          return handler.next(response);
        },
        onError: (error, handler) {
          if (errorHandler != null) {
            errorHandler!(error);
          }
          try {
            ReturnResponse.handler(error: error);
          } catch (e) {
            return handler.next(
              DioException(
                requestOptions: error.requestOptions,
                response: error.response,
                type: error.type,
                error: e,
                stackTrace: error.stackTrace,
              ),
            );
          }
          return handler.next(error);
        },
      ),
    );
  }

  @override
  Dio get dio => _dio;

  Future<Options> _headers({bool quiet = false}) async {
    String? jwt = await getToken(quiet: quiet);
    return Options(
      headers: {'Authorization': jwt, 'Content-Type': 'application/json'}
        ..removeWhere((key, value) => value == null),
    );
  }

  Future<String?> getToken({bool quiet = false}) async {
    if (tokenProvider != null) {
      final token = await tokenProvider!();
      if (!quiet) _logInfo(token ?? "null", label: "Token");
      return token;
    }
    return null;
  }

  Future<String?> getRawToken({bool quiet = false}) async {
    String? token = await getToken(quiet: quiet);
    if (token != null && token.startsWith("Bearer ")) {
      return token.substring(7);
    }
    return token;
  }

  static void _logInfo(String message, {String? label}) {
    if (logger != null) {
      logger!(message, label: label);
    } else {
      if (kDebugMode) {
        debugPrint(label != null ? '[$label] $message' : message);
      }
    }
  }
}

/// Push (ORDER #37 P5): requests with `extra: {kQQuietLog: true}` (device registration) are not logged:
/// their body and headers carry the FCM and sign-in tokens.
const String kQQuietLog = 'ks_quiet_log';

class QQuietLogInterceptor extends LogInterceptor {
  QQuietLogInterceptor({super.requestBody, super.responseBody});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (options.extra[kQQuietLog] == true) {
      handler.next(options);
      return;
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (response.requestOptions.extra[kQQuietLog] == true) {
      handler.next(response);
      return;
    }
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.requestOptions.extra[kQQuietLog] == true) {
      handler.next(err);
      return;
    }
    super.onError(err, handler);
  }
}

/// POST through the app's network client (Bearer from tokenProvider) without any log line.
Future<void> qQuietPost(String path, Object? data) async {
  await QDioClient.instance.dio.post<dynamic>(path, data: data, options: Options(extra: const <String, Object?>{kQQuietLog: true}));
}
