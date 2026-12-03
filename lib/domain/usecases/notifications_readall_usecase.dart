import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/notifications_readall_repository.dart';

class NotificationsReadallUseCase {
  final NotificationsReadallRepository repository;

  NotificationsReadallUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.notificationsReadall(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
