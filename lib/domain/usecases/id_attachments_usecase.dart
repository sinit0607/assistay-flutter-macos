import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/id_attachments_repository.dart';

class IdAttachmentsUseCase {
  final IdAttachmentsRepository repository;

  IdAttachmentsUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.idAttachments(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
