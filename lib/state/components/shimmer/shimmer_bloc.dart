import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'shimmer_event.dart';
part 'shimmer_state.dart';

class ShimmerBloc extends Bloc<ShimmerEvent,
  ShimmerState>
  with ClosedBlocGuard<ShimmerEvent, ShimmerState> {

      ShimmerBloc() : super(ShimmerState.initial()) {
      
          on<ShimmerCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        ShimmerCurrentSceneEvent event,
                        Emitter<ShimmerState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

