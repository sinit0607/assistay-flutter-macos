import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'shimmer_test_event.dart';
part 'shimmer_test_state.dart';

class ShimmerTestBloc extends Bloc<ShimmerTestEvent,
  ShimmerTestState>
  with ClosedBlocGuard<ShimmerTestEvent, ShimmerTestState> {

      ShimmerTestBloc() : super(ShimmerTestState.initial()) {
      
          on<ShimmerTestCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        ShimmerTestCurrentSceneEvent event,
                        Emitter<ShimmerTestState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

