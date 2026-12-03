import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/admin_categories_get_repository.dart';

class AdminCategoriesGetUseCase {
  final AdminCategoriesGetRepository repository;

  AdminCategoriesGetUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.adminCategoriesGet(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
