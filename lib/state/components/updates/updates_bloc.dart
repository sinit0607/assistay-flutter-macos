import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'updates_event.dart';
part 'updates_state.dart';

class UpdatesBloc extends Bloc<UpdatesEvent,
  UpdatesState>
  with ClosedBlocGuard<UpdatesEvent, UpdatesState> {

      UpdatesBloc() : super(UpdatesState.initial()) {
      
          on<UpdatesCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        UpdatesCurrentSceneEvent event,
                        Emitter<UpdatesState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

