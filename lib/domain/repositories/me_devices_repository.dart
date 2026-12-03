import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class MeDevicesRepository {
  Future<ApiResult<Object?>> meDevices(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
