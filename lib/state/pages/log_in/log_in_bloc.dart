import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/account_login_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/account_login_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:qlib/qlib.dart';

part 'log_in_event.dart';
part 'log_in_state.dart';

class LogInBloc extends Bloc<LogInEvent,
  LogInState>
  with ClosedBlocGuard<LogInEvent, LogInState> {

      LogInBloc() : super(LogInState.initial()) {
      
          on<LogInCurrentSceneEvent>(_onCurrentScene);
          on<LogInUsernameEvent>(_onUsername);
          on<LogInIsLoadingLoginEvent>(_onIsLoadingLogin);
          on<LogInLoginButtonEvent>(_onLoginButton);
                }



                      FutureOr<void> _onCurrentScene(
                        LogInCurrentSceneEvent event,
                        Emitter<LogInState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onUsername(
                        LogInUsernameEvent event,
                        Emitter<LogInState> emit,
                          ) {
                          emit(state.copyWith(username: event.value));
                          }
                      FutureOr<void> _onIsLoadingLogin(
                        LogInIsLoadingLoginEvent event,
                        Emitter<LogInState> emit,
                          ) {
                          emit(state.copyWith(isLoadingLogin: event.value));
                          }
                      FutureOr<void> _onLoginButton(
                        LogInLoginButtonEvent event,
                        Emitter<LogInState> emit,
                          ) {
                          emit(state.copyWith(loginButton: event.value));
                          }



                                  }

