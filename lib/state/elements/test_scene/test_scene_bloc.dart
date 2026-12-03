import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'test_scene_event.dart';
part 'test_scene_state.dart';

class TestSceneBloc extends Bloc<TestSceneEvent,
  TestSceneState>
  with ClosedBlocGuard<TestSceneEvent, TestSceneState> {

      TestSceneBloc() : super(TestSceneState.initial()) {
      
                }






                                  }

