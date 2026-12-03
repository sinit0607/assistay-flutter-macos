import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class IdCancelRepository {
  Future<ApiResult<Object?>> idCancel(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
