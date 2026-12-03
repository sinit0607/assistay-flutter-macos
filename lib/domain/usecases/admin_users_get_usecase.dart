import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/admin_users_get_repository.dart';

class AdminUsersGetUseCase {
  final AdminUsersGetRepository repository;

  AdminUsersGetUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.adminUsersGet(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
