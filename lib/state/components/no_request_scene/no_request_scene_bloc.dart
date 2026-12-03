import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'no_request_scene_event.dart';
part 'no_request_scene_state.dart';

class NoRequestSceneBloc extends Bloc<NoRequestSceneEvent,
  NoRequestSceneState>
  with ClosedBlocGuard<NoRequestSceneEvent, NoRequestSceneState> {

      NoRequestSceneBloc() : super(NoRequestSceneState.initial()) {
      
                }






                                  }

