import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:kuick_studio_export_flutter/state/pages/staff_home_scene/models/staff_home_scene_user_cat.dart';
import 'package:qlib/qlib.dart';
export 'package:kuick_studio_export_flutter/state/pages/staff_home_scene/models/staff_home_scene_user_cat.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/desk_requests_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/desk_requests_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/service_requests_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/service_requests_repository_impl.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/desk_summary_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/desk_summary_repository_impl.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/me_devices_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/me_devices_repository_impl.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/notifications_unreadcount_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/notifications_unreadcount_repository_impl.dart';
import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:kuick_studio_export_flutter/push/q_push.dart';
import 'package:app_router/app_router.dart';
import 'package:kuick_studio_export_flutter/state/pages/staff_home/staff_home_bloc.dart';

part 'staff_home_scene_event.dart';
part 'staff_home_scene_state.dart';

class StaffHomeSceneBloc extends Bloc<StaffHomeSceneEvent,
  StaffHomeSceneState>
  with ClosedBlocGuard<StaffHomeSceneEvent, StaffHomeSceneState>,
    QEffectEmitter<StaffHomeSceneEvent, StaffHomeSceneState> {
    final StaffHomeBloc pageBloc;

      StaffHomeSceneBloc({
      
      required this.pageBloc,
      }) : super(StaffHomeSceneState.initial()) {
      
          on<StaffHomeSceneUserCatEvent>(_onUserCat);
            on<StaffHomeSceneTrigger0a814bca29584373OnLoadEvent>(_onTrigger0a814bca29584373OnLoad);
            on<StaffHomeSceneTrigger0bf2acce026844afOnClickEvent>(_onTrigger0bf2acce026844afOnClick);
            on<StaffHomeSceneTrigger132b654773be41bfOnLoadEvent>(_onTrigger132b654773be41bfOnLoad);
            on<StaffHomeSceneTrigger132b654773be41bfOnClickEvent>(_onTrigger132b654773be41bfOnClick);
            on<StaffHomeSceneTrigger2986e1e80cc641dfOnLoadEvent>(_onTrigger2986e1e80cc641dfOnLoad);
            on<StaffHomeSceneTrigger43e61abce32e48acOnLoadEvent>(_onTrigger43e61abce32e48acOnLoad);
            on<StaffHomeSceneTrigger640f9cf822844febOnLoadEvent>(_onTrigger640f9cf822844febOnLoad);
            on<StaffHomeSceneTrigger65d0ebae6d294ba2OnClickEvent>(_onTrigger65d0ebae6d294ba2OnClick);
            on<StaffHomeSceneTrigger6b89b6cd380d4effOnClickEvent>(_onTrigger6b89b6cd380d4effOnClick);
            on<StaffHomeSceneTrigger9a0bde1a682a424aOnClickEvent>(_onTrigger9a0bde1a682a424aOnClick);
            on<StaffHomeSceneTriggera1dfb2e6026e4ac2OnClickEvent>(_onTriggera1dfb2e6026e4ac2OnClick);
            on<StaffHomeSceneTriggerb9cf25b558d6417bOnClickEvent>(_onTriggerb9cf25b558d6417bOnClick);
            on<StaffHomeSceneTriggerd12fa5797b1b4b9aOnClickEvent>(_onTriggerd12fa5797b1b4b9aOnClick);
            on<StaffHomeSceneTriggerff8889843bb74b9bOnLoadEvent>(_onTriggerff8889843bb74b9bOnLoad);
            on<StaffHomeSceneTrigger01A196D6E60473A7924E416F99CB2662OnClickEvent>(_onTrigger01A196D6E60473A7924E416F99CB2662OnClick);
            on<StaffHomeSceneTrigger01A1CFBACB7C746BA1ED5C660F7F188FOnLoadEvent>(_onTrigger01A1CFBACB7C746BA1ED5C660F7F188FOnLoad);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(StaffHomeSceneTrigger0a814bca29584373OnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(StaffHomeSceneTrigger132b654773be41bfOnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(StaffHomeSceneTrigger2986e1e80cc641dfOnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(StaffHomeSceneTrigger43e61abce32e48acOnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(StaffHomeSceneTrigger640f9cf822844febOnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(StaffHomeSceneTriggerff8889843bb74b9bOnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(StaffHomeSceneTrigger01A1CFBACB7C746BA1ED5C660F7F188FOnLoadEvent());
                }



                      FutureOr<void> _onUserCat(
                        StaffHomeSceneUserCatEvent event,
                        Emitter<StaffHomeSceneState> emit,
                          ) {
                          emit(state.copyWith(userCat: event.value));
                          }

                          FutureOr<void> _onTrigger0a814bca29584373OnLoad(
                            StaffHomeSceneTrigger0a814bca29584373OnLoadEvent event,
                            Emitter<StaffHomeSceneState> emit,
                              ) async {
                                      var l_summary = di<AppBloc>().state.summary;
        var l_userCategory = pageBloc.state.userCategory;
  dynamic deskSummaryResult;
        deskSummaryResult = await DeskSummaryUseCase(repository: DeskSummaryRepositoryImpl()).call(
          {},
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/desk/summary",
        );
      if ((((deskSummaryResult?.statusCode ?? qJsonPath((deskSummaryResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((deskSummaryResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_summary = AppSummary.fromJsonValue(qJsonPath((deskSummaryResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppSummaryEvent(l_summary));
        l_userCategory = StaffHomeUserCategory.listFromJsonValue(qJsonPath((deskSummaryResult.dataOrNull as dynamic), const <Object>['data', 'data', 'categories']));
        pageBloc.add(StaffHomeUserCategoryEvent(l_userCategory));
      }
      }
 }
                          FutureOr<void> _onTrigger0bf2acce026844afOnClick(
                            StaffHomeSceneTrigger0bf2acce026844afOnClickEvent event,
                            Emitter<StaffHomeSceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.dialog(componentId: '01A19B270F467E28BF070196B6FFA607'));
 }
                          FutureOr<void> _onTrigger132b654773be41bfOnLoad(
                            StaffHomeSceneTrigger132b654773be41bfOnLoadEvent event,
                            Emitter<StaffHomeSceneState> emit,
                              ) async {
                                dynamic meDevicesResult;
      // Get Device Token (Push Notifications, DP-017)
      final String? l_deviceToken = await QPush.getDeviceToken(
        askPermission: true,
      );
      final bool l_deviceTokenSuccess = l_deviceToken != null && l_deviceToken.isNotEmpty;
      if (l_deviceToken != null && l_deviceToken.isNotEmpty) {
        di<AppBloc>().add(AppDeviceTokenEvent(l_deviceToken ?? ''));
      }
      if (l_deviceTokenSuccess) {
        meDevicesResult = await MeDevicesUseCase(repository: MeDevicesRepositoryImpl()).call(
          {
          "token": l_deviceToken,
          "platform": di<AppBloc>().state.deviceType,
          "app": "staff"
        },
          headers: {
              "Content-Type": "application/json",
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/me/devices",
        );
      if ((((meDevicesResult?.statusCode ?? qJsonPath((meDevicesResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      }
      } else {
      }
 }
                          FutureOr<void> _onTrigger132b654773be41bfOnClick(
                            StaffHomeSceneTrigger132b654773be41bfOnClickEvent event,
                            Emitter<StaffHomeSceneState> emit,
                              ) {
                                    di.get<AppRouter>().toNamed('notifications', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger2986e1e80cc641dfOnLoad(
                            StaffHomeSceneTrigger2986e1e80cc641dfOnLoadEvent event,
                            Emitter<StaffHomeSceneState> emit,
                              ) async {
                                      var l_staffHomeReqList = di<AppBloc>().state.staffHomeReqList;
  dynamic deskRequestsResult;
        deskRequestsResult = await DeskRequestsUseCase(repository: DeskRequestsRepositoryImpl()).call(
          {
          "status": "pending"
        },
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/desk/requests",
        );
      if ((((deskRequestsResult?.statusCode ?? qJsonPath((deskRequestsResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((deskRequestsResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_staffHomeReqList = AppStaffHomeReqList.listFromJsonValue(qJsonPath((deskRequestsResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppStaffHomeReqListEvent(l_staffHomeReqList));
      }
      }
 }
                          FutureOr<void> _onTrigger43e61abce32e48acOnLoad(
                            StaffHomeSceneTrigger43e61abce32e48acOnLoadEvent event,
                            Emitter<StaffHomeSceneState> emit,
                              ) async {
                                      var l_notiReadCount = pageBloc.state.notiReadCount;
  dynamic notificationsUnreadcountResult;
        notificationsUnreadcountResult = await NotificationsUnreadcountUseCase(repository: NotificationsUnreadcountRepositoryImpl()).call(
          {},
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/me/notifications/unread-count",
        );
      if ((((notificationsUnreadcountResult?.statusCode ?? qJsonPath((notificationsUnreadcountResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((notificationsUnreadcountResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_notiReadCount = (getInt((qJsonPath((notificationsUnreadcountResult.dataOrNull as dynamic), const <Object>['data', 'data']))?.toString()) ?? 0);
        pageBloc.add(StaffHomeNotiReadCountEvent(l_notiReadCount));
      }
      }
 }
                          FutureOr<void> _onTrigger640f9cf822844febOnLoad(
                            StaffHomeSceneTrigger640f9cf822844febOnLoadEvent event,
                            Emitter<StaffHomeSceneState> emit,
                              ) async {
                                      var l_staffCompletedList = di<AppBloc>().state.staffCompletedList;
  dynamic deskRequestsResult;
        deskRequestsResult = await DeskRequestsUseCase(repository: DeskRequestsRepositoryImpl()).call(
          {
          "status": "completed",
          "mine": "",
          "page": 1,
          "per_page": 20
        },
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}",
              "Cache-Control": "no-cache",
              "User-Agent": "KuickStudio/1.0",
              "Accept": "*/*",
              "Accept-Encoding": "gzip, deflate, br",
              "Connection": "keep-alive"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/desk/requests",
        );
      if ((((deskRequestsResult?.statusCode ?? qJsonPath((deskRequestsResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((deskRequestsResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_staffCompletedList = AppStaffCompletedList.listFromJsonValue(qJsonPath((deskRequestsResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppStaffCompletedListEvent(l_staffCompletedList));
      }
      }
 }
                          FutureOr<void> _onTrigger65d0ebae6d294ba2OnClick(
                            StaffHomeSceneTrigger65d0ebae6d294ba2OnClickEvent event,
                            Emitter<StaffHomeSceneState> emit,
                              ) {
                                    di.get<AppRouter>().toNamed('staff-cancelled-and-status-update', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger6b89b6cd380d4effOnClick(
                            StaffHomeSceneTrigger6b89b6cd380d4effOnClickEvent event,
                            Emitter<StaffHomeSceneState> emit,
                              ) {
                                      var l_selectedReqDataObject = di<AppBloc>().state.selectedReqDataObject;
        var l_reqDetailsClickedId = di<AppBloc>().state.reqDetailsClickedId;
        l_selectedReqDataObject = AppSelectedReqDataObject.fromJsonValue(event.item);
        di<AppBloc>().add(AppSelectedReqDataObjectEvent(l_selectedReqDataObject));
        l_reqDetailsClickedId = (event.item?.id)?.toString() ?? '';
        di<AppBloc>().add(AppReqDetailsClickedIdEvent(l_reqDetailsClickedId));
      di.get<AppRouter>().toNamed('request-page-new', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger9a0bde1a682a424aOnClick(
                            StaffHomeSceneTrigger9a0bde1a682a424aOnClickEvent event,
                            Emitter<StaffHomeSceneState> emit,
                              ) {
                                      var l_reqDetailsClickedId = di<AppBloc>().state.reqDetailsClickedId;
        l_reqDetailsClickedId = (event.item?.id)?.toString() ?? '';
        di<AppBloc>().add(AppReqDetailsClickedIdEvent(l_reqDetailsClickedId));
      di.get<AppRouter>().toNamed('request-page-new', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTriggera1dfb2e6026e4ac2OnClick(
                            StaffHomeSceneTriggera1dfb2e6026e4ac2OnClickEvent event,
                            Emitter<StaffHomeSceneState> emit,
                              ) {
                                      var l_reqDetailsClickedId = di<AppBloc>().state.reqDetailsClickedId;
        l_reqDetailsClickedId = (event.item?.id)?.toString() ?? '';
        di<AppBloc>().add(AppReqDetailsClickedIdEvent(l_reqDetailsClickedId));
      di.get<AppRouter>().toNamed('request-page-new', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTriggerb9cf25b558d6417bOnClick(
                            StaffHomeSceneTriggerb9cf25b558d6417bOnClickEvent event,
                            Emitter<StaffHomeSceneState> emit,
                              ) {
                                      var l_selectedReqDataObject = di<AppBloc>().state.selectedReqDataObject;
        l_selectedReqDataObject = AppSelectedReqDataObject.fromJsonValue(event.item);
        di<AppBloc>().add(AppSelectedReqDataObjectEvent(l_selectedReqDataObject));
      di.get<AppRouter>().toNamed('request-page-new', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTriggerd12fa5797b1b4b9aOnClick(
                            StaffHomeSceneTriggerd12fa5797b1b4b9aOnClickEvent event,
                            Emitter<StaffHomeSceneState> emit,
                              ) {
                                    di.get<AppRouter>().toNamed('notifications', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTriggerff8889843bb74b9bOnLoad(
                            StaffHomeSceneTriggerff8889843bb74b9bOnLoadEvent event,
                            Emitter<StaffHomeSceneState> emit,
                              ) async {
                                      var l_staffAcceptedReqList = di<AppBloc>().state.staffAcceptedReqList;
  dynamic serviceRequestsResult;
        serviceRequestsResult = await ServiceRequestsUseCase(repository: ServiceRequestsRepositoryImpl()).call(
          {
          "status": "accepted",
          "page": 1,
          "per_page": 20
        },
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}",
              "Cache-Control": "no-cache",
              "User-Agent": "KuickStudio/1.0",
              "Accept": "*/*",
              "Accept-Encoding": "gzip, deflate, br",
              "Connection": "keep-alive"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/desk/requests",
        );
      if ((((serviceRequestsResult?.statusCode ?? qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_staffAcceptedReqList = AppStaffAcceptedReqList.listFromJsonValue(qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppStaffAcceptedReqListEvent(l_staffAcceptedReqList));
      }
      }
 }
                          FutureOr<void> _onTrigger01A196D6E60473A7924E416F99CB2662OnClick(
                            StaffHomeSceneTrigger01A196D6E60473A7924E416F99CB2662OnClickEvent event,
                            Emitter<StaffHomeSceneState> emit,
                              ) {
                                    di.get<AppRouter>().toNamed('staff-request-pending', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger01A1CFBACB7C746BA1ED5C660F7F188FOnLoad(
                            StaffHomeSceneTrigger01A1CFBACB7C746BA1ED5C660F7F188FOnLoadEvent event,
                            Emitter<StaffHomeSceneState> emit,
                              ) async {
                                dynamic meDevicesResult;
      // Get Device Token (Push Notifications, DP-017)
      final String? l_deviceToken = await QPush.getDeviceToken(
        askPermission: true,
      );
      final bool l_deviceTokenSuccess = l_deviceToken != null && l_deviceToken.isNotEmpty;
      if (l_deviceToken != null && l_deviceToken.isNotEmpty) {
        di<AppBloc>().add(AppDeviceTokenEvent(l_deviceToken ?? ''));
      }
      if (l_deviceTokenSuccess) {
        meDevicesResult = await MeDevicesUseCase(repository: MeDevicesRepositoryImpl()).call(
          {
          "token": l_deviceToken,
          "platform": di<AppBloc>().state.deviceType,
          "app": "staff"
        },
          headers: {
              "Content-Type": "application/json",
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/me/devices",
        );
      if (meDevicesResult?.isSuccess == true) {
      } else {
      }
      } else {
      }
 }


                                  }

