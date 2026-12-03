import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/admin_users_repository.dart';

class AdminUsersUseCase {
  final AdminUsersRepository repository;

  AdminUsersUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.adminUsers(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
