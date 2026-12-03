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
import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:app_router/app_router.dart';

part 'room_list_scene_event.dart';
part 'room_list_scene_state.dart';

class RoomListSceneBloc extends Bloc<RoomListSceneEvent,
  RoomListSceneState>
  with ClosedBlocGuard<RoomListSceneEvent, RoomListSceneState>,
    QEffectEmitter<RoomListSceneEvent, RoomListSceneState> {

      RoomListSceneBloc() : super(RoomListSceneState.initial()) {
      
          on<RoomListSceneFormMetaDataEvent>(_onFormMetaData);
          on<RoomListSceneFormInputDataEvent>(_onFormInputData);
          on<RoomListSceneFormModelEvent>(_onFormModel);
          on<RoomListSceneFormHeaderDataEvent>(_onFormHeaderData);
            on<RoomListSceneTrigger2093fdbdac524fa0OnLoadEvent>(_onTrigger2093fdbdac524fa0OnLoad);
            on<RoomListSceneTrigger405227d70a5f4f7fFormSubmitEvent>(_onTrigger405227d70a5f4f7fFormSubmit);
            on<RoomListSceneTrigger42f403b02f8a474cOnClickEvent>(_onTrigger42f403b02f8a474cOnClick);
            on<RoomListSceneTrigger729106c52d3a4218OnChangeEvent>(_onTrigger729106c52d3a4218OnChange);
            on<RoomListSceneTriggera854d7ae089d4183OnClickEvent>(_onTriggera854d7ae089d4183OnClick);
            on<RoomListSceneTriggerb706f0aa96ed4d68OnClickEvent>(_onTriggerb706f0aa96ed4d68OnClick);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(RoomListSceneTrigger2093fdbdac524fa0OnLoadEvent());
                }



                      FutureOr<void> _onFormMetaData(
                        RoomListSceneFormMetaDataEvent event,
                        Emitter<RoomListSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData: event.value));
                          }
                      FutureOr<void> _onFormInputData(
                        RoomListSceneFormInputDataEvent event,
                        Emitter<RoomListSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData: event.value));
                          }
                      FutureOr<void> _onFormModel(
                        RoomListSceneFormModelEvent event,
                        Emitter<RoomListSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel: event.value));
                          }
                      FutureOr<void> _onFormHeaderData(
                        RoomListSceneFormHeaderDataEvent event,
                        Emitter<RoomListSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData: event.value));
                          }

                          FutureOr<void> _onTrigger2093fdbdac524fa0OnLoad(
                            RoomListSceneTrigger2093fdbdac524fa0OnLoadEvent event,
                            Emitter<RoomListSceneState> emit,
                              ) async {
                                      var l_roomList = di<AppBloc>().state.roomList;
        var l_toast = di<AppBloc>().state.toast;
  dynamic adminRoomsResult;
        adminRoomsResult = await AdminRoomsUseCase(repository: AdminRoomsRepositoryImpl()).call(
          {},
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/${((di<AppBloc>().state.loginData?.user?.role).toString() == ('admin').toString()) ? 'admin' : 'directory'}/rooms",
        );
      if ((((adminRoomsResult?.statusCode ?? qJsonPath((adminRoomsResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((adminRoomsResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_roomList = AppRoomList.listFromJsonValue(qJsonPath((adminRoomsResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppRoomListEvent(l_roomList));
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
                          FutureOr<void> _onTrigger405227d70a5f4f7fFormSubmit(
                            RoomListSceneTrigger405227d70a5f4f7fFormSubmitEvent event,
                            Emitter<RoomListSceneState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger42f403b02f8a474cOnClick(
                            RoomListSceneTrigger42f403b02f8a474cOnClickEvent event,
                            Emitter<RoomListSceneState> emit,
                              ) {
                                    di.get<AppRouter>().toNamed('add-room', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger729106c52d3a4218OnChange(
                            RoomListSceneTrigger729106c52d3a4218OnChangeEvent event,
                            Emitter<RoomListSceneState> emit,
                              ) async {
                                      var l_roomList = di<AppBloc>().state.roomList;
  dynamic adminRoomsResult;
        adminRoomsResult = await AdminRoomsUseCase(repository: AdminRoomsRepositoryImpl()).call(
          {
          "q": state.formInputData?['search'],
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
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/${((di<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) ? 'admin' : ((di<AppBloc>().state.loginData?.user?.role).toString() == ('admin').toString()) ? 'admin' : ''}/rooms",
        );
      if ((((adminRoomsResult?.statusCode ?? qJsonPath((adminRoomsResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
        l_roomList = AppRoomList.listFromJsonValue(qJsonPath((adminRoomsResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppRoomListEvent(l_roomList));
      }
 }
                          FutureOr<void> _onTriggera854d7ae089d4183OnClick(
                            RoomListSceneTriggera854d7ae089d4183OnClickEvent event,
                            Emitter<RoomListSceneState> emit,
                              ) {
                                      var l_selectedRoomForEdit = di<AppBloc>().state.selectedRoomForEdit;
      if (((di<AppBloc>().state.loginData?.user?.role).toString() == ('admin').toString())) {
        l_selectedRoomForEdit = AppSelectedRoomForEdit.fromJsonValue(event.item);
        di<AppBloc>().add(AppSelectedRoomForEditEvent(l_selectedRoomForEdit));
      di.get<AppRouter>().toNamed('edit-room', data: {"allowBackNavigation":true});
      }
 }
                          FutureOr<void> _onTriggerb706f0aa96ed4d68OnClick(
                            RoomListSceneTriggerb706f0aa96ed4d68OnClickEvent event,
                            Emitter<RoomListSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }


                                  }

