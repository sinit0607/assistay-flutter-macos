import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:app_router/app_router.dart';

part 'all_requests_scene_event.dart';
part 'all_requests_scene_state.dart';

class AllRequestsSceneBloc extends Bloc<AllRequestsSceneEvent,
  AllRequestsSceneState>
  with ClosedBlocGuard<AllRequestsSceneEvent, AllRequestsSceneState>,
    QEffectEmitter<AllRequestsSceneEvent, AllRequestsSceneState> {

      AllRequestsSceneBloc() : super(AllRequestsSceneState.initial()) {
      
            on<AllRequestsSceneTrigger1a1ec5c35ba141cdOnClickEvent>(_onTrigger1a1ec5c35ba141cdOnClick);
            on<AllRequestsSceneTrigger78a74153e8ab4ff2OnClickEvent>(_onTrigger78a74153e8ab4ff2OnClick);
            on<AllRequestsSceneTriggerff306d2c5bce4cf8OnClickEvent>(_onTriggerff306d2c5bce4cf8OnClick);
            on<AllRequestsSceneTrigger01A187FBC06F7E8AAE8C2F30EF1322B3OnClickEvent>(_onTrigger01A187FBC06F7E8AAE8C2F30EF1322B3OnClick);
                }




                          FutureOr<void> _onTrigger1a1ec5c35ba141cdOnClick(
                            AllRequestsSceneTrigger1a1ec5c35ba141cdOnClickEvent event,
                            Emitter<AllRequestsSceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.dismissModal());
 }
                          FutureOr<void> _onTrigger78a74153e8ab4ff2OnClick(
                            AllRequestsSceneTrigger78a74153e8ab4ff2OnClickEvent event,
                            Emitter<AllRequestsSceneState> emit,
                              ) {
                               }
                          FutureOr<void> _onTriggerff306d2c5bce4cf8OnClick(
                            AllRequestsSceneTriggerff306d2c5bce4cf8OnClickEvent event,
                            Emitter<AllRequestsSceneState> emit,
                              ) {
                                      var l_reqDetailsClickedId = di<AppBloc>().state.reqDetailsClickedId;
        l_reqDetailsClickedId = (event.item?.id)?.toString() ?? '';
        di<AppBloc>().add(AppReqDetailsClickedIdEvent(l_reqDetailsClickedId));
      emitEffect(const UiEffect.dialog(componentId: '01A190D418AF7470B7D7FD249C844A35'));
      emitEffect(const UiEffect.dismissModal());
 }
                          FutureOr<void> _onTrigger01A187FBC06F7E8AAE8C2F30EF1322B3OnClick(
                            AllRequestsSceneTrigger01A187FBC06F7E8AAE8C2F30EF1322B3OnClickEvent event,
                            Emitter<AllRequestsSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }


                                  }

