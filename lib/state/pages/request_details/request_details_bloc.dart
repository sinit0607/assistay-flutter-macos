import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/requests_id_get_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/requests_id_get_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';

part 'request_details_event.dart';
part 'request_details_state.dart';

class RequestDetailsBloc extends Bloc<RequestDetailsEvent,
  RequestDetailsState>
  with ClosedBlocGuard<RequestDetailsEvent, RequestDetailsState> {

      RequestDetailsBloc() : super(RequestDetailsState.initial()) {
      
          on<RequestDetailsCurrentSceneEvent>(_onCurrentScene);
          on<RequestDetailsMarkBtnEvent>(_onMarkBtn);
                }



                      FutureOr<void> _onCurrentScene(
                        RequestDetailsCurrentSceneEvent event,
                        Emitter<RequestDetailsState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onMarkBtn(
                        RequestDetailsMarkBtnEvent event,
                        Emitter<RequestDetailsState> emit,
                          ) {
                          emit(state.copyWith(markBtn: event.value));
                          }



                                  }

