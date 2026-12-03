import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class DirectoryCategoriesRepository {
  Future<ApiResult<Object?>> directoryCategories(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
