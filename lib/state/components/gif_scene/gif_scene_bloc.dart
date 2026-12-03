import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'gif_scene_event.dart';
part 'gif_scene_state.dart';

class GifSceneBloc extends Bloc<GifSceneEvent,
  GifSceneState>
  with ClosedBlocGuard<GifSceneEvent, GifSceneState> {

      GifSceneBloc() : super(GifSceneState.initial()) {
      
                }






                                  }

