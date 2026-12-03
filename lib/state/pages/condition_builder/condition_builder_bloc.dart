import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'condition_builder_event.dart';
part 'condition_builder_state.dart';

class ConditionBuilderBloc extends Bloc<ConditionBuilderEvent,
  ConditionBuilderState>
  with ClosedBlocGuard<ConditionBuilderEvent, ConditionBuilderState> {

      ConditionBuilderBloc() : super(ConditionBuilderState.initial()) {
      
          on<ConditionBuilderCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        ConditionBuilderCurrentSceneEvent event,
                        Emitter<ConditionBuilderState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

