import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:kuick_studio_export_flutter/state/elements/staff_category_listing/models/stuff_list_categories.dart';
export 'package:kuick_studio_export_flutter/state/elements/staff_category_listing/models/stuff_list_categories.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'staff_category_listing_event.dart';
part 'staff_category_listing_state.dart';

class StaffCategoryListingBloc extends Bloc<StaffCategoryListingEvent,
  StaffCategoryListingState>
  with ClosedBlocGuard<StaffCategoryListingEvent, StaffCategoryListingState> {

      StaffCategoryListingBloc({
      
      
      List<StuffListCategories>? initialStuffListCategories,
      }) : super(StaffCategoryListingState.initial().copyWith(
      stuffListCategories: initialStuffListCategories,
      )) {
      
          on<StaffCategoryListingCurrentSceneEvent>(_onCurrentScene);
          on<StaffCategoryListingStuffListCategoriesEvent>(_onStuffListCategories);
                }



                      FutureOr<void> _onCurrentScene(
                        StaffCategoryListingCurrentSceneEvent event,
                        Emitter<StaffCategoryListingState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onStuffListCategories(
                        StaffCategoryListingStuffListCategoriesEvent event,
                        Emitter<StaffCategoryListingState> emit,
                          ) {
                          emit(state.copyWith(stuffListCategories: event.value));
                          }



                                  }

