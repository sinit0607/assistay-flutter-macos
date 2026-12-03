import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/id_cancel_repository.dart';

class IdCancelUseCase {
  final IdCancelRepository repository;

  IdCancelUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.idCancel(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
