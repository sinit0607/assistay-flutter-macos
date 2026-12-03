import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'tan_new_demo_scene_event.dart';
part 'tan_new_demo_scene_state.dart';

class TanNewDemoSceneBloc extends Bloc<TanNewDemoSceneEvent,
  TanNewDemoSceneState>
  with ClosedBlocGuard<TanNewDemoSceneEvent, TanNewDemoSceneState> {

      TanNewDemoSceneBloc() : super(TanNewDemoSceneState.initial()) {
      
          on<TanNewDemoSceneList1Event>(_onList1);
                }



                      FutureOr<void> _onList1(
                        TanNewDemoSceneList1Event event,
                        Emitter<TanNewDemoSceneState> emit,
                          ) {
                          emit(state.copyWith(list1: event.value));
                          }



                                  }

