import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:kuick_studio_export_flutter/state/pages/add_staff_scene/models/add_staff_scene_default_dropdown_state.dart';
import 'package:qlib/qlib.dart';
export 'package:kuick_studio_export_flutter/state/pages/add_staff_scene/models/add_staff_scene_default_dropdown_state.dart';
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
import 'package:app_router/app_router.dart';
import 'package:kuick_studio_export_flutter/state/pages/add_staff/add_staff_bloc.dart';

part 'add_staff_scene_event.dart';
part 'add_staff_scene_state.dart';

class AddStaffSceneBloc extends Bloc<AddStaffSceneEvent,
  AddStaffSceneState>
  with ClosedBlocGuard<AddStaffSceneEvent, AddStaffSceneState>,
    QEffectEmitter<AddStaffSceneEvent, AddStaffSceneState> {
    final AddStaffBloc pageBloc;

      AddStaffSceneBloc({
      
      required this.pageBloc,
      }) : super(AddStaffSceneState.initial()) {
      
          on<AddStaffSceneFormInputDataEvent>(_onFormInputData);
          on<AddStaffSceneFormHeaderDataEvent>(_onFormHeaderData);
          on<AddStaffSceneFormMetaDataEvent>(_onFormMetaData);
          on<AddStaffSceneFormModelEvent>(_onFormModel);
          on<AddStaffSceneFormModel919f00e2e22aEvent>(_onFormModel919f00e2e22a);
          on<AddStaffSceneFormInputData01A19CC541697988932BC7FA07F4ABBFEvent>(_onFormInputData01A19CC541697988932BC7FA07F4ABBF);
          on<AddStaffSceneFormMetaDataBf34df4880c8Event>(_onFormMetaDataBf34df4880c8);
          on<AddStaffSceneFormHeaderData383c1158732bEvent>(_onFormHeaderData383c1158732b);
          on<AddStaffSceneFormInputData01A19C5CB0D474169FFED321163A041FEvent>(_onFormInputData01A19C5CB0D474169FFED321163A041F);
          on<AddStaffSceneFormMetaData906ebcbcff6eEvent>(_onFormMetaData906ebcbcff6e);
          on<AddStaffSceneFormHeaderData2475855d80a6Event>(_onFormHeaderData2475855d80a6);
          on<AddStaffSceneFormModel0ba9d1fb9833Event>(_onFormModel0ba9d1fb9833);
          on<AddStaffSceneFormMetaDataA37d4f522cddEvent>(_onFormMetaDataA37d4f522cdd);
          on<AddStaffSceneFormModelFe37bc8415baEvent>(_onFormModelFe37bc8415ba);
          on<AddStaffSceneFormHeaderData80b107dafe16Event>(_onFormHeaderData80b107dafe16);
          on<AddStaffSceneFormInputData01A19CC62E467DDBA4D0DEDF28BC89C7Event>(_onFormInputData01A19CC62E467DDBA4D0DEDF28BC89C7);
          on<AddStaffSceneFormHeaderData03819d82c3e6Event>(_onFormHeaderData03819d82c3e6);
          on<AddStaffSceneFormInputData01A1A13F797173AABB455D70CBBEBAB5Event>(_onFormInputData01A1A13F797173AABB455D70CBBEBAB5);
          on<AddStaffSceneFormMetaData40644f5dc922Event>(_onFormMetaData40644f5dc922);
          on<AddStaffSceneFormHeaderData3acd35f9e46cEvent>(_onFormHeaderData3acd35f9e46c);
          on<AddStaffSceneFormModel8a750aed71b1Event>(_onFormModel8a750aed71b1);
          on<AddStaffSceneDefaultDropdownStateEvent>(_onDefaultDropdownState);
            on<AddStaffSceneTrigger7121e73f672c4c97OnLoadEvent>(_onTrigger7121e73f672c4c97OnLoad);
            on<AddStaffSceneTrigger7388630f56754731OnClickEvent>(_onTrigger7388630f56754731OnClick);
            on<AddStaffSceneTrigger9fa24f41d4404625OnClickEvent>(_onTrigger9fa24f41d4404625OnClick);
            on<AddStaffSceneTriggerd8b8103706ec465cFormSubmitEvent>(_onTriggerd8b8103706ec465cFormSubmit);
            on<AddStaffSceneTriggerd9189addbad64f71OnClickEvent>(_onTriggerd9189addbad64f71OnClick);
            on<AddStaffSceneTriggerdbc6d37778b24eefOnClickEvent>(_onTriggerdbc6d37778b24eefOnClick);
            on<AddStaffSceneTriggerfecb7a5e8b8142cbOnClickEvent>(_onTriggerfecb7a5e8b8142cbOnClick);
            on<AddStaffSceneTrigger01A1BF46C1B77E98BBD7B995F42C3548OnLoadEvent>(_onTrigger01A1BF46C1B77E98BBD7B995F42C3548OnLoad);
            on<AddStaffSceneTrigger01A19BA67B85729A8C5C514CA91406E4FormSubmitEvent>(_onTrigger01A19BA67B85729A8C5C514CA91406E4FormSubmit);
            on<AddStaffSceneTrigger01A19C6E0FAE735D8976074312BBC81CFormSubmitEvent>(_onTrigger01A19C6E0FAE735D8976074312BBC81CFormSubmit);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(AddStaffSceneTrigger7121e73f672c4c97OnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(AddStaffSceneTrigger01A1BF46C1B77E98BBD7B995F42C3548OnLoadEvent());
                }



                      FutureOr<void> _onFormInputData(
                        AddStaffSceneFormInputDataEvent event,
                        Emitter<AddStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData: event.value));
                          }
                      FutureOr<void> _onFormHeaderData(
                        AddStaffSceneFormHeaderDataEvent event,
                        Emitter<AddStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData: event.value));
                          }
                      FutureOr<void> _onFormMetaData(
                        AddStaffSceneFormMetaDataEvent event,
                        Emitter<AddStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData: event.value));
                          }
                      FutureOr<void> _onFormModel(
                        AddStaffSceneFormModelEvent event,
                        Emitter<AddStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel: event.value));
                          }
                      FutureOr<void> _onFormModel919f00e2e22a(
                        AddStaffSceneFormModel919f00e2e22aEvent event,
                        Emitter<AddStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel919f00e2e22a: event.value));
                          }
                      FutureOr<void> _onFormInputData01A19CC541697988932BC7FA07F4ABBF(
                        AddStaffSceneFormInputData01A19CC541697988932BC7FA07F4ABBFEvent event,
                        Emitter<AddStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A19CC541697988932BC7FA07F4ABBF: event.value));
                          }
                      FutureOr<void> _onFormMetaDataBf34df4880c8(
                        AddStaffSceneFormMetaDataBf34df4880c8Event event,
                        Emitter<AddStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataBf34df4880c8: event.value));
                          }
                      FutureOr<void> _onFormHeaderData383c1158732b(
                        AddStaffSceneFormHeaderData383c1158732bEvent event,
                        Emitter<AddStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData383c1158732b: event.value));
                          }
                      FutureOr<void> _onFormInputData01A19C5CB0D474169FFED321163A041F(
                        AddStaffSceneFormInputData01A19C5CB0D474169FFED321163A041FEvent event,
                        Emitter<AddStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A19C5CB0D474169FFED321163A041F: event.value));
                          }
                      FutureOr<void> _onFormMetaData906ebcbcff6e(
                        AddStaffSceneFormMetaData906ebcbcff6eEvent event,
                        Emitter<AddStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData906ebcbcff6e: event.value));
                          }
                      FutureOr<void> _onFormHeaderData2475855d80a6(
                        AddStaffSceneFormHeaderData2475855d80a6Event event,
                        Emitter<AddStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData2475855d80a6: event.value));
                          }
                      FutureOr<void> _onFormModel0ba9d1fb9833(
                        AddStaffSceneFormModel0ba9d1fb9833Event event,
                        Emitter<AddStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel0ba9d1fb9833: event.value));
                          }
                      FutureOr<void> _onFormMetaDataA37d4f522cdd(
                        AddStaffSceneFormMetaDataA37d4f522cddEvent event,
                        Emitter<AddStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataA37d4f522cdd: event.value));
                          }
                      FutureOr<void> _onFormModelFe37bc8415ba(
                        AddStaffSceneFormModelFe37bc8415baEvent event,
                        Emitter<AddStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formModelFe37bc8415ba: event.value));
                          }
                      FutureOr<void> _onFormHeaderData80b107dafe16(
                        AddStaffSceneFormHeaderData80b107dafe16Event event,
                        Emitter<AddStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData80b107dafe16: event.value));
                          }
                      FutureOr<void> _onFormInputData01A19CC62E467DDBA4D0DEDF28BC89C7(
                        AddStaffSceneFormInputData01A19CC62E467DDBA4D0DEDF28BC89C7Event event,
                        Emitter<AddStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A19CC62E467DDBA4D0DEDF28BC89C7: event.value));
                          }
                      FutureOr<void> _onFormHeaderData03819d82c3e6(
                        AddStaffSceneFormHeaderData03819d82c3e6Event event,
                        Emitter<AddStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData03819d82c3e6: event.value));
                          }
                      FutureOr<void> _onFormInputData01A1A13F797173AABB455D70CBBEBAB5(
                        AddStaffSceneFormInputData01A1A13F797173AABB455D70CBBEBAB5Event event,
                        Emitter<AddStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A1A13F797173AABB455D70CBBEBAB5: event.value));
                          }
                      FutureOr<void> _onFormMetaData40644f5dc922(
                        AddStaffSceneFormMetaData40644f5dc922Event event,
                        Emitter<AddStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData40644f5dc922: event.value));
                          }
                      FutureOr<void> _onFormHeaderData3acd35f9e46c(
                        AddStaffSceneFormHeaderData3acd35f9e46cEvent event,
                        Emitter<AddStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData3acd35f9e46c: event.value));
                          }
                      FutureOr<void> _onFormModel8a750aed71b1(
                        AddStaffSceneFormModel8a750aed71b1Event event,
                        Emitter<AddStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel8a750aed71b1: event.value));
                          }
                      FutureOr<void> _onDefaultDropdownState(
                        AddStaffSceneDefaultDropdownStateEvent event,
                        Emitter<AddStaffSceneState> emit,
                          ) {
                          emit(state.copyWith(defaultDropdownState: event.value));
                          }

                          FutureOr<void> _onTrigger7121e73f672c4c97OnLoad(
                            AddStaffSceneTrigger7121e73f672c4c97OnLoadEvent event,
                            Emitter<AddStaffSceneState> emit,
                              ) {
                                      var l_categoryObj = pageBloc.state.categoryObj;
        var l_newCategoryListArrayObject = pageBloc.state.newCategoryListArrayObject;
      final items = List<dynamic>.from(di<AppBloc>().state.categoryList as Iterable? ?? const []);
      for (final currentItem in items) {
        l_categoryObj = (l_categoryObj).copyWith(
        id: currentItem?.id,
        name: currentItem?.name,
        is_checked: "false",
        );
        pageBloc.add(AddStaffCategoryObjEvent(l_categoryObj));
        l_newCategoryListArrayObject = AddStaffNewCategoryListArrayObject.listFromJsonValue(pushBeginning(l_newCategoryListArrayObject, l_categoryObj));
        pageBloc.add(AddStaffNewCategoryListArrayObjectEvent(l_newCategoryListArrayObject));
      }
 }
                          FutureOr<void> _onTrigger7388630f56754731OnClick(
                            AddStaffSceneTrigger7388630f56754731OnClickEvent event,
                            Emitter<AddStaffSceneState> emit,
                              ) {
                                    emitEffect(UiEffect.formSubmit(formId: 'd8b8103706ec465c'));
 }
                          FutureOr<void> _onTrigger9fa24f41d4404625OnClick(
                            AddStaffSceneTrigger9fa24f41d4404625OnClickEvent event,
                            Emitter<AddStaffSceneState> emit,
                              ) {
                                      var l_newCategoryListArrayObject = pageBloc.state.newCategoryListArrayObject;
      if (((l_newCategoryListArrayObject?.elementAtOrNull((event.itemIndex ?? 0))?.is_checked).toString() == (true).toString())) {
        l_newCategoryListArrayObject = (() {
        final list = List<AddStaffNewCategoryListArrayObject>.from(l_newCategoryListArrayObject);
        if (list.length > (event.itemIndex ?? 0)) {
          list[(event.itemIndex ?? 0)] = list[(event.itemIndex ?? 0)].copyWith(is_checked: "false");
        }
        return list;
      })();
        pageBloc.add(AddStaffNewCategoryListArrayObjectEvent(l_newCategoryListArrayObject));
      }
      else {
        l_newCategoryListArrayObject = (() {
        final list = List<AddStaffNewCategoryListArrayObject>.from((() {
        final list = List<AddStaffNewCategoryListArrayObject>.from(l_newCategoryListArrayObject);
        if (list.length > (event.itemIndex ?? 0)) {
          list[(event.itemIndex ?? 0)] = list[(event.itemIndex ?? 0)].copyWith(is_checked: "false");
        }
        return list;
      })());
        if (list.length > (event.itemIndex ?? 0)) {
          list[(event.itemIndex ?? 0)] = list[(event.itemIndex ?? 0)].copyWith(is_checked: "true");
        }
        return list;
      })();
        pageBloc.add(AddStaffNewCategoryListArrayObjectEvent(l_newCategoryListArrayObject));
      }
 }
                          FutureOr<void> _onTriggerd8b8103706ec465cFormSubmit(
                            AddStaffSceneTriggerd8b8103706ec465cFormSubmitEvent event,
                            Emitter<AddStaffSceneState> emit,
                              ) async {
                                  emit(state.copyWith(formInputData01A19CC62E467DDBA4D0DEDF28BC89C7: Map<String, dynamic>.from(state.formInputData01A19CC62E467DDBA4D0DEDF28BC89C7)..addAll(QFormManager().getFormData('d8b8103706ec465c'))));
        var l_selectedCategoryChecked = pageBloc.state.selectedCategoryChecked;
        var l_toast = di<AppBloc>().state.toast;
  dynamic adminStaffPostResult;
      final items = List<dynamic>.from(pageBloc.state.newCategoryListArrayObject as Iterable? ?? const []);
      for (final currentItem in items) {
        if (((currentItem?.is_checked).toString() == (true).toString())) {
        l_selectedCategoryChecked = AddStaffSelectedCategoryChecked.listFromJsonValue(pushEnd(l_selectedCategoryChecked, currentItem['id']));
        pageBloc.add(AddStaffSelectedCategoryCheckedEvent(l_selectedCategoryChecked));
        }
      }
        adminStaffPostResult = await AdminStaffPostUseCase(repository: AdminStaffPostRepositoryImpl()).call(
          {
          "username": state.formInputData01A19CC62E467DDBA4D0DEDF28BC89C7?['username'],
          "pin": state.formInputData01A19CC62E467DDBA4D0DEDF28BC89C7?['pin'],
          "display_name": state.formInputData01A19CC62E467DDBA4D0DEDF28BC89C7?['text_copy1'],
          "phone": state.formInputData01A19CC62E467DDBA4D0DEDF28BC89C7?['phone'],
          "category_ids": l_selectedCategoryChecked
        },
          headers: {
              "Content-Type": "application/json",
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/staff",
        );
      if (((((adminStaffPostResult?.statusCode ?? qJsonPath((adminStaffPostResult.dataOrNull as dynamic), const <Object>['statusCode']))) ?? 0) >= 200)) {
      if (((qJsonPath((adminStaffPostResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_toast = (di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((adminStaffPostResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((adminStaffPostResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      di.get<AppRouter>().toNamed('staff-list', data: {"allowBackNavigation":true});
      }
      }
      else {
        l_toast = ((di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((adminStaffPostResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((adminStaffPostResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        )).copyWith(
          msg: (qJsonPath((adminStaffPostResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((adminStaffPostResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      }
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
 }
                          FutureOr<void> _onTriggerd9189addbad64f71OnClick(
                            AddStaffSceneTriggerd9189addbad64f71OnClickEvent event,
                            Emitter<AddStaffSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTriggerdbc6d37778b24eefOnClick(
                            AddStaffSceneTriggerdbc6d37778b24eefOnClickEvent event,
                            Emitter<AddStaffSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTriggerfecb7a5e8b8142cbOnClick(
                            AddStaffSceneTriggerfecb7a5e8b8142cbOnClickEvent event,
                            Emitter<AddStaffSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger01A1BF46C1B77E98BBD7B995F42C3548OnLoad(
                            AddStaffSceneTrigger01A1BF46C1B77E98BBD7B995F42C3548OnLoadEvent event,
                            Emitter<AddStaffSceneState> emit,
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
                            AddStaffSceneTrigger01A19BA67B85729A8C5C514CA91406E4FormSubmitEvent event,
                            Emitter<AddStaffSceneState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger01A19C6E0FAE735D8976074312BBC81CFormSubmit(
                            AddStaffSceneTrigger01A19C6E0FAE735D8976074312BBC81CFormSubmitEvent event,
                            Emitter<AddStaffSceneState> emit,
                              ) {
                               }


                                  }

                                  Object? _jsonPath(Object? source, List<Object> path) {
                                    Object? value = source;
                                    for (final segment in path) {
                                    if (segment is int) {
                                    value = value is List && value.length > segment ? value[segment] : null;
                                    } else {
                                    value = value is Map ? value[segment] : null;
                                    }
                                    }
                                    return value;
                                    }

                                    List<Object?>? _jsonListSource(Object? value) {
                                      if (value is List) return value.cast<Object?>();
                                        if (value is Map) {
                                        final nested = value['data'] ?? value['items'] ?? value['records'] ??
                                        value['results'] ?? value['list'] ?? value['users'];
                                        if (nested is List) return nested.cast<Object?>();
                                          }
                                          return null;
                                          }
