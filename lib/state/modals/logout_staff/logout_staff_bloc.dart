import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:qlib/qlib.dart';

part 'logout_staff_event.dart';
part 'logout_staff_state.dart';

class LogoutStaffBloc extends Bloc<LogoutStaffEvent,
  LogoutStaffState>
  with ClosedBlocGuard<LogoutStaffEvent, LogoutStaffState>,
    QEffectEmitter<LogoutStaffEvent, LogoutStaffState> {

      LogoutStaffBloc() : super(LogoutStaffState.initial()) {
      
          on<LogoutStaffCurrentSceneEvent>(_onCurrentScene);
            on<LogoutStaffTrigger01A19B4B3DBF741F942E598429EEBCA8OnClickEvent>(_onTrigger01A19B4B3DBF741F942E598429EEBCA8OnClick);
                }



                      FutureOr<void> _onCurrentScene(
                        LogoutStaffCurrentSceneEvent event,
                        Emitter<LogoutStaffState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }

                          FutureOr<void> _onTrigger01A19B4B3DBF741F942E598429EEBCA8OnClick(
                            LogoutStaffTrigger01A19B4B3DBF741F942E598429EEBCA8OnClickEvent event,
                            Emitter<LogoutStaffState> emit,
                              ) {
                                    emitEffect(const UiEffect.dismissModal());
 }


                                  }

