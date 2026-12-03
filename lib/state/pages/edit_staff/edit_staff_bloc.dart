import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:kuick_studio_export_flutter/state/pages/edit_staff/models/edit_staff_selected_category_ids.dart';
import 'package:kuick_studio_export_flutter/state/pages/edit_staff/models/edit_staff_category_obj.dart';
import 'package:kuick_studio_export_flutter/state/pages/edit_staff/models/edit_staff_tmp_cat_obj.dart';
export 'package:kuick_studio_export_flutter/state/pages/edit_staff/models/edit_staff_selected_category_ids.dart';
export 'package:kuick_studio_export_flutter/state/pages/edit_staff/models/edit_staff_category_obj.dart';
export 'package:kuick_studio_export_flutter/state/pages/edit_staff/models/edit_staff_tmp_cat_obj.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/staff_id_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/staff_id_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';

part 'edit_staff_event.dart';
part 'edit_staff_state.dart';

class EditStaffBloc extends Bloc<EditStaffEvent,
  EditStaffState>
  with ClosedBlocGuard<EditStaffEvent, EditStaffState> {

      EditStaffBloc() : super(EditStaffState.initial()) {
      
          on<EditStaffCurrentSceneEvent>(_onCurrentScene);
          on<EditStaffSelectedCategoryIdsEvent>(_onSelectedCategoryIds);
          on<EditStaffCategoryObjEvent>(_onCategoryObj);
          on<EditStaffTmpCatObjEvent>(_onTmpCatObj);
            on<EditStaffTrigger01A188557797764DAA53C783FC6BB5CAFormSubmitEvent>(_onTrigger01A188557797764DAA53C783FC6BB5CAFormSubmit);
            on<EditStaffTrigger01A1D01D0AA07D26AACB7D4E4D8AFE11OnLoadEvent>(_onTrigger01A1D01D0AA07D26AACB7D4E4D8AFE11OnLoad);
            on<EditStaffTrigger01A1D02B5CBA77DAAE5260222950C1B5OnLoadEvent>(_onTrigger01A1D02B5CBA77DAAE5260222950C1B5OnLoad);
            on<EditStaffTrigger01A18852FC5F7C6682EC2E27E1AF411CFormSubmitEvent>(_onTrigger01A18852FC5F7C6682EC2E27E1AF411CFormSubmit);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(EditStaffTrigger01A1D01D0AA07D26AACB7D4E4D8AFE11OnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(EditStaffTrigger01A1D02B5CBA77DAAE5260222950C1B5OnLoadEvent());
                }



                      FutureOr<void> _onCurrentScene(
                        EditStaffCurrentSceneEvent event,
                        Emitter<EditStaffState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onSelectedCategoryIds(
                        EditStaffSelectedCategoryIdsEvent event,
                        Emitter<EditStaffState> emit,
                          ) {
                          emit(state.copyWith(selectedCategoryIds: event.value));
                          }
                      FutureOr<void> _onCategoryObj(
                        EditStaffCategoryObjEvent event,
                        Emitter<EditStaffState> emit,
                          ) {
                          emit(state.copyWith(categoryObj: event.value));
                          }
                      FutureOr<void> _onTmpCatObj(
                        EditStaffTmpCatObjEvent event,
                        Emitter<EditStaffState> emit,
                          ) {
                          emit(state.copyWith(tmpCatObj: event.value));
                          }

                          FutureOr<void> _onTrigger01A188557797764DAA53C783FC6BB5CAFormSubmit(
                            EditStaffTrigger01A188557797764DAA53C783FC6BB5CAFormSubmitEvent event,
                            Emitter<EditStaffState> emit,
                              ) async {
                                dynamic staffIdResult;
        staffIdResult = await StaffIdUseCase(repository: StaffIdRepositoryImpl()).call(
          {
          "display_name": "",
          "phone": "",
          "is_active": 0
        },
          headers: {
              "Content-Type": "application/json",
              "Authorization": "Bearer {{token}}"
            },
          dynamicUrl: null,
        );
      if (staffIdResult?.isSuccess == true) {
      } else {
      }
 }
                          FutureOr<void> _onTrigger01A1D01D0AA07D26AACB7D4E4D8AFE11OnLoad(
                            EditStaffTrigger01A1D01D0AA07D26AACB7D4E4D8AFE11OnLoadEvent event,
                            Emitter<EditStaffState> emit,
                              ) {
                                      var l_categoryObj = state.categoryObj;
      final items = List<dynamic>.from(di<AppBloc>().state.categoryList as Iterable? ?? const []);
      for (final currentItem in items) {
        l_categoryObj = const EditStaffCategoryObj();
        emit(state.copyWith(categoryObj: l_categoryObj));
      }
 }
                          FutureOr<void> _onTrigger01A1D02B5CBA77DAAE5260222950C1B5OnLoad(
                            EditStaffTrigger01A1D02B5CBA77DAAE5260222950C1B5OnLoadEvent event,
                            Emitter<EditStaffState> emit,
                              ) {
                                    final items = List<dynamic>.from(di<AppBloc>().state.categoryList as Iterable? ?? const []);
      for (final currentItem in items) {
        // [engine:TODO break]
      }
 }
                          FutureOr<void> _onTrigger01A18852FC5F7C6682EC2E27E1AF411CFormSubmit(
                            EditStaffTrigger01A18852FC5F7C6682EC2E27E1AF411CFormSubmitEvent event,
                            Emitter<EditStaffState> emit,
                              ) {
                               }


                                  }

