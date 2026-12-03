import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/id_accept_repository.dart';

class IdAcceptUseCase {
  final IdAcceptRepository repository;

  IdAcceptUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.idAccept(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
