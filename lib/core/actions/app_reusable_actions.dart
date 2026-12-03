import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:qlib/qlib.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/service_requests_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/service_requests_repository_impl.dart';

/// Globally accessible reusable action flows.
class AppReusableActions {
  static final AppReusableActions instance = AppReusableActions();

  /// RUF Requests reusable action flow
  static Future<Map<String, dynamic>> rUFRequests({
    String? status,
    BuildContext? context,
  }) async {
    final Map<String, dynamic> returns = {
      'data': {},
    };

  dynamic serviceRequestsResult;
    serviceRequestsResult = await ServiceRequestsUseCase(repository: ServiceRequestsRepositoryImpl()).call(
          {
          "status": status,
          "page": 1,
          "per_page": 20
        },
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/service/requests",
        );
      if ((((serviceRequestsResult?.statusCode ?? qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        returns['data'] = qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['data']);
      }
      }

    return returns;
  }
}
