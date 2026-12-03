import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'proof_card_video_event.dart';
part 'proof_card_video_state.dart';

class ProofCardVideoBloc extends Bloc<ProofCardVideoEvent,
  ProofCardVideoState>
  with ClosedBlocGuard<ProofCardVideoEvent, ProofCardVideoState> {

      ProofCardVideoBloc() : super(ProofCardVideoState.initial()) {
      
          on<ProofCardVideoCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        ProofCardVideoCurrentSceneEvent event,
                        Emitter<ProofCardVideoState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

