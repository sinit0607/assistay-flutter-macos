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

part 'home_main_event.dart';
part 'home_main_state.dart';

class HomeMainBloc extends Bloc<HomeMainEvent,
  HomeMainState>
  with ClosedBlocGuard<HomeMainEvent, HomeMainState> {

      HomeMainBloc() : super(HomeMainState.initial()) {
      
          on<HomeMainCurrentSceneEvent>(_onCurrentScene);
          on<HomeMainUnreadNotiEvent>(_onUnreadNoti);
          on<HomeMainHomeReqLoadingEvent>(_onHomeReqLoading);
            on<HomeMainTrigger01A182D69F5D7BA9BFF16C373AC8A3EBOnClickEvent>(_onTrigger01A182D69F5D7BA9BFF16C373AC8A3EBOnClick);
            on<HomeMainTrigger01A182D7335C7810B0174DAF2E043BF6OnClickEvent>(_onTrigger01A182D7335C7810B0174DAF2E043BF6OnClick);
            on<HomeMainTrigger01A182D7F2277FF38DFB094BFF730FCEOnClickEvent>(_onTrigger01A182D7F2277FF38DFB094BFF730FCEOnClick);
            on<HomeMainTrigger01A182D8909D73B2A33B9A23B4F139ACOnClickEvent>(_onTrigger01A182D8909D73B2A33B9A23B4F139ACOnClick);
            on<HomeMainTrigger01A182D978D576939ACD90FE33CE790AOnClickEvent>(_onTrigger01A182D978D576939ACD90FE33CE790AOnClick);
            on<HomeMainTrigger01A186A2313172B5A509A8A99CBEAB38OnLoadEvent>(_onTrigger01A186A2313172B5A509A8A99CBEAB38OnLoad);
            on<HomeMainTrigger01A18728762275DD8E7EF11C8BF303FFOnLoadEvent>(_onTrigger01A18728762275DD8E7EF11C8BF303FFOnLoad);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(HomeMainTrigger01A186A2313172B5A509A8A99CBEAB38OnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(HomeMainTrigger01A18728762275DD8E7EF11C8BF303FFOnLoadEvent());
                }



                      FutureOr<void> _onCurrentScene(
                        HomeMainCurrentSceneEvent event,
                        Emitter<HomeMainState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onUnreadNoti(
                        HomeMainUnreadNotiEvent event,
                        Emitter<HomeMainState> emit,
                          ) {
                          emit(state.copyWith(unreadNoti: event.value));
                          }
                      FutureOr<void> _onHomeReqLoading(
                        HomeMainHomeReqLoadingEvent event,
                        Emitter<HomeMainState> emit,
                          ) {
                          emit(state.copyWith(homeReqLoading: event.value));
                          }

                          FutureOr<void> _onTrigger01A182D69F5D7BA9BFF16C373AC8A3EBOnClick(
                            HomeMainTrigger01A182D69F5D7BA9BFF16C373AC8A3EBOnClickEvent event,
                            Emitter<HomeMainState> emit,
                              ) {
                                      var l_selectedService = di<AppBloc>().state.selectedService;
        l_selectedService = "security";
        di<AppBloc>().add(AppSelectedServiceEvent(l_selectedService));
      di.get<AppRouter>().toNamed('new-request', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger01A182D7335C7810B0174DAF2E043BF6OnClick(
                            HomeMainTrigger01A182D7335C7810B0174DAF2E043BF6OnClickEvent event,
                            Emitter<HomeMainState> emit,
                              ) {
                                      var l_selectedService = di<AppBloc>().state.selectedService;
        l_selectedService = "housekeeping";
        di<AppBloc>().add(AppSelectedServiceEvent(l_selectedService));
      di.get<AppRouter>().toNamed('new-request', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger01A182D7F2277FF38DFB094BFF730FCEOnClick(
                            HomeMainTrigger01A182D7F2277FF38DFB094BFF730FCEOnClickEvent event,
                            Emitter<HomeMainState> emit,
                              ) {
                                      var l_selectedService = di<AppBloc>().state.selectedService;
        l_selectedService = "driver";
        di<AppBloc>().add(AppSelectedServiceEvent(l_selectedService));
      di.get<AppRouter>().toNamed('new-request', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger01A182D8909D73B2A33B9A23B4F139ACOnClick(
                            HomeMainTrigger01A182D8909D73B2A33B9A23B4F139ACOnClickEvent event,
                            Emitter<HomeMainState> emit,
                              ) {
                                      var l_selectedService = di<AppBloc>().state.selectedService;
        l_selectedService = "laundary";
        di<AppBloc>().add(AppSelectedServiceEvent(l_selectedService));
      di.get<AppRouter>().toNamed('new-request', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger01A182D978D576939ACD90FE33CE790AOnClick(
                            HomeMainTrigger01A182D978D576939ACD90FE33CE790AOnClickEvent event,
                            Emitter<HomeMainState> emit,
                              ) {
                                      var l_selectedService = di<AppBloc>().state.selectedService;
        l_selectedService = "maintainenace";
        di<AppBloc>().add(AppSelectedServiceEvent(l_selectedService));
      di.get<AppRouter>().toNamed('new-request', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger01A186A2313172B5A509A8A99CBEAB38OnLoad(
                            HomeMainTrigger01A186A2313172B5A509A8A99CBEAB38OnLoadEvent event,
                            Emitter<HomeMainState> emit,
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
                            HomeMainTrigger01A18728762275DD8E7EF11C8BF303FFOnLoadEvent event,
                            Emitter<HomeMainState> emit,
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
