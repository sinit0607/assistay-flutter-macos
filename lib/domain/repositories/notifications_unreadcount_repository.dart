import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class NotificationsUnreadcountRepository {
  Future<ApiResult<Object?>> notificationsUnreadcount(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
