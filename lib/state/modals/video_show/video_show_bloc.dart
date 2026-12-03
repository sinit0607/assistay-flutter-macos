import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'video_show_event.dart';
part 'video_show_state.dart';

class VideoShowBloc extends Bloc<VideoShowEvent,
  VideoShowState>
  with ClosedBlocGuard<VideoShowEvent, VideoShowState> {

      VideoShowBloc() : super(VideoShowState.initial()) {
      
          on<VideoShowCurrentSceneEvent>(_onCurrentScene);
          on<VideoShowUrlEvent>(_onUrl);
          on<VideoShowVideoFileNameEvent>(_onVideoFileName);
                }



                      FutureOr<void> _onCurrentScene(
                        VideoShowCurrentSceneEvent event,
                        Emitter<VideoShowState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onUrl(
                        VideoShowUrlEvent event,
                        Emitter<VideoShowState> emit,
                          ) {
                          emit(state.copyWith(url: event.value));
                          }
                      FutureOr<void> _onVideoFileName(
                        VideoShowVideoFileNameEvent event,
                        Emitter<VideoShowState> emit,
                          ) {
                          emit(state.copyWith(videoFileName: event.value));
                          }



                                  }

