import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'cancel_step_scene_event.dart';
part 'cancel_step_scene_state.dart';

class CancelStepSceneBloc extends Bloc<CancelStepSceneEvent,
  CancelStepSceneState>
  with ClosedBlocGuard<CancelStepSceneEvent, CancelStepSceneState> {

      CancelStepSceneBloc() : super(CancelStepSceneState.initial()) {
      
                }






                                  }

