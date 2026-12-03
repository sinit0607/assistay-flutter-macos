import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';

part 'logout_staff_scene_event.dart';
part 'logout_staff_scene_state.dart';

class LogoutStaffSceneBloc extends Bloc<LogoutStaffSceneEvent,
  LogoutStaffSceneState>
  with ClosedBlocGuard<LogoutStaffSceneEvent, LogoutStaffSceneState>,
    QEffectEmitter<LogoutStaffSceneEvent, LogoutStaffSceneState> {

      LogoutStaffSceneBloc() : super(LogoutStaffSceneState.initial()) {
      
            on<LogoutStaffSceneTriggerabd999e5c6ea4ddaOnClickEvent>(_onTriggerabd999e5c6ea4ddaOnClick);
            on<LogoutStaffSceneTriggerd8a5acfa4fe8436dOnClickEvent>(_onTriggerd8a5acfa4fe8436dOnClick);
            on<LogoutStaffSceneTrigger01A19B4B3DBF741F942E598429EEBCA8OnClickEvent>(_onTrigger01A19B4B3DBF741F942E598429EEBCA8OnClick);
                }




                          FutureOr<void> _onTriggerabd999e5c6ea4ddaOnClick(
                            LogoutStaffSceneTriggerabd999e5c6ea4ddaOnClickEvent event,
                            Emitter<LogoutStaffSceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.dismissModal());
 }
                          FutureOr<void> _onTriggerd8a5acfa4fe8436dOnClick(
                            LogoutStaffSceneTriggerd8a5acfa4fe8436dOnClickEvent event,
                            Emitter<LogoutStaffSceneState> emit,
                              ) {
                                    di.get<AppRouter>().toNamed('log-in', data: {"allowBackNavigation":true});
      emitEffect(const UiEffect.dismissModal());
 }
                          FutureOr<void> _onTrigger01A19B4B3DBF741F942E598429EEBCA8OnClick(
                            LogoutStaffSceneTrigger01A19B4B3DBF741F942E598429EEBCA8OnClickEvent event,
                            Emitter<LogoutStaffSceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.dismissModal());
 }


                                  }

