import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/admin_categories_post_repository.dart';

class AdminCategoriesPostUseCase {
  final AdminCategoriesPostRepository repository;

  AdminCategoriesPostUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.adminCategoriesPost(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
