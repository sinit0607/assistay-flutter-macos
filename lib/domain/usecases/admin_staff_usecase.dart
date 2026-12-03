import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/admin_staff_repository.dart';

class AdminStaffUseCase {
  final AdminStaffRepository repository;

  AdminStaffUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.adminStaff(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
