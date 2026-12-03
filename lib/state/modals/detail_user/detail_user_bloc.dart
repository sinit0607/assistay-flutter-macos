import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'detail_user_event.dart';
part 'detail_user_state.dart';

class DetailUserBloc extends Bloc<DetailUserEvent,
  DetailUserState>
  with ClosedBlocGuard<DetailUserEvent, DetailUserState> {

      DetailUserBloc() : super(DetailUserState.initial()) {
      
          on<DetailUserCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        DetailUserCurrentSceneEvent event,
                        Emitter<DetailUserState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

