import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/me_devices_repository.dart';

class MeDevicesUseCase {
  final MeDevicesRepository repository;

  MeDevicesUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.meDevices(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
