import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/admin_staff_post_repository.dart';

class AdminStaffPostUseCase {
  final AdminStaffPostRepository repository;

  AdminStaffPostUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.adminStaffPost(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
