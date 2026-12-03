import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'primary_button_event.dart';
part 'primary_button_state.dart';

class PrimaryButtonBloc extends Bloc<PrimaryButtonEvent,
  PrimaryButtonState>
  with ClosedBlocGuard<PrimaryButtonEvent, PrimaryButtonState> {

      PrimaryButtonBloc({
      
      
      String? initialPrimaryButtonName,
      }) : super(PrimaryButtonState.initial().copyWith(
      primaryButtonName: initialPrimaryButtonName,
      )) {
      
          on<PrimaryButtonCurrentSceneEvent>(_onCurrentScene);
          on<PrimaryButtonPrimaryButtonNameEvent>(_onPrimaryButtonName);
                }



                      FutureOr<void> _onCurrentScene(
                        PrimaryButtonCurrentSceneEvent event,
                        Emitter<PrimaryButtonState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onPrimaryButtonName(
                        PrimaryButtonPrimaryButtonNameEvent event,
                        Emitter<PrimaryButtonState> emit,
                          ) {
                          emit(state.copyWith(primaryButtonName: event.value));
                          }



                                  }

