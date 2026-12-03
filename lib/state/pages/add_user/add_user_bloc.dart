import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/admin_users_post_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/admin_users_post_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:qlib/qlib.dart';

part 'add_user_event.dart';
part 'add_user_state.dart';

class AddUserBloc extends Bloc<AddUserEvent,
  AddUserState>
  with ClosedBlocGuard<AddUserEvent, AddUserState> {

      AddUserBloc() : super(AddUserState.initial()) {
      
          on<AddUserCurrentSceneEvent>(_onCurrentScene);
            on<AddUserTrigger01A19B5DB15C7B97A4A4E83878927FD3FormSubmitEvent>(_onTrigger01A19B5DB15C7B97A4A4E83878927FD3FormSubmit);
            on<AddUserTrigger01A19C6DE51E7FEDAB7C58B30CB956FFFormSubmitEvent>(_onTrigger01A19C6DE51E7FEDAB7C58B30CB956FFFormSubmit);
                }



                      FutureOr<void> _onCurrentScene(
                        AddUserCurrentSceneEvent event,
                        Emitter<AddUserState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }

                          FutureOr<void> _onTrigger01A19B5DB15C7B97A4A4E83878927FD3FormSubmit(
                            AddUserTrigger01A19B5DB15C7B97A4A4E83878927FD3FormSubmitEvent event,
                            Emitter<AddUserState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger01A19C6DE51E7FEDAB7C58B30CB956FFFormSubmit(
                            AddUserTrigger01A19C6DE51E7FEDAB7C58B30CB956FFFormSubmitEvent event,
                            Emitter<AddUserState> emit,
                              ) {
                               }


                                  }

