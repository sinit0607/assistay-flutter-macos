import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'staff_request_scene_event.dart';
part 'staff_request_scene_state.dart';

class StaffRequestSceneBloc extends Bloc<StaffRequestSceneEvent,
  StaffRequestSceneState>
  with ClosedBlocGuard<StaffRequestSceneEvent, StaffRequestSceneState> {

      StaffRequestSceneBloc() : super(StaffRequestSceneState.initial()) {
      
                }






                                  }

