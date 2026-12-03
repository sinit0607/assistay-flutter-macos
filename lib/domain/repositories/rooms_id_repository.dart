import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class RoomsIdRepository {
  Future<ApiResult<Object?>> roomsId(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
