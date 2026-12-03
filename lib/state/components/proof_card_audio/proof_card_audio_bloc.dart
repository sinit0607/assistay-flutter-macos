import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'proof_card_audio_event.dart';
part 'proof_card_audio_state.dart';

class ProofCardAudioBloc extends Bloc<ProofCardAudioEvent,
  ProofCardAudioState>
  with ClosedBlocGuard<ProofCardAudioEvent, ProofCardAudioState> {

      ProofCardAudioBloc() : super(ProofCardAudioState.initial()) {
      
          on<ProofCardAudioCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        ProofCardAudioCurrentSceneEvent event,
                        Emitter<ProofCardAudioState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

