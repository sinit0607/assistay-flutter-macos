import 'package:dio/dio.dart';

/// An abstract contract interface for decoupled network request execution.
abstract class NetworkCalls {
  Future<Response> performGet(
    String url, {
    void Function(int, int)? onReceiveProgress,
    Map<String, dynamic>? headers,
    CancelToken? cancelToken,
  });

  Future<Response> performPost(
    String url,
    dynamic bodyData, {
    void Function(int, int)? onReceiveProgress,
    Map<String, dynamic>? headers,
    CancelToken? cancelToken,
  });

  Future<Response> performDelete(
    String url,
    dynamic bodyData, {
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
  });

  Future<Response> performPut(
    String url,
    dynamic bodyData, {
    void Function(int, int)? onReceiveProgress,
    Map<String, dynamic>? headers,
    CancelToken? cancelToken,
  });

  Future<Response> performPatch(
    String url,
    dynamic bodyData, {
    void Function(int, int)? onReceiveProgress,
    Map<String, dynamic>? headers,
    CancelToken? cancelToken,
  });

  Future<Response> performMultipart(
    String url,
    dynamic bodyData, {
    void Function(int p1, int p2)? onReceiveProgress,
    void Function(int p1, int p2)? onSendProgress,
    Map<String, dynamic>? headers,
    CancelToken? cancelToken,
  });
}
