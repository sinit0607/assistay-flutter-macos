import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'no_notification_scene_event.dart';
part 'no_notification_scene_state.dart';

class NoNotificationSceneBloc extends Bloc<NoNotificationSceneEvent,
  NoNotificationSceneState>
  with ClosedBlocGuard<NoNotificationSceneEvent, NoNotificationSceneState> {

      NoNotificationSceneBloc() : super(NoNotificationSceneState.initial()) {
      
                }






                                  }

