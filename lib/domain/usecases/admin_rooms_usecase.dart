import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/admin_rooms_repository.dart';

class AdminRoomsUseCase {
  final AdminRoomsRepository repository;

  AdminRoomsUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.adminRooms(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
