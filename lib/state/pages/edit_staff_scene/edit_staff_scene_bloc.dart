import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:kuick_studio_export_flutter/state/pages/edit_staff_scene/models/edit_staff_scene_default_dropdown_state.dart';
import 'package:qlib/qlib.dart';
export 'package:kuick_studio_export_flutter/state/pages/edit_staff_scene/models/edit_staff_scene_default_dropdown_state.dart';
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
import 'package:app_router/app_router.dart';
import 'package:kuick_studio_export_flutter/state/pages/edit_staff/edit_staff_bloc.dart';

part 'edit_staff_scene_event.dart';
part 'edit_staff_scene_state.dart';

class EditStaffSceneBloc extends Bloc<EditStaffSceneEvent,
  EditStaffSceneState>
  with ClosedBlocGuard<EditStaffSceneEvent, EditStaffSceneState>,
    QEffectEmitter<EditStaffSceneEvent, EditStaffSceneState> {
    final EditStaffBloc pageBloc;

      EditStaffSceneBloc({
      
      required this.pageBloc,
      }) : super(EditStaffSceneState.initial()) {
      
          on<EditStaffSceneFormModelEvent>(_onFormModel);
          on<EditStaffSceneFormHeaderDataEvent>(_onFormHeaderData);
          on<EditStaffSceneFormMetaDataEvent>(_onFormMetaData);
          on<EditStaffSceneFormInputDataEvent>(_onFormInputData);
          on<EditStaffSceneFormMetaData48f1ab48d01eEvent>(_onFormMetaData48f1ab48d01e);
          on<EditStaffSceneFormHeaderData113bac1d1732Event>(_onFormHeaderData113bac1d1732);
          on<EditStaffSceneFormModel526cc5aa960dEvent>(_onFormModel526cc5aa960d);
          on<EditStaffSceneFormInputData01A188557A7A7BE6BF0DE6CC68219EEEEvent>(_onFormInputData01A188557A7A7BE6BF0DE6CC68219EEE);
          on<EditStaffSceneFormInputData01A19CD48BFA72399BC7A7890CBD0979Event>(_onFormInputData01A19CD48BFA72399BC7A7890CBD0979);
          on<EditStaffSceneFormHeaderData1b7a1dda48b3Event>(_onFormHeaderData1b7a1dda48b3);
          on<EditStaffSceneFormModel97e403cf1e2eEvent>(_onFormModel97e403cf1e2e);
          on<EditStaffSceneFormMetaDataD4a3076a2273Event>(_onFormMetaDataD4a3076a2273);
          on<EditStaffSceneFormMetaData572edb15d553Event>(_onFormMetaData572edb15d553);
          on<EditStaffSceneFormModel5358ce9b9429Event>(_onFormModel5358ce9b9429);
          on<EditStaffSceneFormHeaderData57b0c41323feEvent>(_onFormHeaderData57b0c41323fe);
          on<EditStaffSceneFormInputData01A19FF17CD0725DB0F5C2977AC06B32Event>(_onFormInputData01A19FF17CD0725DB0F5C2977AC06B32);
          on<EditStaffSceneFormInputData01A1A1024FC67493AF4E56E348BBF50CEvent>(_onFormInputData01A1A1024FC67493AF4E56E348BBF50C);
          on<EditStaffSceneFormMetaData49d51dac7c8dEvent>(_onFormMetaData49d51dac7c8d);
          on<EditStaffSceneFormModelB47747e5612eEvent>(_onFormModelB47747e5612e);
          on<EditStaffSceneFormHeaderDataDff846b54b3eEvent>(_onFormHeaderDataDff846b54b3e);
          on<EditStaffSceneFormInputData01A1A1025BDA768080963504CEF0C76AEvent>(_onFormInputData01A1A1025BDA768080963504CEF0C76A);
          on<EditStaffSceneFormModel2787ff151328Event>(_onFormModel2787ff151328);
          on<EditStaffSceneFormMetaData1f1a412c7897Event>(_onFormMetaData1f1a412c7897);
          on<EditStaffSceneFormHeaderData3d8bd2fa3e52Event>(_onFormHeaderData3d8bd2fa3e52);
          on<EditStaffSceneDefaultDropdownStateEvent>(_onDefaultDropdownState);
            on<EditStaffSceneTrigger05bc77095fab4112OnClickEvent>(_onTrigger05bc77095fab4112OnClick);
            on<EditStaffSceneTrigger19f885794e314e62FormSubmitEvent>(_onTrigger19f885794e314e62FormSubmit);
            on<EditStaffSceneTrigger30356bd3f21b40f4OnClickEvent>(_onTrigger30356bd3f21b40f4OnClick);
            on<EditStaffSceneTrigger72c219802ab04dd2OnClickEvent>(_onTrigger72c219802ab04dd2OnClick);
            on<EditStaffSceneTrigger7e0dee2e2b634a98OnClickEvent>(_onTrigger7e0dee2e2b634a98OnClick);
            on<EditStaffSceneTrigger81737a010f414485OnClickEvent>(_onTrigger81737a010f414485OnClick);
            on<EditStaffSceneTrigger8f22e24de6974b48OnClickEvent>(_onTrigger8f22e24de6974b48OnClick);
            on<EditStaffSceneTriggera1c3ec327e3e41b7OnClickEvent>(_onTriggera1c3ec327e3e41b7OnClick);
            on<EditStaffSceneTriggerf8012a6984ff411eOnClickEvent>(_onTriggerf8012a6984ff411eOnClick);
            on<EditStaffSceneTrigger01A188557797764DAA53C783FC6BB5CAFormSubmitEvent>(_onTrigger01A188557797764DAA53C783FC6BB5CAFormSubmit);
            on<EditStaffSceneTrigger01A1D01D0AA07D26AACB7D4E4D8AFE11OnLoadEvent>(_onTrigger01A1D01D0AA07D26AACB7D4E4D8AFE11OnLoad);
            on<EditStaffSceneTrigger01A1D02B5CBA77DAAE5260222950C1B5OnLoadEvent>(_onTrigger01A1D02B5CBA77DAAE5260222950C1B5OnLoad);
            on<EditStaffSceneTrigger01A18852FC5F7C6682EC2E27E1AF411CFormSubmitEvent>(_onTrigger01A18852FC5F7C6682EC2E27E1AF411CFormSubmit);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(EditStaffSceneTrigger01A1D01D0AA07D26AACB7D4E4D8AFE11OnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(EditStaffSceneTrigger01A1D02B5CBA77DAAE5260222950C1B5OnLoadEvent());
                }



                      FutureOr<void> _onFormModel(
                        EditStaffSceneFormModelEvent event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel: event.value));
                          }
                      FutureOr<void> _onFormHeaderData(
                        EditStaffSceneFormHeaderDataEvent event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData: event.value));
                          }
                      FutureOr<void> _onFormMetaData(
                        EditStaffSceneFormMetaDataEvent event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData: event.value));
                          }
                      FutureOr<void> _onFormInputData(
                        EditStaffSceneFormInputDataEvent event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData: event.value));
                          }
                      FutureOr<void> _onFormMetaData48f1ab48d01e(
                        EditStaffSceneFormMetaData48f1ab48d01eEvent event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData48f1ab48d01e: event.value));
                          }
                      FutureOr<void> _onFormHeaderData113bac1d1732(
                        EditStaffSceneFormHeaderData113bac1d1732Event event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData113bac1d1732: event.value));
                          }
                      FutureOr<void> _onFormModel526cc5aa960d(
                        EditStaffSceneFormModel526cc5aa960dEvent event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel526cc5aa960d: event.value));
                          }
                      FutureOr<void> _onFormInputData01A188557A7A7BE6BF0DE6CC68219EEE(
                        EditStaffSceneFormInputData01A188557A7A7BE6BF0DE6CC68219EEEEvent event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A188557A7A7BE6BF0DE6CC68219EEE: event.value));
                          }
                      FutureOr<void> _onFormInputData01A19CD48BFA72399BC7A7890CBD0979(
                        EditStaffSceneFormInputData01A19CD48BFA72399BC7A7890CBD0979Event event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A19CD48BFA72399BC7A7890CBD0979: event.value));
                          }
                      FutureOr<void> _onFormHeaderData1b7a1dda48b3(
                        EditStaffSceneFormHeaderData1b7a1dda48b3Event event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData1b7a1dda48b3: event.value));
                          }
                      FutureOr<void> _onFormModel97e403cf1e2e(
                        EditStaffSceneFormModel97e403cf1e2eEvent event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel97e403cf1e2e: event.value));
                          }
                      FutureOr<void> _onFormMetaDataD4a3076a2273(
                        EditStaffSceneFormMetaDataD4a3076a2273Event event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataD4a3076a2273: event.value));
                          }
                      FutureOr<void> _onFormMetaData572edb15d553(
                        EditStaffSceneFormMetaData572edb15d553Event event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData572edb15d553: event.value));
                          }
                      FutureOr<void> _onFormModel5358ce9b9429(
                        EditStaffSceneFormModel5358ce9b9429Event event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel5358ce9b9429: event.value));
                          }
                      FutureOr<void> _onFormHeaderData57b0c41323fe(
                        EditStaffSceneFormHeaderData57b0c41323feEvent event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData57b0c41323fe: event.value));
                          }
                      FutureOr<void> _onFormInputData01A19FF17CD0725DB0F5C2977AC06B32(
                        EditStaffSceneFormInputData01A19FF17CD0725DB0F5C2977AC06B32Event event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A19FF17CD0725DB0F5C2977AC06B32: event.value));
                          }
                      FutureOr<void> _onFormInputData01A1A1024FC67493AF4E56E348BBF50C(
                        EditStaffSceneFormInputData01A1A1024FC67493AF4E56E348BBF50CEvent event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A1A1024FC67493AF4E56E348BBF50C: event.value));
                          }
                      FutureOr<void> _onFormMetaData49d51dac7c8d(
                        EditStaffSceneFormMetaData49d51dac7c8dEvent event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData49d51dac7c8d: event.value));
                          }
                      FutureOr<void> _onFormModelB47747e5612e(
                        EditStaffSceneFormModelB47747e5612eEvent event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formModelB47747e5612e: event.value));
                          }
                      FutureOr<void> _onFormHeaderDataDff846b54b3e(
                        EditStaffSceneFormHeaderDataDff846b54b3eEvent event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderDataDff846b54b3e: event.value));
                          }
                      FutureOr<void> _onFormInputData01A1A1025BDA768080963504CEF0C76A(
                        EditStaffSceneFormInputData01A1A1025BDA768080963504CEF0C76AEvent event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A1A1025BDA768080963504CEF0C76A: event.value));
                          }
                      FutureOr<void> _onFormModel2787ff151328(
                        EditStaffSceneFormModel2787ff151328Event event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel2787ff151328: event.value));
                          }
                      FutureOr<void> _onFormMetaData1f1a412c7897(
                        EditStaffSceneFormMetaData1f1a412c7897Event event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData1f1a412c7897: event.value));
                          }
                      FutureOr<void> _onFormHeaderData3d8bd2fa3e52(
                        EditStaffSceneFormHeaderData3d8bd2fa3e52Event event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData3d8bd2fa3e52: event.value));
                          }
                      FutureOr<void> _onDefaultDropdownState(
                        EditStaffSceneDefaultDropdownStateEvent event,
                        Emitter<EditStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(defaultDropdownState: event.value));
                          }

                          FutureOr<void> _onTrigger05bc77095fab4112OnClick(
                            EditStaffSceneTrigger05bc77095fab4112OnClickEvent event,
                            Emitter<EditStaffSceneState> emit,
                              ) {
                                      var l_tmpCatObj = pageBloc.state.tmpCatObj;
        var l_categoryList = di<AppBloc>().state.categoryList;
        var l_selectedStaffForEdit = di<AppBloc>().state.selectedStaffForEdit;
        l_tmpCatObj = (l_tmpCatObj).copyWith(
          id: event.item?.category_id,
          name: event.item?.name,
        );
        pageBloc.add(EditStaffTmpCatObjEvent(l_tmpCatObj));
        l_categoryList = AppCategoryList.listFromJsonValue(pushEnd(l_categoryList, l_tmpCatObj));
        di<AppBloc>().add(AppCategoryListEvent(l_categoryList));
        l_selectedStaffForEdit = (di<AppBloc>().state.selectedStaffForEdit).copyWith(
          categories: AppSelectedStaffForEditCategoriesItem.listFromJsonValue(popFromIndex(l_selectedStaffForEdit.categories, (event.itemIndex ?? 0))),
        );
        di<AppBloc>().add(AppSelectedStaffForEditEvent(l_selectedStaffForEdit));
 }
                          FutureOr<void> _onTrigger19f885794e314e62FormSubmit(
                            EditStaffSceneTrigger19f885794e314e62FormSubmitEvent event,
                            Emitter<EditStaffSceneState> emit,
                              ) async {
                                  emit(state.copyWith(formInputData01A1A1025BDA768080963504CEF0C76A: Map<String, dynamic>.from(state.formInputData01A1A1025BDA768080963504CEF0C76A)..addAll(QFormManager().getFormData('19f885794e314e62'))));
        var l_selectedCategoryIds = pageBloc.state.selectedCategoryIds;
        var l_toast = di<AppBloc>().state.toast;
  dynamic staffIdResult;
      final items = List<dynamic>.from(di<AppBloc>().state.selectedStaffForEdit?.categories as Iterable? ?? const []);
      for (final currentItem in items) {
        l_selectedCategoryIds = EditStaffSelectedCategoryIds.listFromJsonValue(pushBeginning(l_selectedCategoryIds, currentItem['category_id']));
        pageBloc.add(EditStaffSelectedCategoryIdsEvent(l_selectedCategoryIds));
      }
        staffIdResult = await StaffIdUseCase(repository: StaffIdRepositoryImpl()).call(
          {
          "display_name": state.formInputData01A1A1025BDA768080963504CEF0C76A?['displayname'],
          "phone": state.formInputData01A1A1025BDA768080963504CEF0C76A?['number'],
          "is_active": state.formInputData01A1A1025BDA768080963504CEF0C76A?['staff_status'],
          "category_ids": l_selectedCategoryIds
        },
          headers: {
              "Content-Type": "application/json",
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/staff/${di<AppBloc>().state.selectedStaffForEdit?.id}",
        );
      if (((((staffIdResult?.statusCode ?? qJsonPath((staffIdResult.dataOrNull as dynamic), const <Object>['statusCode']))) ?? 0) >= 200)) {
      if (((qJsonPath((staffIdResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_toast = (di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((staffIdResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((staffIdResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      di.get<AppRouter>().toNamed('staff-list', data: {"allowBackNavigation":true});
      }
      }
      else {
        l_toast = ((di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((staffIdResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((staffIdResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        )).copyWith(
          msg: (qJsonPath((staffIdResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((staffIdResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      }
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
 }
                          FutureOr<void> _onTrigger30356bd3f21b40f4OnClick(
                            EditStaffSceneTrigger30356bd3f21b40f4OnClickEvent event,
                            Emitter<EditStaffSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger72c219802ab04dd2OnClick(
                            EditStaffSceneTrigger72c219802ab04dd2OnClickEvent event,
                            Emitter<EditStaffSceneState> emit,
                              ) {
                                      var l_tmpCatObj = pageBloc.state.tmpCatObj;
        var l_categoryList = di<AppBloc>().state.categoryList;
        var l_selectedStaffForEdit = di<AppBloc>().state.selectedStaffForEdit;
        l_tmpCatObj = (l_tmpCatObj).copyWith(
          category_id: event.item?.id,
          name: event.item?.name,
        );
        pageBloc.add(EditStaffTmpCatObjEvent(l_tmpCatObj));
        l_selectedStaffForEdit = (di<AppBloc>().state.selectedStaffForEdit).copyWith(
          categories: AppSelectedStaffForEditCategoriesItem.listFromJsonValue(pushBeginning(l_selectedStaffForEdit.categories, l_tmpCatObj)),
        );
        di<AppBloc>().add(AppSelectedStaffForEditEvent(l_selectedStaffForEdit));
        l_categoryList = AppCategoryList.listFromJsonValue(popFromIndex(l_categoryList, (event.itemIndex ?? 0)));
        di<AppBloc>().add(AppCategoryListEvent(l_categoryList));
 }
                          FutureOr<void> _onTrigger7e0dee2e2b634a98OnClick(
                            EditStaffSceneTrigger7e0dee2e2b634a98OnClickEvent event,
                            Emitter<EditStaffSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger81737a010f414485OnClick(
                            EditStaffSceneTrigger81737a010f414485OnClickEvent event,
                            Emitter<EditStaffSceneState> emit,
                              ) {
                                    emitEffect(UiEffect.formSubmit(formId: '19f885794e314e62'));
 }
                          FutureOr<void> _onTrigger8f22e24de6974b48OnClick(
                            EditStaffSceneTrigger8f22e24de6974b48OnClickEvent event,
                            Emitter<EditStaffSceneState> emit,
                              ) {
                                    emitEffect(UiEffect.dialog(componentId: '01A1A0D8A40B7F2BB80554F10F0BDEE4', payload: {'deleteId': di<AppBloc>().state.selectedStaffForEdit?.id?.toString() ?? '', 'actionName': "Delete staff", 'routeName': "staff"}));
 }
                          FutureOr<void> _onTriggera1c3ec327e3e41b7OnClick(
                            EditStaffSceneTriggera1c3ec327e3e41b7OnClickEvent event,
                            Emitter<EditStaffSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTriggerf8012a6984ff411eOnClick(
                            EditStaffSceneTriggerf8012a6984ff411eOnClickEvent event,
                            Emitter<EditStaffSceneState> emit,
                              ) {
                                    emitEffect(UiEffect.dialog(componentId: '01A1A0D8A40B7F2BB80554F10F0BDEE4', payload: {'deleteId': di<AppBloc>().state.selectedStaffForEdit?.id?.toString() ?? '', 'actionName': "Delete staff", 'routeName': "staff"}));
 }
                          FutureOr<void> _onTrigger01A188557797764DAA53C783FC6BB5CAFormSubmit(
                            EditStaffSceneTrigger01A188557797764DAA53C783FC6BB5CAFormSubmitEvent event,
                            Emitter<EditStaffSceneState> emit,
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
                            EditStaffSceneTrigger01A1D01D0AA07D26AACB7D4E4D8AFE11OnLoadEvent event,
                            Emitter<EditStaffSceneState> emit,
                              ) {
                                      var l_categoryObj = pageBloc.state.categoryObj;
      final items = List<dynamic>.from(di<AppBloc>().state.categoryList as Iterable? ?? const []);
      for (final currentItem in items) {
        l_categoryObj = const EditStaffCategoryObj();
        pageBloc.add(EditStaffCategoryObjEvent(l_categoryObj));
      }
 }
                          FutureOr<void> _onTrigger01A1D02B5CBA77DAAE5260222950C1B5OnLoad(
                            EditStaffSceneTrigger01A1D02B5CBA77DAAE5260222950C1B5OnLoadEvent event,
                            Emitter<EditStaffSceneState> emit,
                              ) {
                                    final items = List<dynamic>.from(di<AppBloc>().state.categoryList as Iterable? ?? const []);
      for (final currentItem in items) {
        // [engine:TODO break]
      }
 }
                          FutureOr<void> _onTrigger01A18852FC5F7C6682EC2E27E1AF411CFormSubmit(
                            EditStaffSceneTrigger01A18852FC5F7C6682EC2E27E1AF411CFormSubmitEvent event,
                            Emitter<EditStaffSceneState> emit,
                              ) {
                               }


                                  }

