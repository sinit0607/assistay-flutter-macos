import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/me_notifications_repository.dart';

class MeNotificationsUseCase {
  final MeNotificationsRepository repository;

  MeNotificationsUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.meNotifications(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
