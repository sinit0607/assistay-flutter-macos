import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:qlib/qlib.dart';

part 'logout_event.dart';
part 'logout_state.dart';

class LogoutBloc extends Bloc<LogoutEvent,
  LogoutState>
  with ClosedBlocGuard<LogoutEvent, LogoutState>,
    QEffectEmitter<LogoutEvent, LogoutState> {

      LogoutBloc() : super(LogoutState.initial()) {
      
          on<LogoutCurrentSceneEvent>(_onCurrentScene);
            on<LogoutTrigger01A18D38C81C7634854C4588871DD768OnClickEvent>(_onTrigger01A18D38C81C7634854C4588871DD768OnClick);
                }



                      FutureOr<void> _onCurrentScene(
                        LogoutCurrentSceneEvent event,
                        Emitter<LogoutState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }

                          FutureOr<void> _onTrigger01A18D38C81C7634854C4588871DD768OnClick(
                            LogoutTrigger01A18D38C81C7634854C4588871DD768OnClickEvent event,
                            Emitter<LogoutState> emit,
                              ) {
                                    emitEffect(const UiEffect.dismissModal());
 }


                                  }

