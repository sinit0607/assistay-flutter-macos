import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'test2_event.dart';
part 'test2_state.dart';

class Test2Bloc extends Bloc<Test2Event,
  Test2State>
  with ClosedBlocGuard<Test2Event, Test2State> {

      Test2Bloc() : super(Test2State.initial()) {
      
          on<Test2CurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        Test2CurrentSceneEvent event,
                        Emitter<Test2State> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

