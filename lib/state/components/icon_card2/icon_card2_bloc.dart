import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'icon_card2_event.dart';
part 'icon_card2_state.dart';

class IconCard2Bloc extends Bloc<IconCard2Event,
  IconCard2State>
  with ClosedBlocGuard<IconCard2Event, IconCard2State> {

      IconCard2Bloc() : super(IconCard2State.initial()) {
      
          on<IconCard2CurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        IconCard2CurrentSceneEvent event,
                        Emitter<IconCard2State> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

