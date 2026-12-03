import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class CategoriesIdPatchRepository {
  Future<ApiResult<Object?>> categoriesIdPatch(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
