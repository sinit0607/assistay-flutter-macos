import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/admin_rooms_post_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/admin_rooms_post_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';

part 'add_room_event.dart';
part 'add_room_state.dart';

class AddRoomBloc extends Bloc<AddRoomEvent,
  AddRoomState>
  with ClosedBlocGuard<AddRoomEvent, AddRoomState> {

      AddRoomBloc() : super(AddRoomState.initial()) {
      
          on<AddRoomCurrentSceneEvent>(_onCurrentScene);
            on<AddRoomTrigger01A19B723535711C98853421FEFE7EFAFormSubmitEvent>(_onTrigger01A19B723535711C98853421FEFE7EFAFormSubmit);
            on<AddRoomTrigger01A19BA070767B6A92FD2F6F2A177DBDOnClickEvent>(_onTrigger01A19BA070767B6A92FD2F6F2A177DBDOnClick);
            on<AddRoomTrigger01A19BA4BE9874DE9FB9DEBBC54B6EB3FormSubmitEvent>(_onTrigger01A19BA4BE9874DE9FB9DEBBC54B6EB3FormSubmit);
            on<AddRoomTrigger01A19C6D3918752A83D0FE3F0A28F7C0FormSubmitEvent>(_onTrigger01A19C6D3918752A83D0FE3F0A28F7C0FormSubmit);
            on<AddRoomTrigger01A1A04A51AC79E8A1AC3C347AE47A15FormSubmitEvent>(_onTrigger01A1A04A51AC79E8A1AC3C347AE47A15FormSubmit);
                }



                      FutureOr<void> _onCurrentScene(
                        AddRoomCurrentSceneEvent event,
                        Emitter<AddRoomState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }

                          FutureOr<void> _onTrigger01A19B723535711C98853421FEFE7EFAFormSubmit(
                            AddRoomTrigger01A19B723535711C98853421FEFE7EFAFormSubmitEvent event,
                            Emitter<AddRoomState> emit,
                              ) async {
                                dynamic adminRoomsPostResult;
        adminRoomsPostResult = await AdminRoomsPostUseCase(repository: AdminRoomsPostRepositoryImpl()).call(
          {
          "name": "",
          "code": "",
          "floor": "",
          "sort_order": 0
        },
          headers: {
              "Content-Type": "application/json",
              "Authorization": "Bearer {{token}}"
            },
          dynamicUrl: null,
        );
      if (adminRoomsPostResult?.isSuccess == true) {
      } else {
      }
 }
                          FutureOr<void> _onTrigger01A19BA070767B6A92FD2F6F2A177DBDOnClick(
                            AddRoomTrigger01A19BA070767B6A92FD2F6F2A177DBDOnClickEvent event,
                            Emitter<AddRoomState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger01A19BA4BE9874DE9FB9DEBBC54B6EB3FormSubmit(
                            AddRoomTrigger01A19BA4BE9874DE9FB9DEBBC54B6EB3FormSubmitEvent event,
                            Emitter<AddRoomState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger01A19C6D3918752A83D0FE3F0A28F7C0FormSubmit(
                            AddRoomTrigger01A19C6D3918752A83D0FE3F0A28F7C0FormSubmitEvent event,
                            Emitter<AddRoomState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger01A1A04A51AC79E8A1AC3C347AE47A15FormSubmit(
                            AddRoomTrigger01A1A04A51AC79E8A1AC3C347AE47A15FormSubmitEvent event,
                            Emitter<AddRoomState> emit,
                              ) {
                               }


                                  }

