import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/admin_staff_get_repository.dart';

class AdminStaffGetUseCase {
  final AdminStaffGetRepository repository;

  AdminStaffGetUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.adminStaffGet(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
