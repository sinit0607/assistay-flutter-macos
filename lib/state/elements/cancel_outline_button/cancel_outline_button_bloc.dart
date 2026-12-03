import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'cancel_outline_button_event.dart';
part 'cancel_outline_button_state.dart';

class CancelOutlineButtonBloc extends Bloc<CancelOutlineButtonEvent,
  CancelOutlineButtonState>
  with ClosedBlocGuard<CancelOutlineButtonEvent, CancelOutlineButtonState> {

      CancelOutlineButtonBloc() : super(CancelOutlineButtonState.initial()) {
      
          on<CancelOutlineButtonCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        CancelOutlineButtonCurrentSceneEvent event,
                        Emitter<CancelOutlineButtonState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

