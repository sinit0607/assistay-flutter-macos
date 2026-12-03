import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:kuick_studio_export_flutter/state/pages/add_staff/models/add_staff_selected_category_checked.dart';
import 'package:kuick_studio_export_flutter/state/pages/add_staff/models/add_staff_selected_category_array_obj.dart';
import 'package:kuick_studio_export_flutter/state/pages/add_staff/models/add_staff_new_category_list_array_object.dart';
import 'package:kuick_studio_export_flutter/state/pages/add_staff/models/add_staff_category_obj.dart';
import 'package:qlib/qlib.dart';
export 'package:kuick_studio_export_flutter/state/pages/add_staff/models/add_staff_selected_category_checked.dart';
export 'package:kuick_studio_export_flutter/state/pages/add_staff/models/add_staff_selected_category_array_obj.dart';
export 'package:kuick_studio_export_flutter/state/pages/add_staff/models/add_staff_new_category_list_array_object.dart';
export 'package:kuick_studio_export_flutter/state/pages/add_staff/models/add_staff_category_obj.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/admin_staff_post_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/admin_staff_post_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/directory_categories_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/directory_categories_repository_impl.dart';
import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';

part 'add_staff_event.dart';
part 'add_staff_state.dart';

class AddStaffBloc extends Bloc<AddStaffEvent,
  AddStaffState>
  with ClosedBlocGuard<AddStaffEvent, AddStaffState> {

      AddStaffBloc() : super(AddStaffState.initial()) {
      
          on<AddStaffCurrentSceneEvent>(_onCurrentScene);
          on<AddStaffSelectedCategoryCheckedEvent>(_onSelectedCategoryChecked);
          on<AddStaffSelectedCategoryArrayObjEvent>(_onSelectedCategoryArrayObj);
          on<AddStaffNewCategoryListArrayObjectEvent>(_onNewCategoryListArrayObject);
          on<AddStaffCategoryObjEvent>(_onCategoryObj);
            on<AddStaffTrigger01A1BF46C1B77E98BBD7B995F42C3548OnLoadEvent>(_onTrigger01A1BF46C1B77E98BBD7B995F42C3548OnLoad);
            on<AddStaffTrigger01A19BA67B85729A8C5C514CA91406E4FormSubmitEvent>(_onTrigger01A19BA67B85729A8C5C514CA91406E4FormSubmit);
            on<AddStaffTrigger01A19C6E0FAE735D8976074312BBC81CFormSubmitEvent>(_onTrigger01A19C6E0FAE735D8976074312BBC81CFormSubmit);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(AddStaffTrigger01A1BF46C1B77E98BBD7B995F42C3548OnLoadEvent());
                }



                      FutureOr<void> _onCurrentScene(
                        AddStaffCurrentSceneEvent event,
                        Emitter<AddStaffState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onSelectedCategoryChecked(
                        AddStaffSelectedCategoryCheckedEvent event,
                        Emitter<AddStaffState> emit,
                          ) {
                          emit(state.copyWith(selectedCategoryChecked: event.value));
                          }
                      FutureOr<void> _onSelectedCategoryArrayObj(
                        AddStaffSelectedCategoryArrayObjEvent event,
                        Emitter<AddStaffState> emit,
                          ) {
                          emit(state.copyWith(selectedCategoryArrayObj: event.value));
                          }
                      FutureOr<void> _onNewCategoryListArrayObject(
                        AddStaffNewCategoryListArrayObjectEvent event,
                        Emitter<AddStaffState> emit,
                          ) {
                          emit(state.copyWith(newCategoryListArrayObject: event.value));
                          }
                      FutureOr<void> _onCategoryObj(
                        AddStaffCategoryObjEvent event,
                        Emitter<AddStaffState> emit,
                          ) {
                          emit(state.copyWith(categoryObj: event.value));
                          }

                          FutureOr<void> _onTrigger01A1BF46C1B77E98BBD7B995F42C3548OnLoad(
                            AddStaffTrigger01A1BF46C1B77E98BBD7B995F42C3548OnLoadEvent event,
                            Emitter<AddStaffState> emit,
                              ) async {
                                dynamic directoryCategoriesResult;
        directoryCategoriesResult = await DirectoryCategoriesUseCase(repository: DirectoryCategoriesRepositoryImpl()).call(
          {},
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/directory/categories",
        );
      if ((((directoryCategoriesResult?.statusCode ?? qJsonPath((directoryCategoriesResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      }
 }
                          FutureOr<void> _onTrigger01A19BA67B85729A8C5C514CA91406E4FormSubmit(
                            AddStaffTrigger01A19BA67B85729A8C5C514CA91406E4FormSubmitEvent event,
                            Emitter<AddStaffState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger01A19C6E0FAE735D8976074312BBC81CFormSubmit(
                            AddStaffTrigger01A19C6E0FAE735D8976074312BBC81CFormSubmitEvent event,
                            Emitter<AddStaffState> emit,
                              ) {
                               }


                                  }

