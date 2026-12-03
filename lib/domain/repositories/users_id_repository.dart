import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class UsersIdRepository {
  Future<ApiResult<Object?>> usersId(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
