import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/notifications_unreadcount_repository.dart';

class NotificationsUnreadcountUseCase {
  final NotificationsUnreadcountRepository repository;

  NotificationsUnreadcountUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.notificationsUnreadcount(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
