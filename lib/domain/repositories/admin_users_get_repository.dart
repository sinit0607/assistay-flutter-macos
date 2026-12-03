import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class AdminUsersGetRepository {
  Future<ApiResult<Object?>> adminUsersGet(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
