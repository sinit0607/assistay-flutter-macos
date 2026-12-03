import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class AdminCategoriesRepository {
  Future<ApiResult<Object?>> adminCategories(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
