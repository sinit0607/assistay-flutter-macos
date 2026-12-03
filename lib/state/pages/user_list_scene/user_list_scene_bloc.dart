import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:qlib/qlib.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/admin_users_get_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/admin_users_get_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/admin_users_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/admin_users_repository_impl.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:app_router/app_router.dart';
import 'package:kuick_studio_export_flutter/state/pages/user_list/user_list_bloc.dart';

part 'user_list_scene_event.dart';
part 'user_list_scene_state.dart';

class UserListSceneBloc extends Bloc<UserListSceneEvent,
  UserListSceneState>
  with ClosedBlocGuard<UserListSceneEvent, UserListSceneState>,
    QEffectEmitter<UserListSceneEvent, UserListSceneState> {
    final UserListBloc pageBloc;

      UserListSceneBloc({
      
      required this.pageBloc,
      }) : super(UserListSceneState.initial()) {
      
          on<UserListSceneFormModelFbe544f56926Event>(_onFormModelFbe544f56926);
          on<UserListSceneFormHeaderDataF8a29905eaf7Event>(_onFormHeaderDataF8a29905eaf7);
          on<UserListSceneFormMetaData3594f4050da9Event>(_onFormMetaData3594f4050da9);
          on<UserListSceneFormInputDataEvent>(_onFormInputData);
          on<UserListSceneFormInputData01A19B82B33879088081ABEE99C67252Event>(_onFormInputData01A19B82B33879088081ABEE99C67252);
          on<UserListSceneFormModel4fa8c461bfe2Event>(_onFormModel4fa8c461bfe2);
          on<UserListSceneFormMetaData9c0227a10dd0Event>(_onFormMetaData9c0227a10dd0);
          on<UserListSceneFormHeaderData5e33241498d1Event>(_onFormHeaderData5e33241498d1);
            on<UserListSceneTrigger1e1e7d4ef9814b57OnClickEvent>(_onTrigger1e1e7d4ef9814b57OnClick);
            on<UserListSceneTrigger23fe1a09df3f42b1OnChangeEvent>(_onTrigger23fe1a09df3f42b1OnChange);
            on<UserListSceneTrigger3a5b5e1a5afa42d5OnClickEvent>(_onTrigger3a5b5e1a5afa42d5OnClick);
            on<UserListSceneTrigger5d0a74614d9b4e3bOnClickEvent>(_onTrigger5d0a74614d9b4e3bOnClick);
            on<UserListSceneTrigger898fca442f424288OnClickEvent>(_onTrigger898fca442f424288OnClick);
            on<UserListSceneTriggerb452ef2ed7bb4c96OnClickEvent>(_onTriggerb452ef2ed7bb4c96OnClick);
            on<UserListSceneTriggerbab9b85a81ff465fFormSubmitEvent>(_onTriggerbab9b85a81ff465fFormSubmit);
            on<UserListSceneTriggerc2cd004f581e4bc0OnLoadEvent>(_onTriggerc2cd004f581e4bc0OnLoad);
            on<UserListSceneTriggere1f5b61cac9d48b8OnClickEvent>(_onTriggere1f5b61cac9d48b8OnClick);
            on<UserListSceneTrigger01A1C5E873697D77A7C135E01BAB9AE5OnClickEvent>(_onTrigger01A1C5E873697D77A7C135E01BAB9AE5OnClick);
            on<UserListSceneTrigger01A1C5EAA48A7939AB049A71AD0DCC74OnClickEvent>(_onTrigger01A1C5EAA48A7939AB049A71AD0DCC74OnClick);
            on<UserListSceneTrigger01A1C5EB168C7F4B8F03918B233F2243OnClickEvent>(_onTrigger01A1C5EB168C7F4B8F03918B233F2243OnClick);
            on<UserListSceneTrigger01A1C97825F478C999C27BEAA0A6DC0BOnClickEvent>(_onTrigger01A1C97825F478C999C27BEAA0A6DC0BOnClick);
            on<UserListSceneTrigger01A19B73097470E4B9C7EFF2C405E1A4FormSubmitEvent>(_onTrigger01A19B73097470E4B9C7EFF2C405E1A4FormSubmit);
            on<UserListSceneTrigger01A19B82A401710099CAFD2B44EF628AFormSubmitEvent>(_onTrigger01A19B82A401710099CAFD2B44EF628AFormSubmit);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(UserListSceneTriggerc2cd004f581e4bc0OnLoadEvent());
                }



                      FutureOr<void> _onFormModelFbe544f56926(
                        UserListSceneFormModelFbe544f56926Event event,
                        Emitter<UserListSceneState> emit,
                          ) {
                          emit(state.copyWith(formModelFbe544f56926: event.value));
                          }
                      FutureOr<void> _onFormHeaderDataF8a29905eaf7(
                        UserListSceneFormHeaderDataF8a29905eaf7Event event,
                        Emitter<UserListSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderDataF8a29905eaf7: event.value));
                          }
                      FutureOr<void> _onFormMetaData3594f4050da9(
                        UserListSceneFormMetaData3594f4050da9Event event,
                        Emitter<UserListSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData3594f4050da9: event.value));
                          }
                      FutureOr<void> _onFormInputData(
                        UserListSceneFormInputDataEvent event,
                        Emitter<UserListSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData: event.value));
                          }
                      FutureOr<void> _onFormInputData01A19B82B33879088081ABEE99C67252(
                        UserListSceneFormInputData01A19B82B33879088081ABEE99C67252Event event,
                        Emitter<UserListSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A19B82B33879088081ABEE99C67252: event.value));
                          }
                      FutureOr<void> _onFormModel4fa8c461bfe2(
                        UserListSceneFormModel4fa8c461bfe2Event event,
                        Emitter<UserListSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel4fa8c461bfe2: event.value));
                          }
                      FutureOr<void> _onFormMetaData9c0227a10dd0(
                        UserListSceneFormMetaData9c0227a10dd0Event event,
                        Emitter<UserListSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData9c0227a10dd0: event.value));
                          }
                      FutureOr<void> _onFormHeaderData5e33241498d1(
                        UserListSceneFormHeaderData5e33241498d1Event event,
                        Emitter<UserListSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData5e33241498d1: event.value));
                          }

                          FutureOr<void> _onTrigger1e1e7d4ef9814b57OnClick(
                            UserListSceneTrigger1e1e7d4ef9814b57OnClickEvent event,
                            Emitter<UserListSceneState> emit,
                              ) async {
                                      var l_allTab = pageBloc.state.allTab;
        var l_adminTab = pageBloc.state.adminTab;
        var l_userTab = pageBloc.state.userTab;
        var l_userList = di<AppBloc>().state.userList;
  dynamic adminUsersResult;
        l_allTab = 0;
        pageBloc.add(UserListAllTabEvent(l_allTab));
        l_adminTab = 1;
        pageBloc.add(UserListAdminTabEvent(l_adminTab));
        l_userTab = 0;
        pageBloc.add(UserListUserTabEvent(l_userTab));
        adminUsersResult = await AdminUsersUseCase(repository: AdminUsersRepositoryImpl()).call(
          {
          "role": "admin"
        },
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}",
              "Cache-Control": "no-cache",
              "User-Agent": "KuickStudio/1.0",
              "Accept": "*/*",
              "Accept-Encoding": "gzip, deflate, br",
              "Connection": "keep-alive"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/users",
        );
      if ((((adminUsersResult?.statusCode ?? qJsonPath((adminUsersResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((adminUsersResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_userList = AppUserList.listFromJsonValue(qJsonPath((adminUsersResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppUserListEvent(l_userList));
      }
      }
 }
                          FutureOr<void> _onTrigger23fe1a09df3f42b1OnChange(
                            UserListSceneTrigger23fe1a09df3f42b1OnChangeEvent event,
                            Emitter<UserListSceneState> emit,
                              ) async {
                                      var l_userList = di<AppBloc>().state.userList;
  dynamic adminUsersGetResult;
        adminUsersGetResult = await AdminUsersGetUseCase(repository: AdminUsersGetRepositoryImpl()).call(
          {
          "q": state.formInputData?['search_list'],
          "role": ((pageBloc.state.selectedTabRole).toString() == ('all').toString()) ? di<AppBloc>().state.emptyString : pageBloc.state.selectedTabRole
        },
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}",
              "Cache-Control": "no-cache",
              "User-Agent": "KuickStudio/1.0",
              "Accept": "*/*",
              "Accept-Encoding": "gzip, deflate, br",
              "Connection": "keep-alive"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/users",
        );
      if ((((adminUsersGetResult?.statusCode ?? qJsonPath((adminUsersGetResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
        l_userList = AppUserList.listFromJsonValue(qJsonPath((adminUsersGetResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppUserListEvent(l_userList));
      }
 }
                          FutureOr<void> _onTrigger3a5b5e1a5afa42d5OnClick(
                            UserListSceneTrigger3a5b5e1a5afa42d5OnClickEvent event,
                            Emitter<UserListSceneState> emit,
                              ) async {
                                      var l_allTab = pageBloc.state.allTab;
        var l_adminTab = pageBloc.state.adminTab;
        var l_userTab = pageBloc.state.userTab;
        var l_userList = di<AppBloc>().state.userList;
  dynamic adminUsersResult;
        l_allTab = 0;
        pageBloc.add(UserListAllTabEvent(l_allTab));
        l_adminTab = 0;
        pageBloc.add(UserListAdminTabEvent(l_adminTab));
        l_userTab = 1;
        pageBloc.add(UserListUserTabEvent(l_userTab));
        adminUsersResult = await AdminUsersUseCase(repository: AdminUsersRepositoryImpl()).call(
          {
          "role": "user"
        },
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}",
              "Cache-Control": "no-cache",
              "User-Agent": "KuickStudio/1.0",
              "Accept": "*/*",
              "Accept-Encoding": "gzip, deflate, br",
              "Connection": "keep-alive"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/users",
        );
      if ((((adminUsersResult?.statusCode ?? qJsonPath((adminUsersResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((adminUsersResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_userList = AppUserList.listFromJsonValue(qJsonPath((adminUsersResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppUserListEvent(l_userList));
      }
      }
 }
                          FutureOr<void> _onTrigger5d0a74614d9b4e3bOnClick(
                            UserListSceneTrigger5d0a74614d9b4e3bOnClickEvent event,
                            Emitter<UserListSceneState> emit,
                              ) {
                                    di.get<AppRouter>().toNamed('add-user', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger898fca442f424288OnClick(
                            UserListSceneTrigger898fca442f424288OnClickEvent event,
                            Emitter<UserListSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTriggerb452ef2ed7bb4c96OnClick(
                            UserListSceneTriggerb452ef2ed7bb4c96OnClickEvent event,
                            Emitter<UserListSceneState> emit,
                              ) async {
                                      var l_allTab = pageBloc.state.allTab;
        var l_adminTab = pageBloc.state.adminTab;
        var l_userTab = pageBloc.state.userTab;
        var l_userList = di<AppBloc>().state.userList;
  dynamic adminUsersResult;
        l_allTab = 1;
        pageBloc.add(UserListAllTabEvent(l_allTab));
        l_adminTab = 0;
        pageBloc.add(UserListAdminTabEvent(l_adminTab));
        l_userTab = 0;
        pageBloc.add(UserListUserTabEvent(l_userTab));
        adminUsersResult = await AdminUsersUseCase(repository: AdminUsersRepositoryImpl()).call(
          {
          "role": di<AppBloc>().state.emptyString
        },
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/users",
        );
      if ((((adminUsersResult?.statusCode ?? qJsonPath((adminUsersResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((adminUsersResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_userList = AppUserList.listFromJsonValue(qJsonPath((adminUsersResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppUserListEvent(l_userList));
      }
      }
 }
                          FutureOr<void> _onTriggerbab9b85a81ff465fFormSubmit(
                            UserListSceneTriggerbab9b85a81ff465fFormSubmitEvent event,
                            Emitter<UserListSceneState> emit,
                              ) {
                               }
                          FutureOr<void> _onTriggerc2cd004f581e4bc0OnLoad(
                            UserListSceneTriggerc2cd004f581e4bc0OnLoadEvent event,
                            Emitter<UserListSceneState> emit,
                              ) async {
                                      var l_userList = di<AppBloc>().state.userList;
        var l_allTab = pageBloc.state.allTab;
        var l_adminTab = pageBloc.state.adminTab;
        var l_userTab = pageBloc.state.userTab;
        var l_toast = di<AppBloc>().state.toast;
  dynamic adminUsersGetResult;
        adminUsersGetResult = await AdminUsersGetUseCase(repository: AdminUsersGetRepositoryImpl()).call(
          {
          "role": pageBloc.state.selectedRoleActive,
          "page": 1,
          "per_page": 20
        },
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/users",
        );
      if ((((adminUsersGetResult?.statusCode ?? qJsonPath((adminUsersGetResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((adminUsersGetResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_userList = AppUserList.listFromJsonValue(qJsonPath((adminUsersGetResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppUserListEvent(l_userList));
        l_allTab = 1;
        pageBloc.add(UserListAllTabEvent(l_allTab));
        l_adminTab = 0;
        pageBloc.add(UserListAdminTabEvent(l_adminTab));
        l_userTab = 0;
        pageBloc.add(UserListUserTabEvent(l_userTab));
      }
      }
      else {
        l_toast = (di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((adminUsersGetResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((adminUsersGetResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
      }
 }
                          FutureOr<void> _onTriggere1f5b61cac9d48b8OnClick(
                            UserListSceneTriggere1f5b61cac9d48b8OnClickEvent event,
                            Emitter<UserListSceneState> emit,
                              ) {
                                      var l_selectedUserForEdit = di<AppBloc>().state.selectedUserForEdit;
      if (((di<AppBloc>().state.loginData?.user?.role).toString() == ('admin').toString())) {
        l_selectedUserForEdit = AppSelectedUserForEdit.fromJsonValue(event.item);
        di<AppBloc>().add(AppSelectedUserForEditEvent(l_selectedUserForEdit));
      di.get<AppRouter>().toNamed('edit-user', data: {"allowBackNavigation":true});
      }
 }
                          FutureOr<void> _onTrigger01A1C5E873697D77A7C135E01BAB9AE5OnClick(
                            UserListSceneTrigger01A1C5E873697D77A7C135E01BAB9AE5OnClickEvent event,
                            Emitter<UserListSceneState> emit,
                              ) {
                                      var l_selectedRoleActive = pageBloc.state.selectedRoleActive;
        l_selectedRoleActive = "admin";
        pageBloc.add(UserListSelectedRoleActiveEvent(l_selectedRoleActive));
 }
                          FutureOr<void> _onTrigger01A1C5EAA48A7939AB049A71AD0DCC74OnClick(
                            UserListSceneTrigger01A1C5EAA48A7939AB049A71AD0DCC74OnClickEvent event,
                            Emitter<UserListSceneState> emit,
                              ) {
                                      var l_selectedRoleActive = pageBloc.state.selectedRoleActive;
        l_selectedRoleActive = "user";
        pageBloc.add(UserListSelectedRoleActiveEvent(l_selectedRoleActive));
 }
                          FutureOr<void> _onTrigger01A1C5EB168C7F4B8F03918B233F2243OnClick(
                            UserListSceneTrigger01A1C5EB168C7F4B8F03918B233F2243OnClickEvent event,
                            Emitter<UserListSceneState> emit,
                              ) {
                                      var l_selectedRoleActive = pageBloc.state.selectedRoleActive;
        l_selectedRoleActive = "staff";
        pageBloc.add(UserListSelectedRoleActiveEvent(l_selectedRoleActive));
 }
                          FutureOr<void> _onTrigger01A1C97825F478C999C27BEAA0A6DC0BOnClick(
                            UserListSceneTrigger01A1C97825F478C999C27BEAA0A6DC0BOnClickEvent event,
                            Emitter<UserListSceneState> emit,
                              ) async {
                                      var l_usersRoleTab = pageBloc.state.usersRoleTab;
        var l_userList = di<AppBloc>().state.userList;
  dynamic adminUsersResult;
      if (((l_usersRoleTab?.elementAtOrNull((event.itemIndex ?? 0))?.is_selected).toString() == (true).toString())) {
        l_usersRoleTab = (() {
        final list = List<UserListUsersRoleTab>.from(l_usersRoleTab);
        if (list.length > (event.itemIndex ?? 0)) {
          list[(event.itemIndex ?? 0)] = list[(event.itemIndex ?? 0)].copyWith(is_selected: (getBool(("false")?.toString()) ?? false));
        }
        return list;
      })();
        pageBloc.add(UserListUsersRoleTabEvent(l_usersRoleTab));
      }
      else {
        l_usersRoleTab = (() {
        final list = List<UserListUsersRoleTab>.from((() {
        final list = List<UserListUsersRoleTab>.from(l_usersRoleTab);
        if (list.length > (event.itemIndex ?? 0)) {
          list[(event.itemIndex ?? 0)] = list[(event.itemIndex ?? 0)].copyWith(is_selected: (getBool(("false")?.toString()) ?? false));
        }
        return list;
      })());
        if (list.length > (event.itemIndex ?? 0)) {
          list[(event.itemIndex ?? 0)] = list[(event.itemIndex ?? 0)].copyWith(is_selected: (getBool(("true")?.toString()) ?? false));
        }
        return list;
      })();
        pageBloc.add(UserListUsersRoleTabEvent(l_usersRoleTab));
      }
        adminUsersResult = await AdminUsersUseCase(repository: AdminUsersRepositoryImpl()).call(
          {
          "role": event.item?.value
        },
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/users",
        );
      if ((((adminUsersResult?.statusCode ?? qJsonPath((adminUsersResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((adminUsersResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_userList = AppUserList.listFromJsonValue(qJsonPath((adminUsersResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppUserListEvent(l_userList));
      }
      }
 }
                          FutureOr<void> _onTrigger01A19B73097470E4B9C7EFF2C405E1A4FormSubmit(
                            UserListSceneTrigger01A19B73097470E4B9C7EFF2C405E1A4FormSubmitEvent event,
                            Emitter<UserListSceneState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger01A19B82A401710099CAFD2B44EF628AFormSubmit(
                            UserListSceneTrigger01A19B82A401710099CAFD2B44EF628AFormSubmitEvent event,
                            Emitter<UserListSceneState> emit,
                              ) {
                               }


                                  }

