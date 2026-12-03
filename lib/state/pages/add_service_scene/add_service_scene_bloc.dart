import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:qlib/qlib.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/admin_categories_post_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/admin_categories_post_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'add_service_scene_event.dart';
part 'add_service_scene_state.dart';

class AddServiceSceneBloc extends Bloc<AddServiceSceneEvent,
  AddServiceSceneState>
  with ClosedBlocGuard<AddServiceSceneEvent, AddServiceSceneState>,
    QEffectEmitter<AddServiceSceneEvent, AddServiceSceneState> {

      AddServiceSceneBloc() : super(AddServiceSceneState.initial()) {
      
          on<AddServiceSceneFormInputDataEvent>(_onFormInputData);
          on<AddServiceSceneFormModelEvent>(_onFormModel);
          on<AddServiceSceneFormHeaderDataEvent>(_onFormHeaderData);
          on<AddServiceSceneFormMetaDataEvent>(_onFormMetaData);
          on<AddServiceSceneFormInputData01A19CC3B4C47C85AAF02282A52992BAEvent>(_onFormInputData01A19CC3B4C47C85AAF02282A52992BA);
          on<AddServiceSceneFormModel8d6234324063Event>(_onFormModel8d6234324063);
          on<AddServiceSceneFormHeaderData8406b97fbd24Event>(_onFormHeaderData8406b97fbd24);
          on<AddServiceSceneFormMetaData34726ba65342Event>(_onFormMetaData34726ba65342);
          on<AddServiceSceneFormInputData01A19C641851760188C201D1E49ED2D5Event>(_onFormInputData01A19C641851760188C201D1E49ED2D5);
          on<AddServiceSceneFormHeaderDataD9f97e69c5f8Event>(_onFormHeaderDataD9f97e69c5f8);
          on<AddServiceSceneFormModel064b2f8bdbedEvent>(_onFormModel064b2f8bdbed);
          on<AddServiceSceneFormMetaDataDacdf4c3d5a0Event>(_onFormMetaDataDacdf4c3d5a0);
          on<AddServiceSceneFormInputData01A19CC80B21737FA8D1172F7B794512Event>(_onFormInputData01A19CC80B21737FA8D1172F7B794512);
          on<AddServiceSceneFormMetaData620afbb11e06Event>(_onFormMetaData620afbb11e06);
          on<AddServiceSceneFormHeaderDataBf1ce2e9d5d7Event>(_onFormHeaderDataBf1ce2e9d5d7);
          on<AddServiceSceneFormModel10c4ad258d76Event>(_onFormModel10c4ad258d76);
            on<AddServiceSceneTrigger17aa8f1006144a69OnClickEvent>(_onTrigger17aa8f1006144a69OnClick);
            on<AddServiceSceneTrigger47ea8df5042d4e6dOnClickEvent>(_onTrigger47ea8df5042d4e6dOnClick);
            on<AddServiceSceneTrigger6944ec50c1864876OnClickEvent>(_onTrigger6944ec50c1864876OnClick);
            on<AddServiceSceneTrigger7d003d0a0f9b43fdFormSubmitEvent>(_onTrigger7d003d0a0f9b43fdFormSubmit);
            on<AddServiceSceneTriggerd82d1a3a4b104487OnClickEvent>(_onTriggerd82d1a3a4b104487OnClick);
            on<AddServiceSceneTrigger01A19B7214D67EF888834CB2F56CB329FormSubmitEvent>(_onTrigger01A19B7214D67EF888834CB2F56CB329FormSubmit);
            on<AddServiceSceneTrigger01A19C6DAB097EA58B64592D44D76FDBFormSubmitEvent>(_onTrigger01A19C6DAB097EA58B64592D44D76FDBFormSubmit);
                }



                      FutureOr<void> _onFormInputData(
                        AddServiceSceneFormInputDataEvent event,
                        Emitter<AddServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData: event.value));
                          }
                      FutureOr<void> _onFormModel(
                        AddServiceSceneFormModelEvent event,
                        Emitter<AddServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel: event.value));
                          }
                      FutureOr<void> _onFormHeaderData(
                        AddServiceSceneFormHeaderDataEvent event,
                        Emitter<AddServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData: event.value));
                          }
                      FutureOr<void> _onFormMetaData(
                        AddServiceSceneFormMetaDataEvent event,
                        Emitter<AddServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData: event.value));
                          }
                      FutureOr<void> _onFormInputData01A19CC3B4C47C85AAF02282A52992BA(
                        AddServiceSceneFormInputData01A19CC3B4C47C85AAF02282A52992BAEvent event,
                        Emitter<AddServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A19CC3B4C47C85AAF02282A52992BA: event.value));
                          }
                      FutureOr<void> _onFormModel8d6234324063(
                        AddServiceSceneFormModel8d6234324063Event event,
                        Emitter<AddServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel8d6234324063: event.value));
                          }
                      FutureOr<void> _onFormHeaderData8406b97fbd24(
                        AddServiceSceneFormHeaderData8406b97fbd24Event event,
                        Emitter<AddServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData8406b97fbd24: event.value));
                          }
                      FutureOr<void> _onFormMetaData34726ba65342(
                        AddServiceSceneFormMetaData34726ba65342Event event,
                        Emitter<AddServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData34726ba65342: event.value));
                          }
                      FutureOr<void> _onFormInputData01A19C641851760188C201D1E49ED2D5(
                        AddServiceSceneFormInputData01A19C641851760188C201D1E49ED2D5Event event,
                        Emitter<AddServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A19C641851760188C201D1E49ED2D5: event.value));
                          }
                      FutureOr<void> _onFormHeaderDataD9f97e69c5f8(
                        AddServiceSceneFormHeaderDataD9f97e69c5f8Event event,
                        Emitter<AddServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderDataD9f97e69c5f8: event.value));
                          }
                      FutureOr<void> _onFormModel064b2f8bdbed(
                        AddServiceSceneFormModel064b2f8bdbedEvent event,
                        Emitter<AddServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel064b2f8bdbed: event.value));
                          }
                      FutureOr<void> _onFormMetaDataDacdf4c3d5a0(
                        AddServiceSceneFormMetaDataDacdf4c3d5a0Event event,
                        Emitter<AddServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataDacdf4c3d5a0: event.value));
                          }
                      FutureOr<void> _onFormInputData01A19CC80B21737FA8D1172F7B794512(
                        AddServiceSceneFormInputData01A19CC80B21737FA8D1172F7B794512Event event,
                        Emitter<AddServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A19CC80B21737FA8D1172F7B794512: event.value));
                          }
                      FutureOr<void> _onFormMetaData620afbb11e06(
                        AddServiceSceneFormMetaData620afbb11e06Event event,
                        Emitter<AddServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData620afbb11e06: event.value));
                          }
                      FutureOr<void> _onFormHeaderDataBf1ce2e9d5d7(
                        AddServiceSceneFormHeaderDataBf1ce2e9d5d7Event event,
                        Emitter<AddServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderDataBf1ce2e9d5d7: event.value));
                          }
                      FutureOr<void> _onFormModel10c4ad258d76(
                        AddServiceSceneFormModel10c4ad258d76Event event,
                        Emitter<AddServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel10c4ad258d76: event.value));
                          }

                          FutureOr<void> _onTrigger17aa8f1006144a69OnClick(
                            AddServiceSceneTrigger17aa8f1006144a69OnClickEvent event,
                            Emitter<AddServiceSceneState> emit,
                              ) {
                                    emitEffect(UiEffect.formSubmit(formId: '7d003d0a0f9b43fd'));
 }
                          FutureOr<void> _onTrigger47ea8df5042d4e6dOnClick(
                            AddServiceSceneTrigger47ea8df5042d4e6dOnClickEvent event,
                            Emitter<AddServiceSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger6944ec50c1864876OnClick(
                            AddServiceSceneTrigger6944ec50c1864876OnClickEvent event,
                            Emitter<AddServiceSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger7d003d0a0f9b43fdFormSubmit(
                            AddServiceSceneTrigger7d003d0a0f9b43fdFormSubmitEvent event,
                            Emitter<AddServiceSceneState> emit,
                              ) async {
                                  emit(state.copyWith(formInputData01A19CC80B21737FA8D1172F7B794512: Map<String, dynamic>.from(state.formInputData01A19CC80B21737FA8D1172F7B794512)..addAll(QFormManager().getFormData('7d003d0a0f9b43fd'))));
        var l_toast = di<AppBloc>().state.toast;
  dynamic adminCategoriesPostResult;
        adminCategoriesPostResult = await AdminCategoriesPostUseCase(repository: AdminCategoriesPostRepositoryImpl()).call(
          {
          "name": state.formInputData01A19CC80B21737FA8D1172F7B794512?['Name'],
          "icon": state.formInputData01A19CC80B21737FA8D1172F7B794512?['icon'],
          "color": state.formInputData01A19CC80B21737FA8D1172F7B794512?['color_code'],
          "sort_order": 0
        },
          headers: {
              "Content-Type": "application/json",
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/categories",
        );
      if (((((adminCategoriesPostResult?.statusCode ?? qJsonPath((adminCategoriesPostResult.dataOrNull as dynamic), const <Object>['statusCode']))) ?? 0) >= 200)) {
      if (((qJsonPath((adminCategoriesPostResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_toast = (di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((adminCategoriesPostResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((adminCategoriesPostResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      di.get<AppRouter>().toNamed('servives-list', data: {"allowBackNavigation":true});
      }
      }
      else {
        l_toast = ((di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((adminCategoriesPostResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((adminCategoriesPostResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        )).copyWith(
          msg: (qJsonPath((adminCategoriesPostResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((adminCategoriesPostResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      }
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
 }
                          FutureOr<void> _onTriggerd82d1a3a4b104487OnClick(
                            AddServiceSceneTriggerd82d1a3a4b104487OnClickEvent event,
                            Emitter<AddServiceSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger01A19B7214D67EF888834CB2F56CB329FormSubmit(
                            AddServiceSceneTrigger01A19B7214D67EF888834CB2F56CB329FormSubmitEvent event,
                            Emitter<AddServiceSceneState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger01A19C6DAB097EA58B64592D44D76FDBFormSubmit(
                            AddServiceSceneTrigger01A19C6DAB097EA58B64592D44D76FDBFormSubmitEvent event,
                            Emitter<AddServiceSceneState> emit,
                              ) {
                               }


                                  }

