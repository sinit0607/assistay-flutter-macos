import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'noti_pill_event.dart';
part 'noti_pill_state.dart';

class NotiPillBloc extends Bloc<NotiPillEvent,
  NotiPillState>
  with ClosedBlocGuard<NotiPillEvent, NotiPillState> {

      NotiPillBloc() : super(NotiPillState.initial()) {
      
          on<NotiPillCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        NotiPillCurrentSceneEvent event,
                        Emitter<NotiPillState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

