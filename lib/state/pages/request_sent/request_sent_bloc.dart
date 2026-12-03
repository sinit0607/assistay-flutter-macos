import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/requests_id_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/requests_id_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'request_sent_event.dart';
part 'request_sent_state.dart';

class RequestSentBloc extends Bloc<RequestSentEvent,
  RequestSentState>
  with ClosedBlocGuard<RequestSentEvent, RequestSentState> {

      RequestSentBloc() : super(RequestSentState.initial()) {
      
          on<RequestSentCurrentSceneEvent>(_onCurrentScene);
          on<RequestSentHomeButtonTextEvent>(_onHomeButtonText);
          on<RequestSentPendingButtonEvent>(_onPendingButton);
          on<RequestSentBackToHomeButtonEvent>(_onBackToHomeButton);
          on<RequestSentViewReqEvent>(_onViewReq);
            on<RequestSentTrigger01A18D47BAC9726D9CB0EAF6B4E2B5D2OnClickEvent>(_onTrigger01A18D47BAC9726D9CB0EAF6B4E2B5D2OnClick);
                }



                      FutureOr<void> _onCurrentScene(
                        RequestSentCurrentSceneEvent event,
                        Emitter<RequestSentState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onHomeButtonText(
                        RequestSentHomeButtonTextEvent event,
                        Emitter<RequestSentState> emit,
                          ) {
                          emit(state.copyWith(homeButtonText: event.value));
                          }
                      FutureOr<void> _onPendingButton(
                        RequestSentPendingButtonEvent event,
                        Emitter<RequestSentState> emit,
                          ) {
                          emit(state.copyWith(pendingButton: event.value));
                          }
                      FutureOr<void> _onBackToHomeButton(
                        RequestSentBackToHomeButtonEvent event,
                        Emitter<RequestSentState> emit,
                          ) {
                          emit(state.copyWith(backToHomeButton: event.value));
                          }
                      FutureOr<void> _onViewReq(
                        RequestSentViewReqEvent event,
                        Emitter<RequestSentState> emit,
                          ) {
                          emit(state.copyWith(viewReq: event.value));
                          }

                          FutureOr<void> _onTrigger01A18D47BAC9726D9CB0EAF6B4E2B5D2OnClick(
                            RequestSentTrigger01A18D47BAC9726D9CB0EAF6B4E2B5D2OnClickEvent event,
                            Emitter<RequestSentState> emit,
                              ) {
                                      var l_viewReq = state.viewReq;
        l_viewReq = "";
        emit(state.copyWith(viewReq: l_viewReq));
 }


                                  }

