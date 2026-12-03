import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/id_complete_repository.dart';

class IdCompleteUseCase {
  final IdCompleteRepository repository;

  IdCompleteUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.idComplete(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
