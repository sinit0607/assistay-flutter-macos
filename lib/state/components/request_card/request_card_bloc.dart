import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'request_card_event.dart';
part 'request_card_state.dart';

class RequestCardBloc extends Bloc<RequestCardEvent,
  RequestCardState>
  with ClosedBlocGuard<RequestCardEvent, RequestCardState> {

      RequestCardBloc() : super(RequestCardState.initial()) {
      
          on<RequestCardCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        RequestCardCurrentSceneEvent event,
                        Emitter<RequestCardState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

