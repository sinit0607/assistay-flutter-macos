import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:qlib/qlib.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/admin_rooms_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/admin_rooms_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/service_requests_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/service_requests_repository_impl.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/directory_categories_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/directory_categories_repository_impl.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/me_devices_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/me_devices_repository_impl.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/notifications_unreadcount_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/notifications_unreadcount_repository_impl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:qlib/qlib.dart';
import 'package:kuick_studio_export_flutter/push/q_push.dart';
import 'package:kuick_studio_export_flutter/state/pages/home_main/home_main_bloc.dart';

part 'home_main_scene_event.dart';
part 'home_main_scene_state.dart';

class HomeMainSceneBloc extends Bloc<HomeMainSceneEvent,
  HomeMainSceneState>
  with ClosedBlocGuard<HomeMainSceneEvent, HomeMainSceneState>,
    QEffectEmitter<HomeMainSceneEvent, HomeMainSceneState> {
    final HomeMainBloc pageBloc;

      HomeMainSceneBloc({
      
      required this.pageBloc,
      }) : super(HomeMainSceneState.initial()) {
      
            on<HomeMainSceneTrigger071502221a274e71OnClickEvent>(_onTrigger071502221a274e71OnClick);
            on<HomeMainSceneTrigger2f44df944d2f4607OnLoadEvent>(_onTrigger2f44df944d2f4607OnLoad);
            on<HomeMainSceneTrigger50179988ece845aeOnClickEvent>(_onTrigger50179988ece845aeOnClick);
            on<HomeMainSceneTrigger5b3db2cbfb8b4926OnClickEvent>(_onTrigger5b3db2cbfb8b4926OnClick);
            on<HomeMainSceneTrigger8807f274b7784610OnClickEvent>(_onTrigger8807f274b7784610OnClick);
            on<HomeMainSceneTriggerbdaa8633a11a4a52OnClickEvent>(_onTriggerbdaa8633a11a4a52OnClick);
            on<HomeMainSceneTriggerde203a50b334402bOnClickEvent>(_onTriggerde203a50b334402bOnClick);
            on<HomeMainSceneTriggerde34e4fbc3064780OnLoadEvent>(_onTriggerde34e4fbc3064780OnLoad);
            on<HomeMainSceneTriggerde34e4fbc3064780OnClickEvent>(_onTriggerde34e4fbc3064780OnClick);
            on<HomeMainSceneTrigger01A182D69F5D7BA9BFF16C373AC8A3EBOnClickEvent>(_onTrigger01A182D69F5D7BA9BFF16C373AC8A3EBOnClick);
            on<HomeMainSceneTrigger01A182D7335C7810B0174DAF2E043BF6OnClickEvent>(_onTrigger01A182D7335C7810B0174DAF2E043BF6OnClick);
            on<HomeMainSceneTrigger01A182D7F2277FF38DFB094BFF730FCEOnClickEvent>(_onTrigger01A182D7F2277FF38DFB094BFF730FCEOnClick);
            on<HomeMainSceneTrigger01A182D8909D73B2A33B9A23B4F139ACOnClickEvent>(_onTrigger01A182D8909D73B2A33B9A23B4F139ACOnClick);
            on<HomeMainSceneTrigger01A182D978D576939ACD90FE33CE790AOnClickEvent>(_onTrigger01A182D978D576939ACD90FE33CE790AOnClick);
            on<HomeMainSceneTrigger01A186A2313172B5A509A8A99CBEAB38OnLoadEvent>(_onTrigger01A186A2313172B5A509A8A99CBEAB38OnLoad);
            on<HomeMainSceneTrigger01A18728762275DD8E7EF11C8BF303FFOnLoadEvent>(_onTrigger01A18728762275DD8E7EF11C8BF303FFOnLoad);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(HomeMainSceneTrigger2f44df944d2f4607OnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(HomeMainSceneTriggerde34e4fbc3064780OnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(HomeMainSceneTrigger01A186A2313172B5A509A8A99CBEAB38OnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(HomeMainSceneTrigger01A18728762275DD8E7EF11C8BF303FFOnLoadEvent());
                }




                          FutureOr<void> _onTrigger071502221a274e71OnClick(
                            HomeMainSceneTrigger071502221a274e71OnClickEvent event,
                            Emitter<HomeMainSceneState> emit,
                              ) {
                                      var l_reqDetailsClickedId = di<AppBloc>().state.reqDetailsClickedId;
        var l_selectedReqDataObject = di<AppBloc>().state.selectedReqDataObject;
        l_reqDetailsClickedId = (event.item?.id)?.toString() ?? '';
        di<AppBloc>().add(AppReqDetailsClickedIdEvent(l_reqDetailsClickedId));
        l_selectedReqDataObject = AppSelectedReqDataObject.fromJsonValue(event.item);
        di<AppBloc>().add(AppSelectedReqDataObjectEvent(l_selectedReqDataObject));
      di.get<AppRouter>().toNamed('request-page-new', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger2f44df944d2f4607OnLoad(
                            HomeMainSceneTrigger2f44df944d2f4607OnLoadEvent event,
                            Emitter<HomeMainSceneState> emit,
                              ) {
                                      var l_homeReqLoading = pageBloc.state.homeReqLoading;
        l_homeReqLoading = true;
        pageBloc.add(HomeMainHomeReqLoadingEvent(l_homeReqLoading));
      _executeV2f44df944d2f4607OnLoadParallel1(event, emit);
 }
                          FutureOr<void> _onTrigger50179988ece845aeOnClick(
                            HomeMainSceneTrigger50179988ece845aeOnClickEvent event,
                            Emitter<HomeMainSceneState> emit,
                              ) {
                                    di.get<AppRouter>().toNamed('notifications', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger5b3db2cbfb8b4926OnClick(
                            HomeMainSceneTrigger5b3db2cbfb8b4926OnClickEvent event,
                            Emitter<HomeMainSceneState> emit,
                              ) {
                                    di.get<AppRouter>().toNamed('all-request-page', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger8807f274b7784610OnClick(
                            HomeMainSceneTrigger8807f274b7784610OnClickEvent event,
                            Emitter<HomeMainSceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.dialog(componentId: '01A1813CFBB57BA484200BC3F3BE03D7'));
 }
                          FutureOr<void> _onTriggerbdaa8633a11a4a52OnClick(
                            HomeMainSceneTriggerbdaa8633a11a4a52OnClickEvent event,
                            Emitter<HomeMainSceneState> emit,
                              ) {
                                      var l_selectedCategory = di<AppBloc>().state.selectedCategory;
        var l_toast = di<AppBloc>().state.toast;
        l_selectedCategory = AppSelectedCategory.fromJsonValue(event.item);
        di<AppBloc>().add(AppSelectedCategoryEvent(l_selectedCategory));
      if ((qIsSet(di<AppBloc>().state.selectedRoom))) {
      di.get<AppRouter>().toNamed('new-request', data: {"allowBackNavigation":true});
      }
      else {
        l_toast = (di<AppBloc>().state.toast).copyWith(
          status: ("error")?.toString() ?? '',
          msg: ("Plese select room")?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      }
 }
                          FutureOr<void> _onTriggerde203a50b334402bOnClick(
                            HomeMainSceneTriggerde203a50b334402bOnClickEvent event,
                            Emitter<HomeMainSceneState> emit,
                              ) {
                                    di.get<AppRouter>().toNamed('all-request-page', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTriggerde34e4fbc3064780OnLoad(
                            HomeMainSceneTriggerde34e4fbc3064780OnLoadEvent event,
                            Emitter<HomeMainSceneState> emit,
                              ) async {
                                      var l_unreadNoti = pageBloc.state.unreadNoti;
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
        l_unreadNoti = (getInt((qJsonPath((notificationsUnreadcountResult.dataOrNull as dynamic), const <Object>['data', 'data']))?.toString()) ?? 0);
        pageBloc.add(HomeMainUnreadNotiEvent(l_unreadNoti));
      }
      }
 }
                          FutureOr<void> _onTriggerde34e4fbc3064780OnClick(
                            HomeMainSceneTriggerde34e4fbc3064780OnClickEvent event,
                            Emitter<HomeMainSceneState> emit,
                              ) {
                                    di.get<AppRouter>().toNamed('notifications', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger01A182D69F5D7BA9BFF16C373AC8A3EBOnClick(
                            HomeMainSceneTrigger01A182D69F5D7BA9BFF16C373AC8A3EBOnClickEvent event,
                            Emitter<HomeMainSceneState> emit,
                              ) {
                                      var l_selectedService = di<AppBloc>().state.selectedService;
        l_selectedService = "security";
        di<AppBloc>().add(AppSelectedServiceEvent(l_selectedService));
      di.get<AppRouter>().toNamed('new-request', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger01A182D7335C7810B0174DAF2E043BF6OnClick(
                            HomeMainSceneTrigger01A182D7335C7810B0174DAF2E043BF6OnClickEvent event,
                            Emitter<HomeMainSceneState> emit,
                              ) {
                                      var l_selectedService = di<AppBloc>().state.selectedService;
        l_selectedService = "housekeeping";
        di<AppBloc>().add(AppSelectedServiceEvent(l_selectedService));
      di.get<AppRouter>().toNamed('new-request', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger01A182D7F2277FF38DFB094BFF730FCEOnClick(
                            HomeMainSceneTrigger01A182D7F2277FF38DFB094BFF730FCEOnClickEvent event,
                            Emitter<HomeMainSceneState> emit,
                              ) {
                                      var l_selectedService = di<AppBloc>().state.selectedService;
        l_selectedService = "driver";
        di<AppBloc>().add(AppSelectedServiceEvent(l_selectedService));
      di.get<AppRouter>().toNamed('new-request', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger01A182D8909D73B2A33B9A23B4F139ACOnClick(
                            HomeMainSceneTrigger01A182D8909D73B2A33B9A23B4F139ACOnClickEvent event,
                            Emitter<HomeMainSceneState> emit,
                              ) {
                                      var l_selectedService = di<AppBloc>().state.selectedService;
        l_selectedService = "laundary";
        di<AppBloc>().add(AppSelectedServiceEvent(l_selectedService));
      di.get<AppRouter>().toNamed('new-request', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger01A182D978D576939ACD90FE33CE790AOnClick(
                            HomeMainSceneTrigger01A182D978D576939ACD90FE33CE790AOnClickEvent event,
                            Emitter<HomeMainSceneState> emit,
                              ) {
                                      var l_selectedService = di<AppBloc>().state.selectedService;
        l_selectedService = "maintainenace";
        di<AppBloc>().add(AppSelectedServiceEvent(l_selectedService));
      di.get<AppRouter>().toNamed('new-request', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger01A186A2313172B5A509A8A99CBEAB38OnLoad(
                            HomeMainSceneTrigger01A186A2313172B5A509A8A99CBEAB38OnLoadEvent event,
                            Emitter<HomeMainSceneState> emit,
                              ) async {
                                      var l_roomList = di<AppBloc>().state.roomList;
        var l_selectedRoom = di<AppBloc>().state.selectedRoom;
  dynamic adminRoomsResult;
        adminRoomsResult = await AdminRoomsUseCase(repository: AdminRoomsRepositoryImpl()).call(
          {
          "q": "",
          "is_active": "",
          "page": 1,
          "per_page": 20
        },
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.loginData?.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/rooms",
        );
      if ((((adminRoomsResult?.statusCode ?? qJsonPath((adminRoomsResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((adminRoomsResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_roomList = AppRoomList.listFromJsonValue(qJsonPath((adminRoomsResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppRoomListEvent(l_roomList));
        l_selectedRoom = AppSelectedRoom.fromJsonValue(qJsonPath((adminRoomsResult.dataOrNull as dynamic), const <Object>['data', 'data', 0]));
        di<AppBloc>().add(AppSelectedRoomEvent(l_selectedRoom));
      }
      }
 }
                          FutureOr<void> _onTrigger01A18728762275DD8E7EF11C8BF303FFOnLoad(
                            HomeMainSceneTrigger01A18728762275DD8E7EF11C8BF303FFOnLoadEvent event,
                            Emitter<HomeMainSceneState> emit,
                              ) {
                               }

                                Future<void> _executeV2f44df944d2f4607OnLoadParallel1(HomeMainSceneTrigger2f44df944d2f4607OnLoadEvent event, Emitter<HomeMainSceneState> emit) async {
        var l_roomList = di<AppBloc>().state.roomList;
        var l_selectedRoom = di<AppBloc>().state.selectedRoom;
        var l_toast = di<AppBloc>().state.toast;
        var l_myRequestList = di<AppBloc>().state.myRequestList;
        var l_homeReqLoading = pageBloc.state.homeReqLoading;
        var l_categoryList = di<AppBloc>().state.categoryList;
  dynamic adminRoomsResult;
  dynamic serviceRequestsResult;
  dynamic directoryCategoriesResult;
  dynamic meDevicesResult;
      Future(() async {
        adminRoomsResult = await AdminRoomsUseCase(repository: AdminRoomsRepositoryImpl()).call(
        {},
        headers: {
        "Authorization": "Bearer ${di<AppBloc>().state.token}",
        "Cache-Control": "no-cache",
        "User-Agent": "KuickStudio/1.0",
        "Accept": "*/*",
        "Accept-Encoding": "gzip, deflate, br",
        "Connection": "keep-alive"
        },
        dynamicUrl: "${di<AppBloc>().state.baseUrl}/directory/rooms",
        );
        if ((((adminRoomsResult?.statusCode ?? qJsonPath((adminRoomsResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
        if (((qJsonPath((adminRoomsResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        if ((qIsSet(qJsonPath((adminRoomsResult.dataOrNull as dynamic), const <Object>['data'])))) {
        l_roomList = AppRoomList.listFromJsonValue(qJsonPath((adminRoomsResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppRoomListEvent(l_roomList));
        if ((qIsUnset(l_selectedRoom))) {
        l_selectedRoom = AppSelectedRoom.fromJsonValue(qJsonPath((adminRoomsResult.dataOrNull as dynamic), const <Object>['data', 'data', 0]));
        di<AppBloc>().add(AppSelectedRoomEvent(l_selectedRoom));
        }
        }
        else {
        l_toast = (di<AppBloc>().state.toast).copyWith(
        msg: (qJsonPath((adminRoomsResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
        status: (qJsonPath((adminRoomsResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
        emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
        }
        }
        }
        else {
        l_toast = ((di<AppBloc>().state.toast).copyWith(
        msg: (qJsonPath((adminRoomsResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
        status: (qJsonPath((adminRoomsResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        )).copyWith(
        msg: (qJsonPath((adminRoomsResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
        status: (qJsonPath((adminRoomsResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
        emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
        }
      });
      Future(() async {
        serviceRequestsResult = await ServiceRequestsUseCase(repository: ServiceRequestsRepositoryImpl()).call(
        {
        "status": "pending",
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
        dynamicUrl: "${di<AppBloc>().state.baseUrl}/service/requests",
        );
        if ((((serviceRequestsResult?.statusCode ?? qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
        if (((qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_myRequestList = AppMyRequestList.listFromJsonValue(qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppMyRequestListEvent(l_myRequestList));
        l_homeReqLoading = false;
        pageBloc.add(HomeMainHomeReqLoadingEvent(l_homeReqLoading));
        }
        }
      });
      Future(() async {
        directoryCategoriesResult = await DirectoryCategoriesUseCase(repository: DirectoryCategoriesRepositoryImpl()).call(
        {},
        headers: {
        "Authorization": "Bearer ${di<AppBloc>().state.token}",
        "Cache-Control": "no-cache",
        "User-Agent": "KuickStudio/1.0",
        "Accept": "*/*",
        "Accept-Encoding": "gzip, deflate, br",
        "Connection": "keep-alive"
        },
        dynamicUrl: "${di<AppBloc>().state.baseUrl}/directory/categories",
        );
        if ((((directoryCategoriesResult?.statusCode ?? qJsonPath((directoryCategoriesResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
        if (((qJsonPath((directoryCategoriesResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_categoryList = AppCategoryList.listFromJsonValue(qJsonPath((directoryCategoriesResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppCategoryListEvent(l_categoryList));
        }
        }
      });
      Future(() async {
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
        "app": "user"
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
        dynamicUrl: "${di<AppBloc>().state.baseUrl}/me/devices",
        );
        if ((((meDevicesResult?.statusCode ?? qJsonPath((meDevicesResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
        }
        } else {
        }
      });
  }

                                  }

