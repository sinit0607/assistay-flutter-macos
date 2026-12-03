import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class AdminRoomsGetRepository {
  Future<ApiResult<Object?>> adminRoomsGet(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
