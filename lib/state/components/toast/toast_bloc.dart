import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'toast_event.dart';
part 'toast_state.dart';

class ToastBloc extends Bloc<ToastEvent,
  ToastState>
  with ClosedBlocGuard<ToastEvent, ToastState> {

      ToastBloc() : super(ToastState.initial()) {
      
          on<ToastCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        ToastCurrentSceneEvent event,
                        Emitter<ToastState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

