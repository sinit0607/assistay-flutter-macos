import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'header_scene_event.dart';
part 'header_scene_state.dart';

class HeaderSceneBloc extends Bloc<HeaderSceneEvent,
  HeaderSceneState>
  with ClosedBlocGuard<HeaderSceneEvent, HeaderSceneState> {

      HeaderSceneBloc() : super(HeaderSceneState.initial()) {
      
                }






                                  }

