import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:qlib/qlib.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/requests_id_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/requests_id_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/request_sent/request_sent_bloc.dart';

part 'request_sent_scene_event.dart';
part 'request_sent_scene_state.dart';

class RequestSentSceneBloc extends Bloc<RequestSentSceneEvent,
  RequestSentSceneState>
  with ClosedBlocGuard<RequestSentSceneEvent, RequestSentSceneState> {
    final RequestSentBloc pageBloc;

      RequestSentSceneBloc({
      
      required this.pageBloc,
      }) : super(RequestSentSceneState.initial()) {
      
            on<RequestSentSceneTrigger3fd14ccf375341a1OnClickEvent>(_onTrigger3fd14ccf375341a1OnClick);
            on<RequestSentSceneTriggera9bddbe2ee824dbbOnClickEvent>(_onTriggera9bddbe2ee824dbbOnClick);
            on<RequestSentSceneTriggerb6d2486d05a44aa0OnLoadEvent>(_onTriggerb6d2486d05a44aa0OnLoad);
            on<RequestSentSceneTrigger01A18D47BAC9726D9CB0EAF6B4E2B5D2OnClickEvent>(_onTrigger01A18D47BAC9726D9CB0EAF6B4E2B5D2OnClick);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(RequestSentSceneTriggerb6d2486d05a44aa0OnLoadEvent());
                }




                          FutureOr<void> _onTrigger3fd14ccf375341a1OnClick(
                            RequestSentSceneTrigger3fd14ccf375341a1OnClickEvent event,
                            Emitter<RequestSentSceneState> emit,
                              ) {
                                    di.get<AppRouter>().toNamed('home-main', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTriggera9bddbe2ee824dbbOnClick(
                            RequestSentSceneTriggera9bddbe2ee824dbbOnClickEvent event,
                            Emitter<RequestSentSceneState> emit,
                              ) {
                                    di.get<AppRouter>().toNamed('request-page-new', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTriggerb6d2486d05a44aa0OnLoad(
                            RequestSentSceneTriggerb6d2486d05a44aa0OnLoadEvent event,
                            Emitter<RequestSentSceneState> emit,
                              ) async {
                                      var l_reqSentPageReqDetails = di<AppBloc>().state.reqSentPageReqDetails;
  dynamic requestsIdResult;
        requestsIdResult = await RequestsIdUseCase(repository: RequestsIdRepositoryImpl()).call(
          {},
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/${((di<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) ? 'service' : ((di<AppBloc>().state.loginData?.user?.role).toString() == ('admin').toString()) ? 'service' : 'desk'}/requests/${di<AppBloc>().state.newReqId}",
        );
      if ((((requestsIdResult?.statusCode ?? qJsonPath((requestsIdResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((requestsIdResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_reqSentPageReqDetails = AppReqSentPageReqDetails.fromJsonValue(qJsonPath((requestsIdResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppReqSentPageReqDetailsEvent(l_reqSentPageReqDetails));
      }
      }
 }
                          FutureOr<void> _onTrigger01A18D47BAC9726D9CB0EAF6B4E2B5D2OnClick(
                            RequestSentSceneTrigger01A18D47BAC9726D9CB0EAF6B4E2B5D2OnClickEvent event,
                            Emitter<RequestSentSceneState> emit,
                              ) {
                                      var l_viewReq = pageBloc.state.viewReq;
        l_viewReq = "";
        pageBloc.add(RequestSentViewReqEvent(l_viewReq));
 }


                                  }

