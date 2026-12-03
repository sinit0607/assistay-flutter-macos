import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'tertiary_button_event.dart';
part 'tertiary_button_state.dart';

class TertiaryButtonBloc extends Bloc<TertiaryButtonEvent,
  TertiaryButtonState>
  with ClosedBlocGuard<TertiaryButtonEvent, TertiaryButtonState> {

      TertiaryButtonBloc({
      
      
      String? initialViewReqButton,
      }) : super(TertiaryButtonState.initial().copyWith(
      viewReqButton: initialViewReqButton,
      )) {
      
          on<TertiaryButtonCurrentSceneEvent>(_onCurrentScene);
          on<TertiaryButtonViewReqButtonEvent>(_onViewReqButton);
                }



                      FutureOr<void> _onCurrentScene(
                        TertiaryButtonCurrentSceneEvent event,
                        Emitter<TertiaryButtonState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onViewReqButton(
                        TertiaryButtonViewReqButtonEvent event,
                        Emitter<TertiaryButtonState> emit,
                          ) {
                          emit(state.copyWith(viewReqButton: event.value));
                          }



                                  }

