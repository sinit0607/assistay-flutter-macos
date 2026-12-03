import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class AdminUsersPostRepository {
  Future<ApiResult<Object?>> adminUsersPost(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
