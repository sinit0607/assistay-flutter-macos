import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:qlib/qlib.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/id_accept_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/id_accept_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/id_cancel_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/id_cancel_repository_impl.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'staff_request_detail_scene_event.dart';
part 'staff_request_detail_scene_state.dart';

class StaffRequestDetailSceneBloc extends Bloc<StaffRequestDetailSceneEvent,
  StaffRequestDetailSceneState>
  with ClosedBlocGuard<StaffRequestDetailSceneEvent, StaffRequestDetailSceneState>,
    QEffectEmitter<StaffRequestDetailSceneEvent, StaffRequestDetailSceneState> {

      StaffRequestDetailSceneBloc() : super(StaffRequestDetailSceneState.initial()) {
      
            on<StaffRequestDetailSceneTrigger34833685eb0b489dOnClickEvent>(_onTrigger34833685eb0b489dOnClick);
            on<StaffRequestDetailSceneTrigger358921f3d9e84a47OnClickEvent>(_onTrigger358921f3d9e84a47OnClick);
            on<StaffRequestDetailSceneTrigger01A196EB52827F61AD5506C0E1A44037OnLoadEvent>(_onTrigger01A196EB52827F61AD5506C0E1A44037OnLoad);
            on<StaffRequestDetailSceneTrigger01A19CACB6F87CC29C28051BD1E14FECOnClickEvent>(_onTrigger01A19CACB6F87CC29C28051BD1E14FECOnClick);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(StaffRequestDetailSceneTrigger01A196EB52827F61AD5506C0E1A44037OnLoadEvent());
                }




                          FutureOr<void> _onTrigger34833685eb0b489dOnClick(
                            StaffRequestDetailSceneTrigger34833685eb0b489dOnClickEvent event,
                            Emitter<StaffRequestDetailSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger358921f3d9e84a47OnClick(
                            StaffRequestDetailSceneTrigger358921f3d9e84a47OnClickEvent event,
                            Emitter<StaffRequestDetailSceneState> emit,
                              ) async {
                                      var l_toast = di<AppBloc>().state.toast;
  dynamic idAcceptResult;
        idAcceptResult = await IdAcceptUseCase(repository: IdAcceptRepositoryImpl()).call(
          {},
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}",
              "Cache-Control": "no-cache",
              "User-Agent": "KuickStudio/1.0",
              "Accept": "*/*",
              "Accept-Encoding": "gzip, deflate, br",
              "Connection": "keep-alive"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/desk/requests/${di<AppBloc>().state.selectedReqDataObject?.id}/accept",
        );
      if ((((idAcceptResult?.statusCode ?? qJsonPath((idAcceptResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((idAcceptResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
      di.get<AppRouter>().toNamed('staff-home', data: {"allowBackNavigation":true});
      }
      }
      else {
        l_toast = (di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((idAcceptResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((idAcceptResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
      }
 }
                          FutureOr<void> _onTrigger01A196EB52827F61AD5506C0E1A44037OnLoad(
                            StaffRequestDetailSceneTrigger01A196EB52827F61AD5506C0E1A44037OnLoadEvent event,
                            Emitter<StaffRequestDetailSceneState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger01A19CACB6F87CC29C28051BD1E14FECOnClick(
                            StaffRequestDetailSceneTrigger01A19CACB6F87CC29C28051BD1E14FECOnClickEvent event,
                            Emitter<StaffRequestDetailSceneState> emit,
                              ) async {
                                      var l_toast = di<AppBloc>().state.toast;
  dynamic idCancelResult;
        idCancelResult = await IdCancelUseCase(repository: IdCancelRepositoryImpl()).call(
          {},
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/${((di<AppBloc>().state.loginData?.user?.role).toString() == ('staff').toString()) ? 'desk' : ''}/requests/${di<AppBloc>().state.selectedReqDataObject?.id}/cancel",
        );
      if ((((idCancelResult?.statusCode ?? qJsonPath((idCancelResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((idCancelResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
      di.get<AppRouter>().toNamed('staff-home', data: {"allowBackNavigation":true});
      }
      }
      else {
        l_toast = (di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((idCancelResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((idCancelResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
      }
 }


                                  }

