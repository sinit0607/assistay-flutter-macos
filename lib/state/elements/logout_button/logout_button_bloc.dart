import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'logout_button_event.dart';
part 'logout_button_state.dart';

class LogoutButtonBloc extends Bloc<LogoutButtonEvent,
  LogoutButtonState>
  with ClosedBlocGuard<LogoutButtonEvent, LogoutButtonState> {

      LogoutButtonBloc({
      
      
      String? initialLogoutButton,
      }) : super(LogoutButtonState.initial().copyWith(
      logoutButton: initialLogoutButton,
      )) {
      
          on<LogoutButtonCurrentSceneEvent>(_onCurrentScene);
          on<LogoutButtonLogoutButtonEvent>(_onLogoutButton);
                }



                      FutureOr<void> _onCurrentScene(
                        LogoutButtonCurrentSceneEvent event,
                        Emitter<LogoutButtonState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onLogoutButton(
                        LogoutButtonLogoutButtonEvent event,
                        Emitter<LogoutButtonState> emit,
                          ) {
                          emit(state.copyWith(logoutButton: event.value));
                          }



                                  }

