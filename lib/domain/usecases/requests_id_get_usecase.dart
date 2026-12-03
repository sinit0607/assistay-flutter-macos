import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/requests_id_get_repository.dart';

class RequestsIdGetUseCase {
  final RequestsIdGetRepository repository;

  RequestsIdGetUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.requestsIdGet(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
