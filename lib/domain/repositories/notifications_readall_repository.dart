import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class NotificationsReadallRepository {
  Future<ApiResult<Object?>> notificationsReadall(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
