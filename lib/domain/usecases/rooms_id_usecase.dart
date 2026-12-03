import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/rooms_id_repository.dart';

class RoomsIdUseCase {
  final RoomsIdRepository repository;

  RoomsIdUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.roomsId(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
