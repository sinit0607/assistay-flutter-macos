import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/admin_rooms_get_repository.dart';

class AdminRoomsGetUseCase {
  final AdminRoomsGetRepository repository;

  AdminRoomsGetUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.adminRoomsGet(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
