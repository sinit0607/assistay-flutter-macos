import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/admin_users_post_repository.dart';

class AdminUsersPostUseCase {
  final AdminUsersPostRepository repository;

  AdminUsersPostUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.adminUsersPost(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
