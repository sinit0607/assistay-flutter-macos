import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class AdminRoomsRepository {
  Future<ApiResult<Object?>> adminRooms(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
