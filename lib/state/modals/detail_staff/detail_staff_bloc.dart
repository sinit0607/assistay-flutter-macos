import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'detail_staff_event.dart';
part 'detail_staff_state.dart';

class DetailStaffBloc extends Bloc<DetailStaffEvent,
  DetailStaffState>
  with ClosedBlocGuard<DetailStaffEvent, DetailStaffState> {

      DetailStaffBloc() : super(DetailStaffState.initial()) {
      
          on<DetailStaffCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        DetailStaffCurrentSceneEvent event,
                        Emitter<DetailStaffState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

