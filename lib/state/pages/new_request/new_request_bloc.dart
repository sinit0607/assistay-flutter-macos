import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:kuick_studio_export_flutter/state/pages/new_request/models/new_request_quick_options.dart';
export 'package:kuick_studio_export_flutter/state/pages/new_request/models/new_request_quick_options.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/service_requests_post_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/service_requests_post_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';

part 'new_request_event.dart';
part 'new_request_state.dart';

class NewRequestBloc extends Bloc<NewRequestEvent,
  NewRequestState>
  with ClosedBlocGuard<NewRequestEvent, NewRequestState>,
    QEffectEmitter<NewRequestEvent, NewRequestState> {

      NewRequestBloc() : super(NewRequestState.initial()) {
      
          on<NewRequestCurrentSceneEvent>(_onCurrentScene);
          on<NewRequestDetailsEvent>(_onDetails);
          on<NewRequestSubmitReqBtnEvent>(_onSubmitReqBtn);
          on<NewRequestQuickOptionsEvent>(_onQuickOptions);
            on<NewRequestTrigger01A187034FFA73A48A6413AC0283EA57OnClickEvent>(_onTrigger01A187034FFA73A48A6413AC0283EA57OnClick);
                }



                      FutureOr<void> _onCurrentScene(
                        NewRequestCurrentSceneEvent event,
                        Emitter<NewRequestState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onDetails(
                        NewRequestDetailsEvent event,
                        Emitter<NewRequestState> emit,
                          ) {
                          emit(state.copyWith(details: event.value));
                          }
                      FutureOr<void> _onSubmitReqBtn(
                        NewRequestSubmitReqBtnEvent event,
                        Emitter<NewRequestState> emit,
                          ) {
                          emit(state.copyWith(submitReqBtn: event.value));
                          }
                      FutureOr<void> _onQuickOptions(
                        NewRequestQuickOptionsEvent event,
                        Emitter<NewRequestState> emit,
                          ) {
                          emit(state.copyWith(quickOptions: event.value));
                          }

                          FutureOr<void> _onTrigger01A187034FFA73A48A6413AC0283EA57OnClick(
                            NewRequestTrigger01A187034FFA73A48A6413AC0283EA57OnClickEvent event,
                            Emitter<NewRequestState> emit,
                              ) {
                                    emitEffect(UiEffect.formSubmit(formId: 'eaefd88a59a6485b'));
      di.get<AppRouter>().toNamed('request-sent', data: {"allowBackNavigation":true});
 }


                                  }

