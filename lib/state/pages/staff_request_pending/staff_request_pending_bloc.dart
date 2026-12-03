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
import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';

part 'staff_request_pending_event.dart';
part 'staff_request_pending_state.dart';

class StaffRequestPendingBloc extends Bloc<StaffRequestPendingEvent,
  StaffRequestPendingState>
  with ClosedBlocGuard<StaffRequestPendingEvent, StaffRequestPendingState>,
    QEffectEmitter<StaffRequestPendingEvent, StaffRequestPendingState> {

      StaffRequestPendingBloc() : super(StaffRequestPendingState.initial()) {
      
          on<StaffRequestPendingCurrentSceneEvent>(_onCurrentScene);
          on<StaffRequestPendingAcceptReqBtnEvent>(_onAcceptReqBtn);
            on<StaffRequestPendingTrigger01A196EB52827F61AD5506C0E1A44037OnLoadEvent>(_onTrigger01A196EB52827F61AD5506C0E1A44037OnLoad);
            on<StaffRequestPendingTrigger01A19CACB6F87CC29C28051BD1E14FECOnClickEvent>(_onTrigger01A19CACB6F87CC29C28051BD1E14FECOnClick);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(StaffRequestPendingTrigger01A196EB52827F61AD5506C0E1A44037OnLoadEvent());
                }



                      FutureOr<void> _onCurrentScene(
                        StaffRequestPendingCurrentSceneEvent event,
                        Emitter<StaffRequestPendingState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onAcceptReqBtn(
                        StaffRequestPendingAcceptReqBtnEvent event,
                        Emitter<StaffRequestPendingState> emit,
                          ) {
                          emit(state.copyWith(acceptReqBtn: event.value));
                          }

                          FutureOr<void> _onTrigger01A196EB52827F61AD5506C0E1A44037OnLoad(
                            StaffRequestPendingTrigger01A196EB52827F61AD5506C0E1A44037OnLoadEvent event,
                            Emitter<StaffRequestPendingState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger01A19CACB6F87CC29C28051BD1E14FECOnClick(
                            StaffRequestPendingTrigger01A19CACB6F87CC29C28051BD1E14FECOnClickEvent event,
                            Emitter<StaffRequestPendingState> emit,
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

