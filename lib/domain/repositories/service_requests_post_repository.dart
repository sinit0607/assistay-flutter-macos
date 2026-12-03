import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class ServiceRequestsPostRepository {
  Future<ApiResult<Object?>> serviceRequestsPost(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
