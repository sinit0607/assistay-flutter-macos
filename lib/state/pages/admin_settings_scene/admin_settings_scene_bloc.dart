import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:qlib/qlib.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/admin_users_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/admin_users_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/admin_categories_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/admin_categories_repository_impl.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/admin_rooms_get_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/admin_rooms_get_repository_impl.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/admin_staff_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/admin_staff_repository_impl.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'admin_settings_scene_event.dart';
part 'admin_settings_scene_state.dart';

class AdminSettingsSceneBloc extends Bloc<AdminSettingsSceneEvent,
  AdminSettingsSceneState>
  with ClosedBlocGuard<AdminSettingsSceneEvent, AdminSettingsSceneState>,
    QEffectEmitter<AdminSettingsSceneEvent, AdminSettingsSceneState> {

      AdminSettingsSceneBloc() : super(AdminSettingsSceneState.initial()) {
      
            on<AdminSettingsSceneTrigger335e7f5183c848ebOnClickEvent>(_onTrigger335e7f5183c848ebOnClick);
            on<AdminSettingsSceneTrigger3eb52be2d6774b6dOnClickEvent>(_onTrigger3eb52be2d6774b6dOnClick);
            on<AdminSettingsSceneTrigger3fd1fde17b7b4866OnClickEvent>(_onTrigger3fd1fde17b7b4866OnClick);
            on<AdminSettingsSceneTrigger5cd558fbe19c4e2fOnClickEvent>(_onTrigger5cd558fbe19c4e2fOnClick);
            on<AdminSettingsSceneTrigger931dcef8f27149b9OnClickEvent>(_onTrigger931dcef8f27149b9OnClick);
            on<AdminSettingsSceneTriggeraba11756ba7f41c2OnLoadEvent>(_onTriggeraba11756ba7f41c2OnLoad);
            on<AdminSettingsSceneTrigger01A18BD643B1762084535AD94781A173OnClickEvent>(_onTrigger01A18BD643B1762084535AD94781A173OnClick);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(AdminSettingsSceneTriggeraba11756ba7f41c2OnLoadEvent());
                }




                          FutureOr<void> _onTrigger335e7f5183c848ebOnClick(
                            AdminSettingsSceneTrigger335e7f5183c848ebOnClickEvent event,
                            Emitter<AdminSettingsSceneState> emit,
                              ) {
                                    di.get<AppRouter>().toNamed('room-list', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger3eb52be2d6774b6dOnClick(
                            AdminSettingsSceneTrigger3eb52be2d6774b6dOnClickEvent event,
                            Emitter<AdminSettingsSceneState> emit,
                              ) {
                                    di.get<AppRouter>().toNamed('user-list', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger3fd1fde17b7b4866OnClick(
                            AdminSettingsSceneTrigger3fd1fde17b7b4866OnClickEvent event,
                            Emitter<AdminSettingsSceneState> emit,
                              ) {
                                    di.get<AppRouter>().toNamed('servives-list', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger5cd558fbe19c4e2fOnClick(
                            AdminSettingsSceneTrigger5cd558fbe19c4e2fOnClickEvent event,
                            Emitter<AdminSettingsSceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.dialog(componentId: '01A18C3D6B7A79F5AD3122B58F2A8974'));
 }
                          FutureOr<void> _onTrigger931dcef8f27149b9OnClick(
                            AdminSettingsSceneTrigger931dcef8f27149b9OnClickEvent event,
                            Emitter<AdminSettingsSceneState> emit,
                              ) {
                                    di.get<AppRouter>().toNamed('staff-list', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTriggeraba11756ba7f41c2OnLoad(
                            AdminSettingsSceneTriggeraba11756ba7f41c2OnLoadEvent event,
                            Emitter<AdminSettingsSceneState> emit,
                              ) {
                                      var l_roomList = di<AppBloc>().state.roomList;
        var l_categoryList = di<AppBloc>().state.categoryList;
        var l_userList = di<AppBloc>().state.userList;
        var l_staffListData = di<AppBloc>().state.staffListData;
        l_roomList = const [];
        di<AppBloc>().add(AppRoomListEvent(l_roomList));
        l_categoryList = const [];
        di<AppBloc>().add(AppCategoryListEvent(l_categoryList));
        l_userList = const [];
        di<AppBloc>().add(AppUserListEvent(l_userList));
        l_staffListData = const [];
        di<AppBloc>().add(AppStaffListDataEvent(l_staffListData));
      _executeAba11756ba7f41c2OnLoadParallel1(event, emit);
 }
                          FutureOr<void> _onTrigger01A18BD643B1762084535AD94781A173OnClick(
                            AdminSettingsSceneTrigger01A18BD643B1762084535AD94781A173OnClickEvent event,
                            Emitter<AdminSettingsSceneState> emit,
                              ) {
                                      var l_loginData = di<AppBloc>().state.loginData;
        l_loginData = const AppLoginData();
        di<AppBloc>().add(AppLoginDataEvent(l_loginData));
      di.get<AppRouter>().toNamed('log-in', data: {"allowBackNavigation":true});
 }

                                Future<void> _executeAba11756ba7f41c2OnLoadParallel1(AdminSettingsSceneTriggeraba11756ba7f41c2OnLoadEvent event, Emitter<AdminSettingsSceneState> emit) async {
        var l_userList = di<AppBloc>().state.userList;
        var l_categoryList = di<AppBloc>().state.categoryList;
        var l_roomList = di<AppBloc>().state.roomList;
        var l_staffListData = di<AppBloc>().state.staffListData;
  dynamic adminUsersResult;
  dynamic adminCategoriesResult;
  dynamic adminRoomsGetResult;
  dynamic adminStaffResult;
      Future(() async {
        adminUsersResult = await AdminUsersUseCase(repository: AdminUsersRepositoryImpl()).call(
        {},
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
      });
      Future(() async {
        adminCategoriesResult = await AdminCategoriesUseCase(repository: AdminCategoriesRepositoryImpl()).call(
        {},
        headers: {
        "Authorization": "Bearer ${di<AppBloc>().state.token}",
        "Cache-Control": "no-cache",
        "User-Agent": "KuickStudio/1.0",
        "Accept": "*/*",
        "Accept-Encoding": "gzip, deflate, br",
        "Connection": "keep-alive"
        },
        dynamicUrl: "${di<AppBloc>().state.baseUrl}/${di<AppBloc>().state.loginData?.user?.role}/categories",
        );
        if ((((adminCategoriesResult?.statusCode ?? qJsonPath((adminCategoriesResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString()) || (((adminCategoriesResult?.statusCode ?? qJsonPath((adminCategoriesResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (304).toString())) {
        if (((qJsonPath((adminCategoriesResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_categoryList = AppCategoryList.listFromJsonValue(qJsonPath((adminCategoriesResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppCategoryListEvent(l_categoryList));
        }
        }
      });
      Future(() async {
        adminRoomsGetResult = await AdminRoomsGetUseCase(repository: AdminRoomsGetRepositoryImpl()).call(
        {},
        headers: {
        "Authorization": "Bearer ${di<AppBloc>().state.token}"
        },
        dynamicUrl: "${di<AppBloc>().state.baseUrl}/${((di<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) ? 'directory' : 'admin'}/rooms",
        );
        if ((((adminRoomsGetResult?.statusCode ?? qJsonPath((adminRoomsGetResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString()) || (((adminRoomsGetResult?.statusCode ?? qJsonPath((adminRoomsGetResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (304).toString())) {
        if (((qJsonPath((adminRoomsGetResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_roomList = AppRoomList.listFromJsonValue(qJsonPath((adminRoomsGetResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppRoomListEvent(l_roomList));
        }
        }
      });
      Future(() async {
        adminStaffResult = await AdminStaffUseCase(repository: AdminStaffRepositoryImpl()).call(
        {},
        headers: {
        "Authorization": "Bearer ${di<AppBloc>().state.token}",
        "Cache-Control": "no-cache",
        "User-Agent": "KuickStudio/1.0",
        "Accept": "*/*",
        "Accept-Encoding": "gzip, deflate, br",
        "Connection": "keep-alive"
        },
        dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/staff",
        );
        if ((((adminStaffResult?.statusCode ?? qJsonPath((adminStaffResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
        if (((qJsonPath((adminStaffResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_staffListData = AppStaffListData.listFromJsonValue(qJsonPath((adminStaffResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppStaffListDataEvent(l_staffListData));
        }
        }
      });
  }

                                  }

