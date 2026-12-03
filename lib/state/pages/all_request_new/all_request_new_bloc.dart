import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'all_request_new_event.dart';
part 'all_request_new_state.dart';

class AllRequestNewBloc extends Bloc<AllRequestNewEvent,
  AllRequestNewState>
  with ClosedBlocGuard<AllRequestNewEvent, AllRequestNewState> {

      AllRequestNewBloc() : super(AllRequestNewState.initial()) {
      
          on<AllRequestNewCurrentSceneEvent>(_onCurrentScene);
            on<AllRequestNewTrigger01A1E901456577C7AD689E5D9AA86C14FormSubmitEvent>(_onTrigger01A1E901456577C7AD689E5D9AA86C14FormSubmit);
                }



                      FutureOr<void> _onCurrentScene(
                        AllRequestNewCurrentSceneEvent event,
                        Emitter<AllRequestNewState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }

                          FutureOr<void> _onTrigger01A1E901456577C7AD689E5D9AA86C14FormSubmit(
                            AllRequestNewTrigger01A1E901456577C7AD689E5D9AA86C14FormSubmitEvent event,
                            Emitter<AllRequestNewState> emit,
                              ) {
                               }


                                  }

