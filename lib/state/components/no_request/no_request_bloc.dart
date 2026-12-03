import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'no_request_event.dart';
part 'no_request_state.dart';

class NoRequestBloc extends Bloc<NoRequestEvent,
  NoRequestState>
  with ClosedBlocGuard<NoRequestEvent, NoRequestState> {

      NoRequestBloc() : super(NoRequestState.initial()) {
      
          on<NoRequestCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        NoRequestCurrentSceneEvent event,
                        Emitter<NoRequestState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

