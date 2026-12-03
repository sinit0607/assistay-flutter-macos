import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'accepted_scene_event.dart';
part 'accepted_scene_state.dart';

class AcceptedSceneBloc extends Bloc<AcceptedSceneEvent,
  AcceptedSceneState>
  with ClosedBlocGuard<AcceptedSceneEvent, AcceptedSceneState> {

      AcceptedSceneBloc() : super(AcceptedSceneState.initial()) {
      
                }






                                  }

