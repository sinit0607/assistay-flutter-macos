import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:kuick_studio_export_flutter/state/pages/user_list/models/user_list_users_role_tab.dart';
import 'package:qlib/qlib.dart';
export 'package:kuick_studio_export_flutter/state/pages/user_list/models/user_list_users_role_tab.dart';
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

part 'user_list_event.dart';
part 'user_list_state.dart';

class UserListBloc extends Bloc<UserListEvent,
  UserListState>
  with ClosedBlocGuard<UserListEvent, UserListState> {

      UserListBloc() : super(UserListState.initial()) {
      
          on<UserListCurrentSceneEvent>(_onCurrentScene);
          on<UserListSelectedRoleActiveEvent>(_onSelectedRoleActive);
          on<UserListUsersRoleTabEvent>(_onUsersRoleTab);
          on<UserListSelectedTabRoleEvent>(_onSelectedTabRole);
          on<UserListAllTabEvent>(_onAllTab);
          on<UserListAdminTabEvent>(_onAdminTab);
          on<UserListUserTabEvent>(_onUserTab);
            on<UserListTrigger01A1C5E873697D77A7C135E01BAB9AE5OnClickEvent>(_onTrigger01A1C5E873697D77A7C135E01BAB9AE5OnClick);
            on<UserListTrigger01A1C5EAA48A7939AB049A71AD0DCC74OnClickEvent>(_onTrigger01A1C5EAA48A7939AB049A71AD0DCC74OnClick);
            on<UserListTrigger01A1C5EB168C7F4B8F03918B233F2243OnClickEvent>(_onTrigger01A1C5EB168C7F4B8F03918B233F2243OnClick);
            on<UserListTrigger01A1C97825F478C999C27BEAA0A6DC0BOnClickEvent>(_onTrigger01A1C97825F478C999C27BEAA0A6DC0BOnClick);
            on<UserListTrigger01A19B73097470E4B9C7EFF2C405E1A4FormSubmitEvent>(_onTrigger01A19B73097470E4B9C7EFF2C405E1A4FormSubmit);
            on<UserListTrigger01A19B82A401710099CAFD2B44EF628AFormSubmitEvent>(_onTrigger01A19B82A401710099CAFD2B44EF628AFormSubmit);
                }



                      FutureOr<void> _onCurrentScene(
                        UserListCurrentSceneEvent event,
                        Emitter<UserListState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onSelectedRoleActive(
                        UserListSelectedRoleActiveEvent event,
                        Emitter<UserListState> emit,
                          ) {
                          emit(state.copyWith(selectedRoleActive: event.value));
                          }
                      FutureOr<void> _onUsersRoleTab(
                        UserListUsersRoleTabEvent event,
                        Emitter<UserListState> emit,
                          ) {
                          emit(state.copyWith(usersRoleTab: event.value));
                          }
                      FutureOr<void> _onSelectedTabRole(
                        UserListSelectedTabRoleEvent event,
                        Emitter<UserListState> emit,
                          ) {
                          emit(state.copyWith(selectedTabRole: event.value));
                          }
                      FutureOr<void> _onAllTab(
                        UserListAllTabEvent event,
                        Emitter<UserListState> emit,
                          ) {
                          emit(state.copyWith(allTab: event.value));
                          }
                      FutureOr<void> _onAdminTab(
                        UserListAdminTabEvent event,
                        Emitter<UserListState> emit,
                          ) {
                          emit(state.copyWith(adminTab: event.value));
                          }
                      FutureOr<void> _onUserTab(
                        UserListUserTabEvent event,
                        Emitter<UserListState> emit,
                          ) {
                          emit(state.copyWith(userTab: event.value));
                          }

                          FutureOr<void> _onTrigger01A1C5E873697D77A7C135E01BAB9AE5OnClick(
                            UserListTrigger01A1C5E873697D77A7C135E01BAB9AE5OnClickEvent event,
                            Emitter<UserListState> emit,
                              ) {
                                      var l_selectedRoleActive = state.selectedRoleActive;
        l_selectedRoleActive = "admin";
        emit(state.copyWith(selectedRoleActive: l_selectedRoleActive));
 }
                          FutureOr<void> _onTrigger01A1C5EAA48A7939AB049A71AD0DCC74OnClick(
                            UserListTrigger01A1C5EAA48A7939AB049A71AD0DCC74OnClickEvent event,
                            Emitter<UserListState> emit,
                              ) {
                                      var l_selectedRoleActive = state.selectedRoleActive;
        l_selectedRoleActive = "user";
        emit(state.copyWith(selectedRoleActive: l_selectedRoleActive));
 }
                          FutureOr<void> _onTrigger01A1C5EB168C7F4B8F03918B233F2243OnClick(
                            UserListTrigger01A1C5EB168C7F4B8F03918B233F2243OnClickEvent event,
                            Emitter<UserListState> emit,
                              ) {
                                      var l_selectedRoleActive = state.selectedRoleActive;
        l_selectedRoleActive = "staff";
        emit(state.copyWith(selectedRoleActive: l_selectedRoleActive));
 }
                          FutureOr<void> _onTrigger01A1C97825F478C999C27BEAA0A6DC0BOnClick(
                            UserListTrigger01A1C97825F478C999C27BEAA0A6DC0BOnClickEvent event,
                            Emitter<UserListState> emit,
                              ) async {
                                      var l_usersRoleTab = state.usersRoleTab;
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
        emit(state.copyWith(usersRoleTab: l_usersRoleTab));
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
        emit(state.copyWith(usersRoleTab: l_usersRoleTab));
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
                            UserListTrigger01A19B73097470E4B9C7EFF2C405E1A4FormSubmitEvent event,
                            Emitter<UserListState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger01A19B82A401710099CAFD2B44EF628AFormSubmit(
                            UserListTrigger01A19B82A401710099CAFD2B44EF628AFormSubmitEvent event,
                            Emitter<UserListState> emit,
                              ) {
                               }


                                  }

