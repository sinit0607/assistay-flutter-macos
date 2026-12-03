import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class IdCompletePostRepository {
  Future<ApiResult<Object?>> idCompletePost(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
