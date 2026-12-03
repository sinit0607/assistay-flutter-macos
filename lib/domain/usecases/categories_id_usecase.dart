import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/categories_id_repository.dart';

class CategoriesIdUseCase {
  final CategoriesIdRepository repository;

  CategoriesIdUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.categoriesId(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
