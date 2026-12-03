import 'package:kuick_studio_export_flutter/core/api_result.dart';

abstract class AccountLoginRepository {
  Future<ApiResult<Object?>> accountLogin(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl});
}
