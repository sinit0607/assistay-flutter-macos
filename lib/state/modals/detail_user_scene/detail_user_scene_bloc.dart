import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';

part 'detail_user_scene_event.dart';
part 'detail_user_scene_state.dart';

class DetailUserSceneBloc extends Bloc<DetailUserSceneEvent,
  DetailUserSceneState>
  with ClosedBlocGuard<DetailUserSceneEvent, DetailUserSceneState> {

      DetailUserSceneBloc() : super(DetailUserSceneState.initial()) {
      
            on<DetailUserSceneTrigger3db274ab3cbe44eeOnClickEvent>(_onTrigger3db274ab3cbe44eeOnClick);
            on<DetailUserSceneTrigger7327580fee0142e9OnLoadEvent>(_onTrigger7327580fee0142e9OnLoad);
            on<DetailUserSceneTriggercc3e899980be497aOnClickEvent>(_onTriggercc3e899980be497aOnClick);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(DetailUserSceneTrigger7327580fee0142e9OnLoadEvent());
                }




                          FutureOr<void> _onTrigger3db274ab3cbe44eeOnClick(
                            DetailUserSceneTrigger3db274ab3cbe44eeOnClickEvent event,
                            Emitter<DetailUserSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger7327580fee0142e9OnLoad(
                            DetailUserSceneTrigger7327580fee0142e9OnLoadEvent event,
                            Emitter<DetailUserSceneState> emit,
                              ) {
                               }
                          FutureOr<void> _onTriggercc3e899980be497aOnClick(
                            DetailUserSceneTriggercc3e899980be497aOnClickEvent event,
                            Emitter<DetailUserSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }


                                  }

