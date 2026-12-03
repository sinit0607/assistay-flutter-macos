import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'inner_nav_event.dart';
part 'inner_nav_state.dart';

class InnerNavBloc extends Bloc<InnerNavEvent,
  InnerNavState>
  with ClosedBlocGuard<InnerNavEvent, InnerNavState> {

      InnerNavBloc() : super(InnerNavState.initial()) {
      
          on<InnerNavCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        InnerNavCurrentSceneEvent event,
                        Emitter<InnerNavState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

