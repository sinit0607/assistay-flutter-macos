import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:qlib/qlib.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/admin_categories_get_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/admin_categories_get_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:qlib/qlib.dart';

part 'servives_list_scene_event.dart';
part 'servives_list_scene_state.dart';

class ServivesListSceneBloc extends Bloc<ServivesListSceneEvent,
  ServivesListSceneState>
  with ClosedBlocGuard<ServivesListSceneEvent, ServivesListSceneState>,
    QEffectEmitter<ServivesListSceneEvent, ServivesListSceneState> {

      ServivesListSceneBloc() : super(ServivesListSceneState.initial()) {
      
          on<ServivesListSceneFormInputDataEvent>(_onFormInputData);
          on<ServivesListSceneFormModelEvent>(_onFormModel);
          on<ServivesListSceneFormHeaderDataEvent>(_onFormHeaderData);
          on<ServivesListSceneFormMetaDataEvent>(_onFormMetaData);
          on<ServivesListSceneFormMetaDataD26b78d3e91aEvent>(_onFormMetaDataD26b78d3e91a);
          on<ServivesListSceneFormInputData01A18C7D7EC37E81A44FA578A23EAB37Event>(_onFormInputData01A18C7D7EC37E81A44FA578A23EAB37);
          on<ServivesListSceneFormModel03833355ac5eEvent>(_onFormModel03833355ac5e);
          on<ServivesListSceneFormHeaderData8a6b9564eed5Event>(_onFormHeaderData8a6b9564eed5);
          on<ServivesListSceneFormInputData01A18C7DC99771679B65CCB0FA432B4EEvent>(_onFormInputData01A18C7DC99771679B65CCB0FA432B4E);
          on<ServivesListSceneFormMetaData68889cc4e103Event>(_onFormMetaData68889cc4e103);
          on<ServivesListSceneFormModelD0731bede0f6Event>(_onFormModelD0731bede0f6);
          on<ServivesListSceneFormHeaderData08dd40da8f9eEvent>(_onFormHeaderData08dd40da8f9e);
            on<ServivesListSceneTrigger039362b7ec114eebOnClickEvent>(_onTrigger039362b7ec114eebOnClick);
            on<ServivesListSceneTrigger8c0d8c31b4184d35OnLoadEvent>(_onTrigger8c0d8c31b4184d35OnLoad);
            on<ServivesListSceneTriggera6a6bbd121314249FormSubmitEvent>(_onTriggera6a6bbd121314249FormSubmit);
            on<ServivesListSceneTriggerb15eeb4a890c40f0OnClickEvent>(_onTriggerb15eeb4a890c40f0OnClick);
            on<ServivesListSceneTriggerba24ec9332fd42c5OnClickEvent>(_onTriggerba24ec9332fd42c5OnClick);
            on<ServivesListSceneTriggerd0d9f03191734489OnChangeEvent>(_onTriggerd0d9f03191734489OnChange);
            on<ServivesListSceneTrigger01A18C6E27F775769957C59E2F1C2CC5OnChangeEvent>(_onTrigger01A18C6E27F775769957C59E2F1C2CC5OnChange);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(ServivesListSceneTrigger8c0d8c31b4184d35OnLoadEvent());
                }



                      FutureOr<void> _onFormInputData(
                        ServivesListSceneFormInputDataEvent event,
                        Emitter<ServivesListSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData: event.value));
                          }
                      FutureOr<void> _onFormModel(
                        ServivesListSceneFormModelEvent event,
                        Emitter<ServivesListSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel: event.value));
                          }
                      FutureOr<void> _onFormHeaderData(
                        ServivesListSceneFormHeaderDataEvent event,
                        Emitter<ServivesListSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData: event.value));
                          }
                      FutureOr<void> _onFormMetaData(
                        ServivesListSceneFormMetaDataEvent event,
                        Emitter<ServivesListSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData: event.value));
                          }
                      FutureOr<void> _onFormMetaDataD26b78d3e91a(
                        ServivesListSceneFormMetaDataD26b78d3e91aEvent event,
                        Emitter<ServivesListSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataD26b78d3e91a: event.value));
                          }
                      FutureOr<void> _onFormInputData01A18C7D7EC37E81A44FA578A23EAB37(
                        ServivesListSceneFormInputData01A18C7D7EC37E81A44FA578A23EAB37Event event,
                        Emitter<ServivesListSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A18C7D7EC37E81A44FA578A23EAB37: event.value));
                          }
                      FutureOr<void> _onFormModel03833355ac5e(
                        ServivesListSceneFormModel03833355ac5eEvent event,
                        Emitter<ServivesListSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel03833355ac5e: event.value));
                          }
                      FutureOr<void> _onFormHeaderData8a6b9564eed5(
                        ServivesListSceneFormHeaderData8a6b9564eed5Event event,
                        Emitter<ServivesListSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData8a6b9564eed5: event.value));
                          }
                      FutureOr<void> _onFormInputData01A18C7DC99771679B65CCB0FA432B4E(
                        ServivesListSceneFormInputData01A18C7DC99771679B65CCB0FA432B4EEvent event,
                        Emitter<ServivesListSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A18C7DC99771679B65CCB0FA432B4E: event.value));
                          }
                      FutureOr<void> _onFormMetaData68889cc4e103(
                        ServivesListSceneFormMetaData68889cc4e103Event event,
                        Emitter<ServivesListSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData68889cc4e103: event.value));
                          }
                      FutureOr<void> _onFormModelD0731bede0f6(
                        ServivesListSceneFormModelD0731bede0f6Event event,
                        Emitter<ServivesListSceneState> emit,
                          ) {
                          emit(state.copyWith(formModelD0731bede0f6: event.value));
                          }
                      FutureOr<void> _onFormHeaderData08dd40da8f9e(
                        ServivesListSceneFormHeaderData08dd40da8f9eEvent event,
                        Emitter<ServivesListSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData08dd40da8f9e: event.value));
                          }

                          FutureOr<void> _onTrigger039362b7ec114eebOnClick(
                            ServivesListSceneTrigger039362b7ec114eebOnClickEvent event,
                            Emitter<ServivesListSceneState> emit,
                              ) {
                                      var l_selectedServiceForEdit = di<AppBloc>().state.selectedServiceForEdit;
      if (((di<AppBloc>().state.loginData?.user?.role).toString() == ('admin').toString())) {
        l_selectedServiceForEdit = AppSelectedServiceForEdit.fromJsonValue(event.item);
        di<AppBloc>().add(AppSelectedServiceForEditEvent(l_selectedServiceForEdit));
      di.get<AppRouter>().toNamed('edit-service', data: {"allowBackNavigation":true});
      }
 }
                          FutureOr<void> _onTrigger8c0d8c31b4184d35OnLoad(
                            ServivesListSceneTrigger8c0d8c31b4184d35OnLoadEvent event,
                            Emitter<ServivesListSceneState> emit,
                              ) async {
                                      var l_categoryList = di<AppBloc>().state.categoryList;
        var l_toast = di<AppBloc>().state.toast;
  dynamic adminCategoriesGetResult;
        adminCategoriesGetResult = await AdminCategoriesGetUseCase(repository: AdminCategoriesGetRepositoryImpl()).call(
          {
          "q": "",
          "is_active": "",
          "page": 1,
          "per_page": 20
        },
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/categories",
        );
      if ((((adminCategoriesGetResult?.statusCode ?? qJsonPath((adminCategoriesGetResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((adminCategoriesGetResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_categoryList = AppCategoryList.listFromJsonValue(qJsonPath((adminCategoriesGetResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppCategoryListEvent(l_categoryList));
      }
      }
      else {
        l_toast = (di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((adminCategoriesGetResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((adminCategoriesGetResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
      }
 }
                          FutureOr<void> _onTriggera6a6bbd121314249FormSubmit(
                            ServivesListSceneTriggera6a6bbd121314249FormSubmitEvent event,
                            Emitter<ServivesListSceneState> emit,
                              ) {
                               }
                          FutureOr<void> _onTriggerb15eeb4a890c40f0OnClick(
                            ServivesListSceneTriggerb15eeb4a890c40f0OnClickEvent event,
                            Emitter<ServivesListSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTriggerba24ec9332fd42c5OnClick(
                            ServivesListSceneTriggerba24ec9332fd42c5OnClickEvent event,
                            Emitter<ServivesListSceneState> emit,
                              ) {
                                    di.get<AppRouter>().toNamed('add-service', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTriggerd0d9f03191734489OnChange(
                            ServivesListSceneTriggerd0d9f03191734489OnChangeEvent event,
                            Emitter<ServivesListSceneState> emit,
                              ) async {
                                      var l_categoryList = di<AppBloc>().state.categoryList;
  dynamic adminCategoriesGetResult;
        adminCategoriesGetResult = await AdminCategoriesGetUseCase(repository: AdminCategoriesGetRepositoryImpl()).call(
          {
          "q": state.formInputData01A18C7DC99771679B65CCB0FA432B4E?['search'],
          "is_active": di<AppBloc>().state.emptyValue,
          "page": 1,
          "per_page": 20
        },
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/categories",
        );
      if ((((adminCategoriesGetResult?.statusCode ?? qJsonPath((adminCategoriesGetResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString()) || (((adminCategoriesGetResult?.statusCode ?? qJsonPath((adminCategoriesGetResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (304).toString())) {
        l_categoryList = AppCategoryList.listFromJsonValue(qJsonPath((adminCategoriesGetResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppCategoryListEvent(l_categoryList));
      }
 }
                          FutureOr<void> _onTrigger01A18C6E27F775769957C59E2F1C2CC5OnChange(
                            ServivesListSceneTrigger01A18C6E27F775769957C59E2F1C2CC5OnChangeEvent event,
                            Emitter<ServivesListSceneState> emit,
                              ) {
                               }


                                  }

