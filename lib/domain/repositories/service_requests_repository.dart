import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class ServiceRequestsRepository {
  Future<ApiResult<Object?>> serviceRequests(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
