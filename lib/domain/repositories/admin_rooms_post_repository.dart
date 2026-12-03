import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class AdminRoomsPostRepository {
  Future<ApiResult<Object?>> adminRoomsPost(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
