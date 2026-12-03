import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'gif_event.dart';
part 'gif_state.dart';

class GifBloc extends Bloc<GifEvent,
  GifState>
  with ClosedBlocGuard<GifEvent, GifState> {

      GifBloc() : super(GifState.initial()) {
      
          on<GifCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        GifCurrentSceneEvent event,
                        Emitter<GifState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

