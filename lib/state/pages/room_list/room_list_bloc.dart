import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/admin_rooms_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/admin_rooms_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';

part 'room_list_event.dart';
part 'room_list_state.dart';

class RoomListBloc extends Bloc<RoomListEvent,
  RoomListState>
  with ClosedBlocGuard<RoomListEvent, RoomListState> {

      RoomListBloc() : super(RoomListState.initial()) {
      
          on<RoomListCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        RoomListCurrentSceneEvent event,
                        Emitter<RoomListState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

