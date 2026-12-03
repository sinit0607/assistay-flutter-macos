import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'staff_request_event.dart';
part 'staff_request_state.dart';

class StaffRequestBloc extends Bloc<StaffRequestEvent,
  StaffRequestState>
  with ClosedBlocGuard<StaffRequestEvent, StaffRequestState> {

      StaffRequestBloc() : super(StaffRequestState.initial()) {
      
          on<StaffRequestCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        StaffRequestCurrentSceneEvent event,
                        Emitter<StaffRequestState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

