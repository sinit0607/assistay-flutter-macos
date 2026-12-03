import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'category_scene_event.dart';
part 'category_scene_state.dart';

class CategorySceneBloc extends Bloc<CategorySceneEvent,
  CategorySceneState>
  with ClosedBlocGuard<CategorySceneEvent, CategorySceneState> {

      CategorySceneBloc() : super(CategorySceneState.initial()) {
      
                }






                                  }

