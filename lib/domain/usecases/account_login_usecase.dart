import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/account_login_repository.dart';

class AccountLoginUseCase {
  final AccountLoginRepository repository;

  AccountLoginUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.accountLogin(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
