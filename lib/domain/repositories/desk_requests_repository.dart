import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class DeskRequestsRepository {
  Future<ApiResult<Object?>> deskRequests(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
