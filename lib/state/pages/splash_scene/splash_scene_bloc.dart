import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';

part 'splash_scene_event.dart';
part 'splash_scene_state.dart';

class SplashSceneBloc extends Bloc<SplashSceneEvent,
  SplashSceneState>
  with ClosedBlocGuard<SplashSceneEvent, SplashSceneState> {

      SplashSceneBloc() : super(SplashSceneState.initial()) {
      
            on<SplashSceneTrigger029ca211d2d54f57OnLoadEvent>(_onTrigger029ca211d2d54f57OnLoad);
            on<SplashSceneTrigger01A1D50D723E74268CF597218806EE25OnLoadEvent>(_onTrigger01A1D50D723E74268CF597218806EE25OnLoad);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(SplashSceneTrigger029ca211d2d54f57OnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(SplashSceneTrigger01A1D50D723E74268CF597218806EE25OnLoadEvent());
                }




                          FutureOr<void> _onTrigger029ca211d2d54f57OnLoad(
                            SplashSceneTrigger029ca211d2d54f57OnLoadEvent event,
                            Emitter<SplashSceneState> emit,
                              ) async {
                                    // 2500ms
      await Future.delayed(const Duration(milliseconds: 2500));
      di.get<AppRouter>().toNamed('log-in', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger01A1D50D723E74268CF597218806EE25OnLoad(
                            SplashSceneTrigger01A1D50D723E74268CF597218806EE25OnLoadEvent event,
                            Emitter<SplashSceneState> emit,
                              ) {
                               }


                                  }

