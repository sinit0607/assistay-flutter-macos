import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'loader_button_event.dart';
part 'loader_button_state.dart';

class LoaderButtonBloc extends Bloc<LoaderButtonEvent,
  LoaderButtonState>
  with ClosedBlocGuard<LoaderButtonEvent, LoaderButtonState> {

      LoaderButtonBloc() : super(LoaderButtonState.initial()) {
      
          on<LoaderButtonCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        LoaderButtonCurrentSceneEvent event,
                        Emitter<LoaderButtonState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

