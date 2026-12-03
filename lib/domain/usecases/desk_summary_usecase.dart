import 'package:kuick_studio_export_flutter/core/api_result.dart';
import '../repositories/desk_summary_repository.dart';

class DeskSummaryUseCase {
  final DeskSummaryRepository repository;

  DeskSummaryUseCase({required this.repository});

  Future<ApiResult<Object?>> call(Object? payload, {Map<String, dynamic>? headers, String? dynamicUrl}) {
    return repository.deskSummary(payload, headers: headers, dynamicUrl: dynamicUrl);
  }
}
