import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'icon_card_scene_event.dart';
part 'icon_card_scene_state.dart';

class IconCardSceneBloc extends Bloc<IconCardSceneEvent,
  IconCardSceneState>
  with ClosedBlocGuard<IconCardSceneEvent, IconCardSceneState> {

      IconCardSceneBloc() : super(IconCardSceneState.initial()) {
      
                }






                                  }

