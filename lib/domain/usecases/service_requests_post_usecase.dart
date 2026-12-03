import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/service_requests_post_repository.dart';

class ServiceRequestsPostUseCase {
  final ServiceRequestsPostRepository repository;

  ServiceRequestsPostUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.serviceRequestsPost(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
