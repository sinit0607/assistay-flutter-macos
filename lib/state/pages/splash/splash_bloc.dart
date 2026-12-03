import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'splash_event.dart';
part 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent,
  SplashState>
  with ClosedBlocGuard<SplashEvent, SplashState> {

      SplashBloc() : super(SplashState.initial()) {
      
          on<SplashCurrentSceneEvent>(_onCurrentScene);
            on<SplashTrigger01A1D50D723E74268CF597218806EE25OnLoadEvent>(_onTrigger01A1D50D723E74268CF597218806EE25OnLoad);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(SplashTrigger01A1D50D723E74268CF597218806EE25OnLoadEvent());
                }



                      FutureOr<void> _onCurrentScene(
                        SplashCurrentSceneEvent event,
                        Emitter<SplashState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }

                          FutureOr<void> _onTrigger01A1D50D723E74268CF597218806EE25OnLoad(
                            SplashTrigger01A1D50D723E74268CF597218806EE25OnLoadEvent event,
                            Emitter<SplashState> emit,
                              ) {
                               }


                                  }

