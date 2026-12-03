import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'switcher_event.dart';
part 'switcher_state.dart';

class SwitcherBloc extends Bloc<SwitcherEvent,
  SwitcherState>
  with ClosedBlocGuard<SwitcherEvent, SwitcherState> {

      SwitcherBloc() : super(SwitcherState.initial()) {
      
          on<SwitcherCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        SwitcherCurrentSceneEvent event,
                        Emitter<SwitcherState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

