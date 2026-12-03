import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'test2_scene_event.dart';
part 'test2_scene_state.dart';

class Test2SceneBloc extends Bloc<Test2SceneEvent,
  Test2SceneState>
  with ClosedBlocGuard<Test2SceneEvent, Test2SceneState> {

      Test2SceneBloc() : super(Test2SceneState.initial()) {
      
                }






                                  }

