import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/categories_id_patch_repository.dart';

class CategoriesIdPatchUseCase {
  final CategoriesIdPatchRepository repository;

  CategoriesIdPatchUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.categoriesIdPatch(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
