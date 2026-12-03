import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/account_login_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/account_login_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';

part 'staff_login_event.dart';
part 'staff_login_state.dart';

class StaffLoginBloc extends Bloc<StaffLoginEvent,
  StaffLoginState>
  with ClosedBlocGuard<StaffLoginEvent, StaffLoginState> {

      StaffLoginBloc() : super(StaffLoginState.initial()) {
      
          on<StaffLoginCurrentSceneEvent>(_onCurrentScene);
          on<StaffLoginUsernameEvent>(_onUsername);
          on<StaffLoginPasswordEvent>(_onPassword);
                }



                      FutureOr<void> _onCurrentScene(
                        StaffLoginCurrentSceneEvent event,
                        Emitter<StaffLoginState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onUsername(
                        StaffLoginUsernameEvent event,
                        Emitter<StaffLoginState> emit,
                          ) {
                          emit(state.copyWith(username: event.value));
                          }
                      FutureOr<void> _onPassword(
                        StaffLoginPasswordEvent event,
                        Emitter<StaffLoginState> emit,
                          ) {
                          emit(state.copyWith(password: event.value));
                          }



                                  }

