import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:qlib/qlib.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/requests_id_get_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/requests_id_get_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'request_details_scene_event.dart';
part 'request_details_scene_state.dart';

class RequestDetailsSceneBloc extends Bloc<RequestDetailsSceneEvent,
  RequestDetailsSceneState>
  with ClosedBlocGuard<RequestDetailsSceneEvent, RequestDetailsSceneState> {

      RequestDetailsSceneBloc() : super(RequestDetailsSceneState.initial()) {
      
            on<RequestDetailsSceneTrigger886a12a3d6424f23OnClickEvent>(_onTrigger886a12a3d6424f23OnClick);
            on<RequestDetailsSceneTriggerc5cdc6dff83d4fe4OnLoadEvent>(_onTriggerc5cdc6dff83d4fe4OnLoad);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(RequestDetailsSceneTriggerc5cdc6dff83d4fe4OnLoadEvent());
                }




                          FutureOr<void> _onTrigger886a12a3d6424f23OnClick(
                            RequestDetailsSceneTrigger886a12a3d6424f23OnClickEvent event,
                            Emitter<RequestDetailsSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTriggerc5cdc6dff83d4fe4OnLoad(
                            RequestDetailsSceneTriggerc5cdc6dff83d4fe4OnLoadEvent event,
                            Emitter<RequestDetailsSceneState> emit,
                              ) async {
                                dynamic requestsIdGetResult;
        requestsIdGetResult = await RequestsIdGetUseCase(repository: RequestsIdGetRepositoryImpl()).call(
          {},
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/desk/requests/${di<AppBloc>().state.reqDetailsClickedId}",
        );
      if ((((requestsIdGetResult?.statusCode ?? qJsonPath((requestsIdGetResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((requestsIdGetResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
      }
      }
 }


                                  }

