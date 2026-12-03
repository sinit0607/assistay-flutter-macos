import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'room_selection_dropdown_event.dart';
part 'room_selection_dropdown_state.dart';

class RoomSelectionDropdownBloc extends Bloc<RoomSelectionDropdownEvent,
  RoomSelectionDropdownState>
  with ClosedBlocGuard<RoomSelectionDropdownEvent, RoomSelectionDropdownState> {

      RoomSelectionDropdownBloc() : super(RoomSelectionDropdownState.initial()) {
      
          on<RoomSelectionDropdownCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        RoomSelectionDropdownCurrentSceneEvent event,
                        Emitter<RoomSelectionDropdownState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

