import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/service_requests_repository.dart';

class ServiceRequestsUseCase {
  final ServiceRequestsRepository repository;

  ServiceRequestsUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.serviceRequests(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
