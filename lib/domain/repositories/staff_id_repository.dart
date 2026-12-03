import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class StaffIdRepository {
  Future<ApiResult<Object?>> staffId(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
