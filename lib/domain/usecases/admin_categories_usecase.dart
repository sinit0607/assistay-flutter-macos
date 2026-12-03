import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/admin_categories_repository.dart';

class AdminCategoriesUseCase {
  final AdminCategoriesRepository repository;

  AdminCategoriesUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.adminCategories(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
