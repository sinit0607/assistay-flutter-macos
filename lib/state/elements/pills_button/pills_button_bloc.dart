import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'pills_button_event.dart';
part 'pills_button_state.dart';

class PillsButtonBloc extends Bloc<PillsButtonEvent,
  PillsButtonState>
  with ClosedBlocGuard<PillsButtonEvent, PillsButtonState> {

      PillsButtonBloc({
      
      
      String? initialPillsButton,
      }) : super(PillsButtonState.initial().copyWith(
      pillsButton: initialPillsButton,
      )) {
      
          on<PillsButtonCurrentSceneEvent>(_onCurrentScene);
          on<PillsButtonPillsButtonEvent>(_onPillsButton);
                }



                      FutureOr<void> _onCurrentScene(
                        PillsButtonCurrentSceneEvent event,
                        Emitter<PillsButtonState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onPillsButton(
                        PillsButtonPillsButtonEvent event,
                        Emitter<PillsButtonState> emit,
                          ) {
                          emit(state.copyWith(pillsButton: event.value));
                          }



                                  }

