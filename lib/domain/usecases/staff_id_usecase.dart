import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/staff_id_repository.dart';

class StaffIdUseCase {
  final StaffIdRepository repository;

  StaffIdUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.staffId(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
