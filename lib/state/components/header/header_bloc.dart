import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'header_event.dart';
part 'header_state.dart';

class HeaderBloc extends Bloc<HeaderEvent,
  HeaderState>
  with ClosedBlocGuard<HeaderEvent, HeaderState> {

      HeaderBloc() : super(HeaderState.initial()) {
      
          on<HeaderCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        HeaderCurrentSceneEvent event,
                        Emitter<HeaderState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

