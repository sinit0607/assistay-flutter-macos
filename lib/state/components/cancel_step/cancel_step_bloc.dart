import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'cancel_step_event.dart';
part 'cancel_step_state.dart';

class CancelStepBloc extends Bloc<CancelStepEvent,
  CancelStepState>
  with ClosedBlocGuard<CancelStepEvent, CancelStepState> {

      CancelStepBloc() : super(CancelStepState.initial()) {
      
          on<CancelStepCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        CancelStepCurrentSceneEvent event,
                        Emitter<CancelStepState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

