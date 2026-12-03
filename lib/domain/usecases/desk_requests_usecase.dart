import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/desk_requests_repository.dart';

class DeskRequestsUseCase {
  final DeskRequestsRepository repository;

  DeskRequestsUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.deskRequests(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
