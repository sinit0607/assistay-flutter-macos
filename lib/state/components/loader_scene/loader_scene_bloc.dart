import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'loader_scene_event.dart';
part 'loader_scene_state.dart';

class LoaderSceneBloc extends Bloc<LoaderSceneEvent,
  LoaderSceneState>
  with ClosedBlocGuard<LoaderSceneEvent, LoaderSceneState> {

      LoaderSceneBloc() : super(LoaderSceneState.initial()) {
      
                }






                                  }

