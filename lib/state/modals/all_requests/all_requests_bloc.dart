import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';

part 'all_requests_event.dart';
part 'all_requests_state.dart';

class AllRequestsBloc extends Bloc<AllRequestsEvent,
  AllRequestsState>
  with ClosedBlocGuard<AllRequestsEvent, AllRequestsState> {

      AllRequestsBloc() : super(AllRequestsState.initial()) {
      
          on<AllRequestsCurrentSceneEvent>(_onCurrentScene);
            on<AllRequestsTrigger01A187FBC06F7E8AAE8C2F30EF1322B3OnClickEvent>(_onTrigger01A187FBC06F7E8AAE8C2F30EF1322B3OnClick);
                }



                      FutureOr<void> _onCurrentScene(
                        AllRequestsCurrentSceneEvent event,
                        Emitter<AllRequestsState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }

                          FutureOr<void> _onTrigger01A187FBC06F7E8AAE8C2F30EF1322B3OnClick(
                            AllRequestsTrigger01A187FBC06F7E8AAE8C2F30EF1322B3OnClickEvent event,
                            Emitter<AllRequestsState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }


                                  }

