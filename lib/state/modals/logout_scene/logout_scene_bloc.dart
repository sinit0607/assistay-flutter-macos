import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:qlib/qlib.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';

part 'logout_scene_event.dart';
part 'logout_scene_state.dart';

class LogoutSceneBloc extends Bloc<LogoutSceneEvent,
  LogoutSceneState>
  with ClosedBlocGuard<LogoutSceneEvent, LogoutSceneState>,
    QEffectEmitter<LogoutSceneEvent, LogoutSceneState> {

      LogoutSceneBloc() : super(LogoutSceneState.initial()) {
      
            on<LogoutSceneTrigger1550aa948e194ad3OnClickEvent>(_onTrigger1550aa948e194ad3OnClick);
            on<LogoutSceneTriggered5d2b91280d467eOnClickEvent>(_onTriggered5d2b91280d467eOnClick);
            on<LogoutSceneTrigger01A18D38C81C7634854C4588871DD768OnClickEvent>(_onTrigger01A18D38C81C7634854C4588871DD768OnClick);
                }




                          FutureOr<void> _onTrigger1550aa948e194ad3OnClick(
                            LogoutSceneTrigger1550aa948e194ad3OnClickEvent event,
                            Emitter<LogoutSceneState> emit,
                              ) {
                                      var l_token = di<AppBloc>().state.token;
        var l_loginData = di<AppBloc>().state.loginData;
        var l_navbarActiveBtn = di<AppBloc>().state.navbarActiveBtn;
        l_token = (di<AppBloc>().state.emptyValue.toString())?.toString() ?? '';
        di<AppBloc>().add(AppTokenEvent(l_token));
        l_loginData = AppLoginData.fromJsonValue(di<AppBloc>().state.emptyObject);
        di<AppBloc>().add(AppLoginDataEvent(l_loginData));
        l_navbarActiveBtn = "home";
        di<AppBloc>().add(AppNavbarActiveBtnEvent(l_navbarActiveBtn));
      emitEffect(const UiEffect.dismissModal());
      di.get<AppRouter>().toNamed('log-in', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTriggered5d2b91280d467eOnClick(
                            LogoutSceneTriggered5d2b91280d467eOnClickEvent event,
                            Emitter<LogoutSceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.dismissModal());
 }
                          FutureOr<void> _onTrigger01A18D38C81C7634854C4588871DD768OnClick(
                            LogoutSceneTrigger01A18D38C81C7634854C4588871DD768OnClickEvent event,
                            Emitter<LogoutSceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.dismissModal());
 }


                                  }

