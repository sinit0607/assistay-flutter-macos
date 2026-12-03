import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/admin_rooms_post_repository.dart';

class AdminRoomsPostUseCase {
  final AdminRoomsPostRepository repository;

  AdminRoomsPostUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.adminRoomsPost(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
