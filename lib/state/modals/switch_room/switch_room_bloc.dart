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

part 'switch_room_event.dart';
part 'switch_room_state.dart';

class SwitchRoomBloc extends Bloc<SwitchRoomEvent,
  SwitchRoomState>
  with ClosedBlocGuard<SwitchRoomEvent, SwitchRoomState> {

      SwitchRoomBloc() : super(SwitchRoomState.initial()) {
      
          on<SwitchRoomCurrentSceneEvent>(_onCurrentScene);
            on<SwitchRoomTrigger01A182E3056975B2A375C191BD3E7366OnLoadEvent>(_onTrigger01A182E3056975B2A375C191BD3E7366OnLoad);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(SwitchRoomTrigger01A182E3056975B2A375C191BD3E7366OnLoadEvent());
                }



                      FutureOr<void> _onCurrentScene(
                        SwitchRoomCurrentSceneEvent event,
                        Emitter<SwitchRoomState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }

                          FutureOr<void> _onTrigger01A182E3056975B2A375C191BD3E7366OnLoad(
                            SwitchRoomTrigger01A182E3056975B2A375C191BD3E7366OnLoadEvent event,
                            Emitter<SwitchRoomState> emit,
                              ) async {
                                      var l_roomList = di<AppBloc>().state.roomList;
  dynamic adminRoomsResult;
        adminRoomsResult = await AdminRoomsUseCase(repository: AdminRoomsRepositoryImpl()).call(
          {
          "q": "",
          "is_active": "",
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
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/rooms",
        );
      if ((((adminRoomsResult?.statusCode ?? qJsonPath((adminRoomsResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((adminRoomsResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_roomList = AppRoomList.listFromJsonValue(qJsonPath((adminRoomsResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppRoomListEvent(l_roomList));
      }
      }
 }


                                  }

