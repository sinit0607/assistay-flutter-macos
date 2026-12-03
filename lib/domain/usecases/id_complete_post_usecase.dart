import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/id_complete_post_repository.dart';

class IdCompletePostUseCase {
  final IdCompletePostRepository repository;

  IdCompletePostUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.idCompletePost(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
