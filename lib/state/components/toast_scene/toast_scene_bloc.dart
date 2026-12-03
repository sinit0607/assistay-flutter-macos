import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'toast_scene_event.dart';
part 'toast_scene_state.dart';

class ToastSceneBloc extends Bloc<ToastSceneEvent,
  ToastSceneState>
  with ClosedBlocGuard<ToastSceneEvent, ToastSceneState> {

      ToastSceneBloc() : super(ToastSceneState.initial()) {
      
                }






                                  }

