import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class AdminCategoriesPostRepository {
  Future<ApiResult<Object?>> adminCategoriesPost(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
