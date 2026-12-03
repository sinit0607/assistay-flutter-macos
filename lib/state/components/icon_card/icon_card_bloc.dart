import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'icon_card_event.dart';
part 'icon_card_state.dart';

class IconCardBloc extends Bloc<IconCardEvent,
  IconCardState>
  with ClosedBlocGuard<IconCardEvent, IconCardState> {

      IconCardBloc() : super(IconCardState.initial()) {
      
          on<IconCardCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        IconCardCurrentSceneEvent event,
                        Emitter<IconCardState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

