import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'loading_with_dots_event.dart';
part 'loading_with_dots_state.dart';

class LoadingWithDotsBloc extends Bloc<LoadingWithDotsEvent,
  LoadingWithDotsState>
  with ClosedBlocGuard<LoadingWithDotsEvent, LoadingWithDotsState> {

      LoadingWithDotsBloc() : super(LoadingWithDotsState.initial()) {
      
          on<LoadingWithDotsCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        LoadingWithDotsCurrentSceneEvent event,
                        Emitter<LoadingWithDotsState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

