import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/admin_users_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/admin_users_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/admin_categories_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/admin_categories_repository_impl.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/admin_rooms_get_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/admin_rooms_get_repository_impl.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/admin_staff_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/admin_staff_repository_impl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';

part 'admin_settings_event.dart';
part 'admin_settings_state.dart';

class AdminSettingsBloc extends Bloc<AdminSettingsEvent,
  AdminSettingsState>
  with ClosedBlocGuard<AdminSettingsEvent, AdminSettingsState> {

      AdminSettingsBloc() : super(AdminSettingsState.initial()) {
      
          on<AdminSettingsCurrentSceneEvent>(_onCurrentScene);
            on<AdminSettingsTrigger01A18BD643B1762084535AD94781A173OnClickEvent>(_onTrigger01A18BD643B1762084535AD94781A173OnClick);
                }



                      FutureOr<void> _onCurrentScene(
                        AdminSettingsCurrentSceneEvent event,
                        Emitter<AdminSettingsState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }

                          FutureOr<void> _onTrigger01A18BD643B1762084535AD94781A173OnClick(
                            AdminSettingsTrigger01A18BD643B1762084535AD94781A173OnClickEvent event,
                            Emitter<AdminSettingsState> emit,
                              ) {
                                      var l_loginData = di<AppBloc>().state.loginData;
        l_loginData = const AppLoginData();
        di<AppBloc>().add(AppLoginDataEvent(l_loginData));
      di.get<AppRouter>().toNamed('log-in', data: {"allowBackNavigation":true});
 }


                                  }

