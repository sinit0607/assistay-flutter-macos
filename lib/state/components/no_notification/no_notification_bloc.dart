import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'no_notification_event.dart';
part 'no_notification_state.dart';

class NoNotificationBloc extends Bloc<NoNotificationEvent,
  NoNotificationState>
  with ClosedBlocGuard<NoNotificationEvent, NoNotificationState> {

      NoNotificationBloc() : super(NoNotificationState.initial()) {
      
          on<NoNotificationCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        NoNotificationCurrentSceneEvent event,
                        Emitter<NoNotificationState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

