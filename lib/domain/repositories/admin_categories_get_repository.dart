import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class AdminCategoriesGetRepository {
  Future<ApiResult<Object?>> adminCategoriesGet(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
