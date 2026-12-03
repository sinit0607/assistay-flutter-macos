import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/requests_id_repository.dart';

class RequestsIdUseCase {
  final RequestsIdRepository repository;

  RequestsIdUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.requestsId(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
