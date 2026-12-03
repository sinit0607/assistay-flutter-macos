import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'staff_cancelled_and_status_update_event.dart';
part 'staff_cancelled_and_status_update_state.dart';

class StaffCancelledAndStatusUpdateBloc extends Bloc<StaffCancelledAndStatusUpdateEvent,
  StaffCancelledAndStatusUpdateState>
  with ClosedBlocGuard<StaffCancelledAndStatusUpdateEvent, StaffCancelledAndStatusUpdateState> {

      StaffCancelledAndStatusUpdateBloc() : super(StaffCancelledAndStatusUpdateState.initial()) {
      
          on<StaffCancelledAndStatusUpdateCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        StaffCancelledAndStatusUpdateCurrentSceneEvent event,
                        Emitter<StaffCancelledAndStatusUpdateState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

