import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'logout_button_scene_event.dart';
part 'logout_button_scene_state.dart';

class LogoutButtonSceneBloc extends Bloc<LogoutButtonSceneEvent,
  LogoutButtonSceneState>
  with ClosedBlocGuard<LogoutButtonSceneEvent, LogoutButtonSceneState> {

      LogoutButtonSceneBloc() : super(LogoutButtonSceneState.initial()) {
      
                }






                                  }

