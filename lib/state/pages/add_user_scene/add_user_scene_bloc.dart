import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:kuick_studio_export_flutter/state/pages/add_user_scene/models/add_user_scene_default_dropdown_state.dart';
import 'package:qlib/qlib.dart';
export 'package:kuick_studio_export_flutter/state/pages/add_user_scene/models/add_user_scene_default_dropdown_state.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/admin_users_post_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/admin_users_post_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';

part 'add_user_scene_event.dart';
part 'add_user_scene_state.dart';

class AddUserSceneBloc extends Bloc<AddUserSceneEvent,
  AddUserSceneState>
  with ClosedBlocGuard<AddUserSceneEvent, AddUserSceneState>,
    QEffectEmitter<AddUserSceneEvent, AddUserSceneState> {

      AddUserSceneBloc() : super(AddUserSceneState.initial()) {
      
          on<AddUserSceneFormInputDataEvent>(_onFormInputData);
          on<AddUserSceneFormHeaderDataEvent>(_onFormHeaderData);
          on<AddUserSceneFormModelEvent>(_onFormModel);
          on<AddUserSceneFormMetaDataEvent>(_onFormMetaData);
          on<AddUserSceneFormModel0594adb7127eEvent>(_onFormModel0594adb7127e);
          on<AddUserSceneFormInputData01A19CC49DE474D6A0F3268FCA3F1895Event>(_onFormInputData01A19CC49DE474D6A0F3268FCA3F1895);
          on<AddUserSceneFormMetaDataBd53fb899e51Event>(_onFormMetaDataBd53fb899e51);
          on<AddUserSceneFormHeaderDataE6038e34d74cEvent>(_onFormHeaderDataE6038e34d74c);
          on<AddUserSceneFormInputData01A19C60E1ED76E3BDF43D7F75EC659EEvent>(_onFormInputData01A19C60E1ED76E3BDF43D7F75EC659E);
          on<AddUserSceneFormHeaderData0daaddf3328eEvent>(_onFormHeaderData0daaddf3328e);
          on<AddUserSceneFormMetaDataAafde57e50a9Event>(_onFormMetaDataAafde57e50a9);
          on<AddUserSceneFormModel0f09547bd9a5Event>(_onFormModel0f09547bd9a5);
          on<AddUserSceneDefaultDropdownStateEvent>(_onDefaultDropdownState);
          on<AddUserSceneDefaultDropdownState01A1A0EE48417BD1AB8717449DF32F6EEvent>(_onDefaultDropdownState01A1A0EE48417BD1AB8717449DF32F6E);
          on<AddUserSceneDefaultDropdownState01A1A0EED849756AB08B6AE965A201B1Event>(_onDefaultDropdownState01A1A0EED849756AB08B6AE965A201B1);
          on<AddUserSceneDefaultDropdownState01A1A107D99B780BBBBF61F9EA5A9CE8Event>(_onDefaultDropdownState01A1A107D99B780BBBBF61F9EA5A9CE8);
          on<AddUserSceneFormMetaDataA189d77247a8Event>(_onFormMetaDataA189d77247a8);
          on<AddUserSceneFormInputData01A1A1A3A59F703B8D7AAF374599F105Event>(_onFormInputData01A1A1A3A59F703B8D7AAF374599F105);
          on<AddUserSceneFormHeaderData496cbd01466cEvent>(_onFormHeaderData496cbd01466c);
          on<AddUserSceneFormModel9f74fc3386c9Event>(_onFormModel9f74fc3386c9);
            on<AddUserSceneTrigger39ca292696024672OnClickEvent>(_onTrigger39ca292696024672OnClick);
            on<AddUserSceneTrigger6535c92aa56c4915FormSubmitEvent>(_onTrigger6535c92aa56c4915FormSubmit);
            on<AddUserSceneTrigger7dd72fa7ecdb4422OnClickEvent>(_onTrigger7dd72fa7ecdb4422OnClick);
            on<AddUserSceneTrigger86961935959d4ca5OnClickEvent>(_onTrigger86961935959d4ca5OnClick);
            on<AddUserSceneTriggered131248aaf54f86OnClickEvent>(_onTriggered131248aaf54f86OnClick);
            on<AddUserSceneTrigger01A19B5DB15C7B97A4A4E83878927FD3FormSubmitEvent>(_onTrigger01A19B5DB15C7B97A4A4E83878927FD3FormSubmit);
            on<AddUserSceneTrigger01A19C6DE51E7FEDAB7C58B30CB956FFFormSubmitEvent>(_onTrigger01A19C6DE51E7FEDAB7C58B30CB956FFFormSubmit);
                }



                      FutureOr<void> _onFormInputData(
                        AddUserSceneFormInputDataEvent event,
                        Emitter<AddUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData: event.value));
                          }
                      FutureOr<void> _onFormHeaderData(
                        AddUserSceneFormHeaderDataEvent event,
                        Emitter<AddUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData: event.value));
                          }
                      FutureOr<void> _onFormModel(
                        AddUserSceneFormModelEvent event,
                        Emitter<AddUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel: event.value));
                          }
                      FutureOr<void> _onFormMetaData(
                        AddUserSceneFormMetaDataEvent event,
                        Emitter<AddUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData: event.value));
                          }
                      FutureOr<void> _onFormModel0594adb7127e(
                        AddUserSceneFormModel0594adb7127eEvent event,
                        Emitter<AddUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel0594adb7127e: event.value));
                          }
                      FutureOr<void> _onFormInputData01A19CC49DE474D6A0F3268FCA3F1895(
                        AddUserSceneFormInputData01A19CC49DE474D6A0F3268FCA3F1895Event event,
                        Emitter<AddUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A19CC49DE474D6A0F3268FCA3F1895: event.value));
                          }
                      FutureOr<void> _onFormMetaDataBd53fb899e51(
                        AddUserSceneFormMetaDataBd53fb899e51Event event,
                        Emitter<AddUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataBd53fb899e51: event.value));
                          }
                      FutureOr<void> _onFormHeaderDataE6038e34d74c(
                        AddUserSceneFormHeaderDataE6038e34d74cEvent event,
                        Emitter<AddUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderDataE6038e34d74c: event.value));
                          }
                      FutureOr<void> _onFormInputData01A19C60E1ED76E3BDF43D7F75EC659E(
                        AddUserSceneFormInputData01A19C60E1ED76E3BDF43D7F75EC659EEvent event,
                        Emitter<AddUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A19C60E1ED76E3BDF43D7F75EC659E: event.value));
                          }
                      FutureOr<void> _onFormHeaderData0daaddf3328e(
                        AddUserSceneFormHeaderData0daaddf3328eEvent event,
                        Emitter<AddUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData0daaddf3328e: event.value));
                          }
                      FutureOr<void> _onFormMetaDataAafde57e50a9(
                        AddUserSceneFormMetaDataAafde57e50a9Event event,
                        Emitter<AddUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataAafde57e50a9: event.value));
                          }
                      FutureOr<void> _onFormModel0f09547bd9a5(
                        AddUserSceneFormModel0f09547bd9a5Event event,
                        Emitter<AddUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel0f09547bd9a5: event.value));
                          }
                      FutureOr<void> _onDefaultDropdownState(
                        AddUserSceneDefaultDropdownStateEvent event,
                        Emitter<AddUserSceneState> emit,
                          ) {
                          emit(state.copyWith(defaultDropdownState: event.value));
                          }
                      FutureOr<void> _onDefaultDropdownState01A1A0EE48417BD1AB8717449DF32F6E(
                        AddUserSceneDefaultDropdownState01A1A0EE48417BD1AB8717449DF32F6EEvent event,
                        Emitter<AddUserSceneState> emit,
                          ) {
                          emit(state.copyWith(defaultDropdownState01A1A0EE48417BD1AB8717449DF32F6E: event.value));
                          }
                      FutureOr<void> _onDefaultDropdownState01A1A0EED849756AB08B6AE965A201B1(
                        AddUserSceneDefaultDropdownState01A1A0EED849756AB08B6AE965A201B1Event event,
                        Emitter<AddUserSceneState> emit,
                          ) {
                          emit(state.copyWith(defaultDropdownState01A1A0EED849756AB08B6AE965A201B1: event.value));
                          }
                      FutureOr<void> _onDefaultDropdownState01A1A107D99B780BBBBF61F9EA5A9CE8(
                        AddUserSceneDefaultDropdownState01A1A107D99B780BBBBF61F9EA5A9CE8Event event,
                        Emitter<AddUserSceneState> emit,
                          ) {
                          emit(state.copyWith(defaultDropdownState01A1A107D99B780BBBBF61F9EA5A9CE8: event.value));
                          }
                      FutureOr<void> _onFormMetaDataA189d77247a8(
                        AddUserSceneFormMetaDataA189d77247a8Event event,
                        Emitter<AddUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataA189d77247a8: event.value));
                          }
                      FutureOr<void> _onFormInputData01A1A1A3A59F703B8D7AAF374599F105(
                        AddUserSceneFormInputData01A1A1A3A59F703B8D7AAF374599F105Event event,
                        Emitter<AddUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A1A1A3A59F703B8D7AAF374599F105: event.value));
                          }
                      FutureOr<void> _onFormHeaderData496cbd01466c(
                        AddUserSceneFormHeaderData496cbd01466cEvent event,
                        Emitter<AddUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData496cbd01466c: event.value));
                          }
                      FutureOr<void> _onFormModel9f74fc3386c9(
                        AddUserSceneFormModel9f74fc3386c9Event event,
                        Emitter<AddUserSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel9f74fc3386c9: event.value));
                          }

                          FutureOr<void> _onTrigger39ca292696024672OnClick(
                            AddUserSceneTrigger39ca292696024672OnClickEvent event,
                            Emitter<AddUserSceneState> emit,
                              ) {
                                    emitEffect(UiEffect.formSubmit(formId: '6535c92aa56c4915'));
 }
                          FutureOr<void> _onTrigger6535c92aa56c4915FormSubmit(
                            AddUserSceneTrigger6535c92aa56c4915FormSubmitEvent event,
                            Emitter<AddUserSceneState> emit,
                              ) async {
                                  emit(state.copyWith(formInputData01A1A1A3A59F703B8D7AAF374599F105: Map<String, dynamic>.from(state.formInputData01A1A1A3A59F703B8D7AAF374599F105)..addAll(QFormManager().getFormData('6535c92aa56c4915'))));
        var l_toast = di<AppBloc>().state.toast;
  dynamic adminUsersPostResult;
        adminUsersPostResult = await AdminUsersPostUseCase(repository: AdminUsersPostRepositoryImpl()).call(
          {
          "username": state.formInputData01A1A1A3A59F703B8D7AAF374599F105?['username'],
          "pin": state.formInputData01A1A1A3A59F703B8D7AAF374599F105?['pin'],
          "display_name": state.formInputData01A1A1A3A59F703B8D7AAF374599F105?['displayname'],
          "phone": state.formInputData01A1A1A3A59F703B8D7AAF374599F105?['phone'],
          "role": state.formInputData01A1A1A3A59F703B8D7AAF374599F105?['role']
        },
          headers: {
              "Content-Type": "application/json",
              "Authorization": "Bearer ${di<AppBloc>().state.token}",
              "Cache-Control": "no-cache",
              "User-Agent": "KuickStudio/1.0",
              "Accept": "*/*",
              "Accept-Encoding": "gzip, deflate, br",
              "Connection": "keep-alive"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/users",
        );
      if (((((adminUsersPostResult?.statusCode ?? qJsonPath((adminUsersPostResult.dataOrNull as dynamic), const <Object>['statusCode']))) ?? 0) >= 200)) {
      if (((qJsonPath((adminUsersPostResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_toast = (di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((adminUsersPostResult.dataOrNull as dynamic), const <Object>['msg']))?.toString() ?? '',
          status: (qJsonPath((adminUsersPostResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      di.get<AppRouter>().toNamed('user-list', data: {"allowBackNavigation":true});
      }
      }
      else {
        l_toast = ((di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((adminUsersPostResult.dataOrNull as dynamic), const <Object>['msg']))?.toString() ?? '',
          status: (qJsonPath((adminUsersPostResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        )).copyWith(
          msg: (qJsonPath((adminUsersPostResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((adminUsersPostResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      }
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
 }
                          FutureOr<void> _onTrigger7dd72fa7ecdb4422OnClick(
                            AddUserSceneTrigger7dd72fa7ecdb4422OnClickEvent event,
                            Emitter<AddUserSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger86961935959d4ca5OnClick(
                            AddUserSceneTrigger86961935959d4ca5OnClickEvent event,
                            Emitter<AddUserSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTriggered131248aaf54f86OnClick(
                            AddUserSceneTriggered131248aaf54f86OnClickEvent event,
                            Emitter<AddUserSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger01A19B5DB15C7B97A4A4E83878927FD3FormSubmit(
                            AddUserSceneTrigger01A19B5DB15C7B97A4A4E83878927FD3FormSubmitEvent event,
                            Emitter<AddUserSceneState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger01A19C6DE51E7FEDAB7C58B30CB956FFFormSubmit(
                            AddUserSceneTrigger01A19C6DE51E7FEDAB7C58B30CB956FFFormSubmitEvent event,
                            Emitter<AddUserSceneState> emit,
                              ) {
                               }


                                  }

