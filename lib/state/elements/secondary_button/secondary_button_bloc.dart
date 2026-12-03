import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'secondary_button_event.dart';
part 'secondary_button_state.dart';

class SecondaryButtonBloc extends Bloc<SecondaryButtonEvent,
  SecondaryButtonState>
  with ClosedBlocGuard<SecondaryButtonEvent, SecondaryButtonState> {

      SecondaryButtonBloc() : super(SecondaryButtonState.initial()) {
      
          on<SecondaryButtonCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        SecondaryButtonCurrentSceneEvent event,
                        Emitter<SecondaryButtonState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

