import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/users_id_repository.dart';

class UsersIdUseCase {
  final UsersIdRepository repository;

  UsersIdUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.usersId(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
