import 'package:dio/dio.dart';
import 'app_network_client.dart';
import 'network_calls.dart';
import 'exceptions.dart';
import 'strings.dart';
import 'app_logs.dart';

/// A concrete implementation of [NetworkCalls] utilizing Dio.
class QNetworkCalls implements NetworkCalls {
  final AppNetworkClient networkClient;

  QNetworkCalls(this.networkClient);

  static QNetworkCalls? _instance;

  /// Singleton access to the concrete network calls instance.
  static QNetworkCalls get instance {
    assert(_instance != null,
        'QNetworkCalls must be initialized via init() before use.');
    return _instance!;
  }

  /// Initializes the concrete network calls instance.
  static void init(AppNetworkClient client) {
    _instance = QNetworkCalls(client);
  }

  //============================================================================
  //  **   Get Method   **
  //============================================================================

  @override
  Future<Response> performGet(
    String url, {
    void Function(int, int)? onReceiveProgress,
    Map<String, dynamic>? headers,
    CancelToken? cancelToken,
  }) async {
    return performRequest(
      () async => await networkClient.dio.get(
        url,
        onReceiveProgress: onReceiveProgress,
        options: Options(headers: headers),
        cancelToken: cancelToken,
      ),
    );
  }

  //============================================================================
  //  **   Post Method   **
  //============================================================================

  @override
  Future<Response> performPost(
    String url,
    dynamic bodyData, {
    void Function(int, int)? onReceiveProgress,
    Map<String, dynamic>? headers,
    CancelToken? cancelToken,
  }) async {
    return performRequest(
      () async => await networkClient.dio.post(
        url,
        data: _jsonSafe(bodyData),
        options: Options(headers: headers),
        onReceiveProgress: onReceiveProgress,
        cancelToken: cancelToken,
      ),
    );
  }

  //============================================================================
  //  **   Delete Method   **
  //============================================================================

  @override
  Future<Response> performDelete(
    String url,
    dynamic bodyData, {
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
  }) async {
    return performRequest(
      () async => await networkClient.dio.delete(
        url,
        data: _jsonSafe(bodyData),
        options: Options(headers: headers),
        cancelToken: cancelToken,
      ),
    );
  }

  //============================================================================
  //  **   Put Method   **
  //============================================================================

  @override
  Future<Response> performPut(
    String url,
    dynamic bodyData, {
    void Function(int, int)? onReceiveProgress,
    Map<String, dynamic>? headers,
    CancelToken? cancelToken,
  }) async {
    return performRequest(
      () async => await networkClient.dio.put(
        url,
        data: _jsonSafe(bodyData),
        options: Options(headers: headers),
        onReceiveProgress: onReceiveProgress,
        cancelToken: cancelToken,
      ),
    );
  }

  //============================================================================
  //  **   Patch Method   **
  //============================================================================

  @override
  Future<Response> performPatch(
    String url,
    dynamic bodyData, {
    void Function(int, int)? onReceiveProgress,
    Map<String, dynamic>? headers,
    CancelToken? cancelToken,
  }) async {
    return performRequest(
      () async => await networkClient.dio.patch(
        url,
        data: _jsonSafe(bodyData),
        options: Options(headers: headers),
        onReceiveProgress: onReceiveProgress,
        cancelToken: cancelToken,
      ),
    );
  }

  //============================================================================
  //  **   MultiPart Method   **
  //============================================================================

  @override
  Future<Response> performMultipart(
    String url,
    bodyData, {
    void Function(int p1, int p2)? onReceiveProgress,
    void Function(int p1, int p2)? onSendProgress,
    Map<String, dynamic>? headers,
    CancelToken? cancelToken,
  }) {
    return performRequest(
      () async => await networkClient.dio.post(
        url,
        data: FormData.fromMap(bodyData),
        onSendProgress: onSendProgress,
        options: Options(headers: headers),
        onReceiveProgress: onReceiveProgress,
        cancelToken: cancelToken,
      ),
    );
  }

  Future<Response> performRequest(Future<Response> Function() request) async {
    try {
      final response = await request();
      if (response.data is Map && response.data["errors"] != null) {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          error: response.data,
          type: DioExceptionType.badResponse,
        );
      }
      return response;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError) {
        Log.e(FetchDataException(ExceptionPrefix.noInternetMsg));
        throw ExceptionPrefix.noInternetMsg;
      }
      rethrow;
    }
  }

  /// Makes a request body JSON-encodable the way JavaScript's JSON.stringify
  /// does in the React export: a DateTime becomes its ISO-8601 UTC string
  /// (`2026-10-05T09:20:40.125Z`, same as `Date.toJSON()`).
  ///
  /// Date states are typed DateTime and the generated blocs put them straight
  /// into the payload map. Dio's encoder cannot serialize a DateTime and threw
  /// "Converting object to an encodable object failed: Instance of 'DateTime'"
  /// before the request was sent. Maps and lists are walked so nested values
  /// are covered; anything else (FormData, strings, numbers) passes untouched.
  static dynamic _jsonSafe(dynamic value) {
    if (value is DateTime) return value.toUtc().toIso8601String();
    if (value is Map) {
      return value.map((key, v) => MapEntry(key, _jsonSafe(v)));
    }
    if (value is List) return value.map(_jsonSafe).toList();
    return value;
  }
}
