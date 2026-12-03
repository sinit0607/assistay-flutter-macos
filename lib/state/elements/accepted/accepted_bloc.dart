import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'accepted_event.dart';
part 'accepted_state.dart';

class AcceptedBloc extends Bloc<AcceptedEvent,
  AcceptedState>
  with ClosedBlocGuard<AcceptedEvent, AcceptedState> {

      AcceptedBloc() : super(AcceptedState.initial()) {
      
          on<AcceptedCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        AcceptedCurrentSceneEvent event,
                        Emitter<AcceptedState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

