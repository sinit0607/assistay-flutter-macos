import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:qlib/qlib.dart';

part 'audio_play_event.dart';
part 'audio_play_state.dart';

class AudioPlayBloc extends Bloc<AudioPlayEvent,
  AudioPlayState>
  with ClosedBlocGuard<AudioPlayEvent, AudioPlayState>,
    QEffectEmitter<AudioPlayEvent, AudioPlayState> {

      AudioPlayBloc() : super(AudioPlayState.initial()) {
      
          on<AudioPlayCurrentSceneEvent>(_onCurrentScene);
          on<AudioPlayUrlEvent>(_onUrl);
          on<AudioPlayAudioFileNameEvent>(_onAudioFileName);
            on<AudioPlayTrigger01A1E34EA629752298FE6C8E592A60AEOnClickEvent>(_onTrigger01A1E34EA629752298FE6C8E592A60AEOnClick);
            on<AudioPlayTrigger01A1E4DE06BE73FFA0CB06E9A4BAB0C4OnClickEvent>(_onTrigger01A1E4DE06BE73FFA0CB06E9A4BAB0C4OnClick);
            on<AudioPlayTrigger01A20D6FA52670498C352A7828617731OnClickEvent>(_onTrigger01A20D6FA52670498C352A7828617731OnClick);
                }



                      FutureOr<void> _onCurrentScene(
                        AudioPlayCurrentSceneEvent event,
                        Emitter<AudioPlayState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onUrl(
                        AudioPlayUrlEvent event,
                        Emitter<AudioPlayState> emit,
                          ) {
                          emit(state.copyWith(url: event.value));
                          }
                      FutureOr<void> _onAudioFileName(
                        AudioPlayAudioFileNameEvent event,
                        Emitter<AudioPlayState> emit,
                          ) {
                          emit(state.copyWith(audioFileName: event.value));
                          }

                          FutureOr<void> _onTrigger01A1E34EA629752298FE6C8E592A60AEOnClick(
                            AudioPlayTrigger01A1E34EA629752298FE6C8E592A60AEOnClickEvent event,
                            Emitter<AudioPlayState> emit,
                              ) {
                                    emitEffect(const UiEffect.dismissModal());
 }
                          FutureOr<void> _onTrigger01A1E4DE06BE73FFA0CB06E9A4BAB0C4OnClick(
                            AudioPlayTrigger01A1E4DE06BE73FFA0CB06E9A4BAB0C4OnClickEvent event,
                            Emitter<AudioPlayState> emit,
                              ) {
                                    emitEffect(const UiEffect.dismissModal());
 }
                          FutureOr<void> _onTrigger01A20D6FA52670498C352A7828617731OnClick(
                            AudioPlayTrigger01A20D6FA52670498C352A7828617731OnClickEvent event,
                            Emitter<AudioPlayState> emit,
                              ) {
                               }


                                  }

