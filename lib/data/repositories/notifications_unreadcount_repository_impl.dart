import 'dart:convert';
import 'package:app_di/app_di.dart';
import 'package:app_network/app_network.dart';
import 'package:dio/dio.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../../domain/repositories/notifications_unreadcount_repository.dart';

class NotificationsUnreadcountRepositoryImpl implements NotificationsUnreadcountRepository {
  @override
  Future<ApiResult<Object?>> notificationsUnreadcount(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) async {
    var url = dynamicUrl ?? "{{baseUrl}}/me/notifications/unread-count";
    if (payload is Map<String, dynamic> && payload.isNotEmpty) {
      final uri = Uri.parse(url);
      final newQueryParameters = Map<String, dynamic>.from(uri.queryParameters);
      payload.forEach((key, value) {
        if (value != null) {
          newQueryParameters[key] = value.toString();
        }
      });
      newQueryParameters['_t'] = DateTime.now().millisecondsSinceEpoch.toString();
      url = uri.replace(queryParameters: newQueryParameters).toString();
    } else {
      final uri = Uri.parse(url);
      final newQueryParameters = Map<String, dynamic>.from(uri.queryParameters);
      newQueryParameters['_t'] = DateTime.now().millisecondsSinceEpoch.toString();
      url = uri.replace(queryParameters: newQueryParameters).toString();
    }
    final mergedHeaders = <String, dynamic>{
      ...({
        "Authorization": "Bearer {{token}}"
      }),
      ...?(headers),
    };
    try {
      final response = await di.get<NetworkCalls>().performGet(
      url,
      headers: mergedHeaders,
    );
      // The generated blocs read this as a wrapper: result['statusCode'] for the
      // gate and result['data'][...] for the payload. Handing back the bare body
      // left statusCode null, so the == 200 check was false and the success
      // branch never ran — every table stayed empty while the request itself
      // succeeded.
      return ApiSuccess<Object?>(
        {
          'statusCode': (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! <= 304)
              ? 200
              : response.statusCode,
          'data': response.data,
        },
        statusCode: response.statusCode,
      );
    } catch (error, stackTrace) {
      dynamic errBody;
      int? statusCode;
      if (error is DioException) {
        statusCode = error.response?.statusCode;
        errBody = error.response?.data;
        if (error.error is AppException) {
          final appEx = error.error as AppException;
          statusCode ??= appEx.statusCode;
          errBody ??= appEx.message;
        }
      } else if (error is AppException) {
        statusCode = error.statusCode;
        errBody = error.message;
      }
      if (errBody != null) {
        if (errBody is String && errBody.trim().startsWith('{')) {
          try {
            errBody = jsonDecode(errBody);
          } catch (_) {}
        }
        final dataPayload = (errBody is Map && errBody['data'] != null)
            ? errBody['data']
            : errBody;
        final wrappedError = errBody is Map<String, dynamic>
            ? <String, dynamic>{
                'statusCode': statusCode,
                ...errBody,
                'data': dataPayload,
              }
            : {
                'statusCode': statusCode,
                'data': errBody,
              };
        return ApiFailure<Object?>(
          message: error.toString(),
          error: wrappedError,
          stackTrace: stackTrace,
          statusCode: statusCode,
        );
      }
      return ApiFailure<Object?>(
        message: error.toString(),
        error: error,
        stackTrace: stackTrace,
        statusCode: statusCode,
      );
    }
  }
}
