import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'loader_event.dart';
part 'loader_state.dart';

class LoaderBloc extends Bloc<LoaderEvent,
  LoaderState>
  with ClosedBlocGuard<LoaderEvent, LoaderState> {

      LoaderBloc() : super(LoaderState.initial()) {
      
          on<LoaderCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        LoaderCurrentSceneEvent event,
                        Emitter<LoaderState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

