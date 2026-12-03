import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class IdAttachmentsRepository {
  Future<ApiResult<Object?>> idAttachments(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
