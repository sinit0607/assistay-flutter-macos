import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'staff_category_listing_scene_event.dart';
part 'staff_category_listing_scene_state.dart';

class StaffCategoryListingSceneBloc extends Bloc<StaffCategoryListingSceneEvent,
  StaffCategoryListingSceneState>
  with ClosedBlocGuard<StaffCategoryListingSceneEvent, StaffCategoryListingSceneState> {

      StaffCategoryListingSceneBloc() : super(StaffCategoryListingSceneState.initial()) {
      
                }






                                  }

