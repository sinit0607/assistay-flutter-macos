import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'tan_new_demo_event.dart';
part 'tan_new_demo_state.dart';

class TanNewDemoBloc extends Bloc<TanNewDemoEvent,
  TanNewDemoState>
  with ClosedBlocGuard<TanNewDemoEvent, TanNewDemoState> {

      TanNewDemoBloc() : super(TanNewDemoState.initial()) {
      
          on<TanNewDemoCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        TanNewDemoCurrentSceneEvent event,
                        Emitter<TanNewDemoState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

