import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:qlib/qlib.dart';

part 'audio_play_scene_event.dart';
part 'audio_play_scene_state.dart';

class AudioPlaySceneBloc extends Bloc<AudioPlaySceneEvent,
  AudioPlaySceneState>
  with ClosedBlocGuard<AudioPlaySceneEvent, AudioPlaySceneState>,
    QEffectEmitter<AudioPlaySceneEvent, AudioPlaySceneState> {

      AudioPlaySceneBloc() : super(AudioPlaySceneState.initial()) {
      
            on<AudioPlaySceneTrigger3df90d6dd38e4321OnClickEvent>(_onTrigger3df90d6dd38e4321OnClick);
            on<AudioPlaySceneTriggerb3d403800b294212OnClickEvent>(_onTriggerb3d403800b294212OnClick);
            on<AudioPlaySceneTriggerf33141064bda49fbOnClickEvent>(_onTriggerf33141064bda49fbOnClick);
            on<AudioPlaySceneTriggerfa65c9e2858b40d3OnLoadEvent>(_onTriggerfa65c9e2858b40d3OnLoad);
            on<AudioPlaySceneTrigger01A1E34EA629752298FE6C8E592A60AEOnClickEvent>(_onTrigger01A1E34EA629752298FE6C8E592A60AEOnClick);
            on<AudioPlaySceneTrigger01A1E4DE06BE73FFA0CB06E9A4BAB0C4OnClickEvent>(_onTrigger01A1E4DE06BE73FFA0CB06E9A4BAB0C4OnClick);
            on<AudioPlaySceneTrigger01A20D6FA52670498C352A7828617731OnClickEvent>(_onTrigger01A20D6FA52670498C352A7828617731OnClick);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(AudioPlaySceneTriggerfa65c9e2858b40d3OnLoadEvent());
                }




                          FutureOr<void> _onTrigger3df90d6dd38e4321OnClick(
                            AudioPlaySceneTrigger3df90d6dd38e4321OnClickEvent event,
                            Emitter<AudioPlaySceneState> emit,
                              ) async {
                                      var l_playPauseStatus = di<AppBloc>().state.playPauseStatus;
      await QAudioController.shared.perform(
        action: "Stop",
        id: "audio_id",
      );
        l_playPauseStatus = "play";
        di<AppBloc>().add(AppPlayPauseStatusEvent(l_playPauseStatus));
 }
                          FutureOr<void> _onTriggerb3d403800b294212OnClick(
                            AudioPlaySceneTriggerb3d403800b294212OnClickEvent event,
                            Emitter<AudioPlaySceneState> emit,
                              ) {
                                      var l_playPauseStatus = di<AppBloc>().state.playPauseStatus;
        l_playPauseStatus = "pause";
        di<AppBloc>().add(AppPlayPauseStatusEvent(l_playPauseStatus));
      emitEffect(const UiEffect.dismissModal());
 }
                          FutureOr<void> _onTriggerf33141064bda49fbOnClick(
                            AudioPlaySceneTriggerf33141064bda49fbOnClickEvent event,
                            Emitter<AudioPlaySceneState> emit,
                              ) async {
                                      var l_playPauseStatus = di<AppBloc>().state.playPauseStatus;
      await QAudioController.shared.perform(
        action: "Start",
        id: "audio_id",
        url: "url",
      );
        l_playPauseStatus = "pause";
        di<AppBloc>().add(AppPlayPauseStatusEvent(l_playPauseStatus));
 }
                          FutureOr<void> _onTriggerfa65c9e2858b40d3OnLoad(
                            AudioPlaySceneTriggerfa65c9e2858b40d3OnLoadEvent event,
                            Emitter<AudioPlaySceneState> emit,
                              ) {
                                      var l_playPauseStatus = di<AppBloc>().state.playPauseStatus;
        l_playPauseStatus = "play";
        di<AppBloc>().add(AppPlayPauseStatusEvent(l_playPauseStatus));
 }
                          FutureOr<void> _onTrigger01A1E34EA629752298FE6C8E592A60AEOnClick(
                            AudioPlaySceneTrigger01A1E34EA629752298FE6C8E592A60AEOnClickEvent event,
                            Emitter<AudioPlaySceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.dismissModal());
 }
                          FutureOr<void> _onTrigger01A1E4DE06BE73FFA0CB06E9A4BAB0C4OnClick(
                            AudioPlaySceneTrigger01A1E4DE06BE73FFA0CB06E9A4BAB0C4OnClickEvent event,
                            Emitter<AudioPlaySceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.dismissModal());
 }
                          FutureOr<void> _onTrigger01A20D6FA52670498C352A7828617731OnClick(
                            AudioPlaySceneTrigger01A20D6FA52670498C352A7828617731OnClickEvent event,
                            Emitter<AudioPlaySceneState> emit,
                              ) {
                               }


                                  }

