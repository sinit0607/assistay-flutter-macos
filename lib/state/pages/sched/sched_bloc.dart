import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'sched_event.dart';
part 'sched_state.dart';

class SchedBloc extends Bloc<SchedEvent,
  SchedState>
  with ClosedBlocGuard<SchedEvent, SchedState> {

      SchedBloc() : super(SchedState.initial()) {
      
          on<SchedCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        SchedCurrentSceneEvent event,
                        Emitter<SchedState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

