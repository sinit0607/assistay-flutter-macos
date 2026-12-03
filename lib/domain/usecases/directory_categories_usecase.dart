import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/directory_categories_repository.dart';

class DirectoryCategoriesUseCase {
  final DirectoryCategoriesRepository repository;

  DirectoryCategoriesUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.directoryCategories(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
