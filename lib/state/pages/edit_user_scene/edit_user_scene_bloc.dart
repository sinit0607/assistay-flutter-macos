import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:kuick_studio_export_flutter/state/pages/edit_user_scene/models/edit_user_scene_default_dropdown_state.dart';
import 'package:qlib/qlib.dart';
export 'package:kuick_studio_export_flutter/state/pages/edit_user_scene/models/edit_user_scene_default_dropdown_state.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/users_id_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/users_id_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/categories_id_patch_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/categories_id_patch_repository_impl.dart';
import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';

part 'edit_user_scene_event.dart';
part 'edit_user_scene_state.dart';

class EditUserSceneBloc extends Bloc<EditUserSceneEvent,
  EditUserSceneState>
  with ClosedBlocGuard<EditUserSceneEvent, EditUserSceneState>,
    QEffectEmitter<EditUserSceneEvent, EditUserSceneState> {

      EditUserSceneBloc() : super(EditUserSceneState.initial()) {
      
          on<EditUserSceneFormInputDataEvent>(_onFormInputData);
          on<EditUserSceneFormModelEvent>(_onFormModel);
          on<EditUserSceneFormHeaderDataEvent>(_onFormHeaderData);
          on<EditUserSceneFormMetaDataEvent>(_onFormMetaData);
          on<EditUserSceneFormInputData01A19CC7091A781880BDF2D1AD661CA6Event>(_onFormInputData01A19CC7091A781880BDF2D1AD661CA6);
          on<EditUserSceneFormHeaderDataB7b543a6ea22Event>(_onFormHeaderDataB7b543a6ea22);
          on<EditUserSceneFormMetaData21d25cc7a7e9Event>(_onFormMetaData21d25cc7a7e9);
          on<EditUserSceneFormModel20d2eb6d7b25Event>(_onFormModel20d2eb6d7b25);
          on<EditUserSceneFormInputData01A19CD19B2575DDABD63EA6F8AB616EEvent>(_onFormInputData01A19CD19B2575DDABD63EA6F8AB616E);
          on<EditUserSceneFormModelEa266f59fc35Event>(_onFormModelEa266f59fc35);
          on<EditUserSceneFormMetaDataD071895f082aEvent>(_onFormMetaDataD071895f082a);
          on<EditUserSceneFormHeaderData64c6f115df5bEvent>(_onFormHeaderData64c6f115df5b);
          on<EditUserSceneFormInputData01A19FF02B257839BA71D210C4B66F2FEvent>(_onFormInputData01A19FF02B257839BA71D210C4B66F2F);
          on<EditUserSceneFormHeaderDataD72edb99bab7Event>(_onFormHeaderDataD72edb99bab7);
          on<EditUserSceneFormMetaData06b7e239a5c7Event>(_onFormMetaData06b7e239a5c7);
          on<EditUserSceneFormModel6e1be1e02b63Event>(_onFormModel6e1be1e02b63);
          on<EditUserSceneFormInputData01A1A1019F7A775EBD54E88FD128F6FEEvent>(_onFormInputData01A1A1019F7A775EBD54E88FD128F6FE);
          on<EditUserSceneFormModel93877b250774Event>(_onFormModel93877b250774);
          on<EditUserSceneFormMetaDataDc0c041862a7Event>(_onFormMetaDataDc0c041862a7);
          on<EditUserSceneFormHeaderDataF16717f62268Event>(_onFormHeaderDataF16717f62268);
          on<EditUserSceneFormInputData01A1A104543D7C4884818330513A01A7Event>(_onFormInputData01A1A104543D7C4884818330513A01A7);
          on<EditUserSceneFormMetaData06ae08e16d2aEvent>(_onFormMetaData06ae08e16d2a);
          on<EditUserSceneFormHeaderData767cca1b14baEvent>(_onFormHeaderData767cca1b14ba);
          on<EditUserSceneFormModelAb1cb6022832Event>(_onFormModelAb1cb6022832);
          on<EditUserSceneDefaultDropdownStateEvent>(_onDefaultDropdownState);
          on<EditUserSceneFormModel2e9dce20ffb7Event>(_onFormModel2e9dce20ffb7);
          on<EditUserSceneFormInputData01A1A135954E765682C8709D0CC8D46BEvent>(_onFormInputData01A1A135954E765682C8709D0CC8D46B);
          on<EditUserSceneFormHeaderDataE44bdb556995Event>(_onFormHeaderDataE44bdb556995);
          on<EditUserSceneFormMetaDataE9eeeb90109aEvent>(_onFormMetaDataE9eeeb90109a);
          on<EditUserSceneDefaultDropdownState01A1A5FCC4F7744DB92E0F5C8D27333CEvent>(_onDefaultDropdownState01A1A5FCC4F7744DB92E0F5C8D27333C);
          on<EditUserSceneDefaultDropdownState01A1A5FCDA1E7978A0660DE62AFC6803Event>(_onDefaultDropdownState01A1A5FCDA1E7978A0660DE62AFC6803);
          on<EditUserSceneDefaultDropdownState01A1A5FD549E7EEA827BC626316721A3Event>(_onDefaultDropdownState01A1A5FD549E7EEA827BC626316721A3);
            on<EditUserSceneTrigger07d11b4888d748f1FormSubmitEvent>(_onTrigger07d11b4888d748f1FormSubmit);
            on<EditUserSceneTrigger1876649c9f534658OnClickEvent>(_onTrigger1876649c9f534658OnClick);
            on<EditUserSceneTrigger71c39d89aad34dcfOnClickEvent>(_onTrigger71c39d89aad34dcfOnClick);
            on<EditUserSceneTriggera6cd6cc5ec454d94OnClickEvent>(_onTriggera6cd6cc5ec454d94OnClick);
            on<EditUserSceneTriggerd5bdea8f82164781OnClickEvent>(_onTriggerd5bdea8f82164781OnClick);
            on<EditUserSceneTriggerf114b6206ff548f0OnClickEvent>(_onTriggerf114b6206ff548f0OnClick);
            on<EditUserSceneTriggerf9195273f22a480bOnClickEvent>(_onTriggerf9195273f22a480bOnClick);
            on<EditUserSceneTrigger01A1A04F07817DAF97F8FC09E2E79A6AOnClickEvent>(_onTrigger01A1A04F07817DAF97F8FC09E2E79A6AOnClick);
            on<EditUserSceneTrigger01A1A050884A7664A711FE891B353279OnClickEvent>(_onTrigger01A1A050884A7664A711FE891B353279OnClick);
            on<EditUserSceneTrigger01A19FEFEE3D71EB8C0BFB72E182F2DDFormSubmitEvent>(_onTrigger01A19FEFEE3D71EB8C0BFB72E182F2DDFormSubmit);
                }



                      FutureOr<void> _onFormInputData(
                        EditUserSceneFormInputDataEvent event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData: event.value));
                          }
                      FutureOr<void> _onFormModel(
                        EditUserSceneFormModelEvent event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel: event.value));
                          }
                      FutureOr<void> _onFormHeaderData(
                        EditUserSceneFormHeaderDataEvent event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData: event.value));
                          }
                      FutureOr<void> _onFormMetaData(
                        EditUserSceneFormMetaDataEvent event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData: event.value));
                          }
                      FutureOr<void> _onFormInputData01A19CC7091A781880BDF2D1AD661CA6(
                        EditUserSceneFormInputData01A19CC7091A781880BDF2D1AD661CA6Event event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A19CC7091A781880BDF2D1AD661CA6: event.value));
                          }
                      FutureOr<void> _onFormHeaderDataB7b543a6ea22(
                        EditUserSceneFormHeaderDataB7b543a6ea22Event event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderDataB7b543a6ea22: event.value));
                          }
                      FutureOr<void> _onFormMetaData21d25cc7a7e9(
                        EditUserSceneFormMetaData21d25cc7a7e9Event event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData21d25cc7a7e9: event.value));
                          }
                      FutureOr<void> _onFormModel20d2eb6d7b25(
                        EditUserSceneFormModel20d2eb6d7b25Event event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel20d2eb6d7b25: event.value));
                          }
                      FutureOr<void> _onFormInputData01A19CD19B2575DDABD63EA6F8AB616E(
                        EditUserSceneFormInputData01A19CD19B2575DDABD63EA6F8AB616EEvent event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A19CD19B2575DDABD63EA6F8AB616E: event.value));
                          }
                      FutureOr<void> _onFormModelEa266f59fc35(
                        EditUserSceneFormModelEa266f59fc35Event event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formModelEa266f59fc35: event.value));
                          }
                      FutureOr<void> _onFormMetaDataD071895f082a(
                        EditUserSceneFormMetaDataD071895f082aEvent event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataD071895f082a: event.value));
                          }
                      FutureOr<void> _onFormHeaderData64c6f115df5b(
                        EditUserSceneFormHeaderData64c6f115df5bEvent event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData64c6f115df5b: event.value));
                          }
                      FutureOr<void> _onFormInputData01A19FF02B257839BA71D210C4B66F2F(
                        EditUserSceneFormInputData01A19FF02B257839BA71D210C4B66F2FEvent event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A19FF02B257839BA71D210C4B66F2F: event.value));
                          }
                      FutureOr<void> _onFormHeaderDataD72edb99bab7(
                        EditUserSceneFormHeaderDataD72edb99bab7Event event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderDataD72edb99bab7: event.value));
                          }
                      FutureOr<void> _onFormMetaData06b7e239a5c7(
                        EditUserSceneFormMetaData06b7e239a5c7Event event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData06b7e239a5c7: event.value));
                          }
                      FutureOr<void> _onFormModel6e1be1e02b63(
                        EditUserSceneFormModel6e1be1e02b63Event event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel6e1be1e02b63: event.value));
                          }
                      FutureOr<void> _onFormInputData01A1A1019F7A775EBD54E88FD128F6FE(
                        EditUserSceneFormInputData01A1A1019F7A775EBD54E88FD128F6FEEvent event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A1A1019F7A775EBD54E88FD128F6FE: event.value));
                          }
                      FutureOr<void> _onFormModel93877b250774(
                        EditUserSceneFormModel93877b250774Event event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel93877b250774: event.value));
                          }
                      FutureOr<void> _onFormMetaDataDc0c041862a7(
                        EditUserSceneFormMetaDataDc0c041862a7Event event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataDc0c041862a7: event.value));
                          }
                      FutureOr<void> _onFormHeaderDataF16717f62268(
                        EditUserSceneFormHeaderDataF16717f62268Event event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderDataF16717f62268: event.value));
                          }
                      FutureOr<void> _onFormInputData01A1A104543D7C4884818330513A01A7(
                        EditUserSceneFormInputData01A1A104543D7C4884818330513A01A7Event event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A1A104543D7C4884818330513A01A7: event.value));
                          }
                      FutureOr<void> _onFormMetaData06ae08e16d2a(
                        EditUserSceneFormMetaData06ae08e16d2aEvent event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData06ae08e16d2a: event.value));
                          }
                      FutureOr<void> _onFormHeaderData767cca1b14ba(
                        EditUserSceneFormHeaderData767cca1b14baEvent event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData767cca1b14ba: event.value));
                          }
                      FutureOr<void> _onFormModelAb1cb6022832(
                        EditUserSceneFormModelAb1cb6022832Event event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formModelAb1cb6022832: event.value));
                          }
                      FutureOr<void> _onDefaultDropdownState(
                        EditUserSceneDefaultDropdownStateEvent event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(defaultDropdownState: event.value));
                          }
                      FutureOr<void> _onFormModel2e9dce20ffb7(
                        EditUserSceneFormModel2e9dce20ffb7Event event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel2e9dce20ffb7: event.value));
                          }
                      FutureOr<void> _onFormInputData01A1A135954E765682C8709D0CC8D46B(
                        EditUserSceneFormInputData01A1A135954E765682C8709D0CC8D46BEvent event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A1A135954E765682C8709D0CC8D46B: event.value));
                          }
                      FutureOr<void> _onFormHeaderDataE44bdb556995(
                        EditUserSceneFormHeaderDataE44bdb556995Event event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderDataE44bdb556995: event.value));
                          }
                      FutureOr<void> _onFormMetaDataE9eeeb90109a(
                        EditUserSceneFormMetaDataE9eeeb90109aEvent event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataE9eeeb90109a: event.value));
                          }
                      FutureOr<void> _onDefaultDropdownState01A1A5FCC4F7744DB92E0F5C8D27333C(
                        EditUserSceneDefaultDropdownState01A1A5FCC4F7744DB92E0F5C8D27333CEvent event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(defaultDropdownState01A1A5FCC4F7744DB92E0F5C8D27333C: event.value));
                          }
                      FutureOr<void> _onDefaultDropdownState01A1A5FCDA1E7978A0660DE62AFC6803(
                        EditUserSceneDefaultDropdownState01A1A5FCDA1E7978A0660DE62AFC6803Event event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(defaultDropdownState01A1A5FCDA1E7978A0660DE62AFC6803: event.value));
                          }
                      FutureOr<void> _onDefaultDropdownState01A1A5FD549E7EEA827BC626316721A3(
                        EditUserSceneDefaultDropdownState01A1A5FD549E7EEA827BC626316721A3Event event,
                        Emitter<EditUserSceneState> emit,
                          ) {
                          emit(state.copyWith(defaultDropdownState01A1A5FD549E7EEA827BC626316721A3: event.value));
                          }

                          FutureOr<void> _onTrigger07d11b4888d748f1FormSubmit(
                            EditUserSceneTrigger07d11b4888d748f1FormSubmitEvent event,
                            Emitter<EditUserSceneState> emit,
                              ) async {
                                  emit(state.copyWith(formInputData01A1A104543D7C4884818330513A01A7: Map<String, dynamic>.from(state.formInputData01A1A104543D7C4884818330513A01A7)..addAll(QFormManager().getFormData('07d11b4888d748f1'))));
        var l_toast = di<AppBloc>().state.toast;
  dynamic usersIdResult;
        usersIdResult = await UsersIdUseCase(repository: UsersIdRepositoryImpl()).call(
          {
          "display_name": state.formInputData01A1A104543D7C4884818330513A01A7?['display'],
          "role": state.formInputData01A1A104543D7C4884818330513A01A7?['dropdown'],
          "phone": state.formInputData01A1A104543D7C4884818330513A01A7?['phone'],
          "is_active": state.formInputData01A1A104543D7C4884818330513A01A7?['account_status']
        },
          headers: {
              "Content-Type": "application/json",
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/users/${di<AppBloc>().state.selectedUserForEdit?.id}",
        );
      if (((((usersIdResult?.statusCode ?? qJsonPath((usersIdResult.dataOrNull as dynamic), const <Object>['statusCode']))) ?? 0) >= 200)) {
      if (((qJsonPath((usersIdResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_toast = (di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((usersIdResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((usersIdResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      di.get<AppRouter>().toNamed('user-list', data: {"allowBackNavigation":true});
      }
      }
      else {
        l_toast = ((di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((usersIdResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((usersIdResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        )).copyWith(
          msg: (qJsonPath((usersIdResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((usersIdResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      }
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
 }
                          FutureOr<void> _onTrigger1876649c9f534658OnClick(
                            EditUserSceneTrigger1876649c9f534658OnClickEvent event,
                            Emitter<EditUserSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger71c39d89aad34dcfOnClick(
                            EditUserSceneTrigger71c39d89aad34dcfOnClickEvent event,
                            Emitter<EditUserSceneState> emit,
                              ) {
                                    emitEffect(UiEffect.dialog(componentId: '01A1A0D8A40B7F2BB80554F10F0BDEE4', payload: {'deleteId': di<AppBloc>().state.selectedUserForEdit?.id?.toString() ?? '', 'actionName': "Delete user", 'routeName': "users"}));
 }
                          FutureOr<void> _onTriggera6cd6cc5ec454d94OnClick(
                            EditUserSceneTriggera6cd6cc5ec454d94OnClickEvent event,
                            Emitter<EditUserSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTriggerd5bdea8f82164781OnClick(
                            EditUserSceneTriggerd5bdea8f82164781OnClickEvent event,
                            Emitter<EditUserSceneState> emit,
                              ) {
                                    emitEffect(UiEffect.formSubmit(formId: '07d11b4888d748f1'));
 }
                          FutureOr<void> _onTriggerf114b6206ff548f0OnClick(
                            EditUserSceneTriggerf114b6206ff548f0OnClickEvent event,
                            Emitter<EditUserSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTriggerf9195273f22a480bOnClick(
                            EditUserSceneTriggerf9195273f22a480bOnClickEvent event,
                            Emitter<EditUserSceneState> emit,
                              ) {
                                    emitEffect(UiEffect.dialog(componentId: '01A1A0D8A40B7F2BB80554F10F0BDEE4', payload: {'deleteId': di<AppBloc>().state.selectedUserForEdit?.id?.toString() ?? '', 'actionName': "Delete user", 'routeName': "users"}));
 }
                          FutureOr<void> _onTrigger01A1A04F07817DAF97F8FC09E2E79A6AOnClick(
                            EditUserSceneTrigger01A1A04F07817DAF97F8FC09E2E79A6AOnClickEvent event,
                            Emitter<EditUserSceneState> emit,
                              ) async {
                                dynamic categoriesIdPatchResult;
        categoriesIdPatchResult = await CategoriesIdPatchUseCase(repository: CategoriesIdPatchRepositoryImpl()).call(
          {
          "name": 1,
          "icon": 1,
          "color": 1,
          "sort_order": 0,
          "is_active": 0
        },
          headers: {
              "Content-Type": "application/json",
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/categories/:id",
        );
      if ((((categoriesIdPatchResult?.statusCode ?? qJsonPath((categoriesIdPatchResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((categoriesIdPatchResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
      di.get<AppRouter>().toNamed('servives-list', data: {"allowBackNavigation":true});
      }
      }
 }
                          FutureOr<void> _onTrigger01A1A050884A7664A711FE891B353279OnClick(
                            EditUserSceneTrigger01A1A050884A7664A711FE891B353279OnClickEvent event,
                            Emitter<EditUserSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger01A19FEFEE3D71EB8C0BFB72E182F2DDFormSubmit(
                            EditUserSceneTrigger01A19FEFEE3D71EB8C0BFB72E182F2DDFormSubmitEvent event,
                            Emitter<EditUserSceneState> emit,
                              ) {
                               }


                                  }

