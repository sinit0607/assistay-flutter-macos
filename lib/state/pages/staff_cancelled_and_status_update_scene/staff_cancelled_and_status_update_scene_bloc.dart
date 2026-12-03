import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';

part 'staff_cancelled_and_status_update_scene_event.dart';
part 'staff_cancelled_and_status_update_scene_state.dart';

class StaffCancelledAndStatusUpdateSceneBloc extends Bloc<StaffCancelledAndStatusUpdateSceneEvent,
  StaffCancelledAndStatusUpdateSceneState>
  with ClosedBlocGuard<StaffCancelledAndStatusUpdateSceneEvent, StaffCancelledAndStatusUpdateSceneState> {

      StaffCancelledAndStatusUpdateSceneBloc() : super(StaffCancelledAndStatusUpdateSceneState.initial()) {
      
            on<StaffCancelledAndStatusUpdateSceneTrigger04f305e3710f4d03OnClickEvent>(_onTrigger04f305e3710f4d03OnClick);
            on<StaffCancelledAndStatusUpdateSceneTrigger7cfad79ab2f044eaOnLoadEvent>(_onTrigger7cfad79ab2f044eaOnLoad);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(StaffCancelledAndStatusUpdateSceneTrigger7cfad79ab2f044eaOnLoadEvent());
                }




                          FutureOr<void> _onTrigger04f305e3710f4d03OnClick(
                            StaffCancelledAndStatusUpdateSceneTrigger04f305e3710f4d03OnClickEvent event,
                            Emitter<StaffCancelledAndStatusUpdateSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger7cfad79ab2f044eaOnLoad(
                            StaffCancelledAndStatusUpdateSceneTrigger7cfad79ab2f044eaOnLoadEvent event,
                            Emitter<StaffCancelledAndStatusUpdateSceneState> emit,
                              ) {
                               }


                                  }

