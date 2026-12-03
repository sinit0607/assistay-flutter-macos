import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'updates_scene_event.dart';
part 'updates_scene_state.dart';

class UpdatesSceneBloc extends Bloc<UpdatesSceneEvent,
  UpdatesSceneState>
  with ClosedBlocGuard<UpdatesSceneEvent, UpdatesSceneState> {

      UpdatesSceneBloc() : super(UpdatesSceneState.initial()) {
      
                }






                                  }

