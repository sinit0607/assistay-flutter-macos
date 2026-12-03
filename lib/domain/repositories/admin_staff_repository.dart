import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class AdminStaffRepository {
  Future<ApiResult<Object?>> adminStaff(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
