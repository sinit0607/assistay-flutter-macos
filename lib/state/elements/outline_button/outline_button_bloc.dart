import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'outline_button_event.dart';
part 'outline_button_state.dart';

class OutlineButtonBloc extends Bloc<OutlineButtonEvent,
  OutlineButtonState>
  with ClosedBlocGuard<OutlineButtonEvent, OutlineButtonState> {

      OutlineButtonBloc({
      
      
      String? initialCancelRequest,
      }) : super(OutlineButtonState.initial().copyWith(
      cancelRequest: initialCancelRequest,
      )) {
      
          on<OutlineButtonCurrentSceneEvent>(_onCurrentScene);
          on<OutlineButtonCancelRequestEvent>(_onCancelRequest);
                }



                      FutureOr<void> _onCurrentScene(
                        OutlineButtonCurrentSceneEvent event,
                        Emitter<OutlineButtonState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onCancelRequest(
                        OutlineButtonCancelRequestEvent event,
                        Emitter<OutlineButtonState> emit,
                          ) {
                          emit(state.copyWith(cancelRequest: event.value));
                          }



                                  }

