import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class RequestsIdGetRepository {
  Future<ApiResult<Object?>> requestsIdGet(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
