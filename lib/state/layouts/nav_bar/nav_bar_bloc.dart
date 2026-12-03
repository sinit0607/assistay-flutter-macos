import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'nav_bar_event.dart';
part 'nav_bar_state.dart';

class NavBarBloc extends Bloc<NavBarEvent,
  NavBarState>
  with ClosedBlocGuard<NavBarEvent, NavBarState> {

      NavBarBloc() : super(NavBarState.initial()) {
      
          on<NavBarCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        NavBarCurrentSceneEvent event,
                        Emitter<NavBarState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

