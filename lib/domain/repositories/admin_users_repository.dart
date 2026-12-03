import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class AdminUsersRepository {
  Future<ApiResult<Object?>> adminUsers(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
