import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:qlib/qlib.dart';

part 'video_show_scene_event.dart';
part 'video_show_scene_state.dart';

class VideoShowSceneBloc extends Bloc<VideoShowSceneEvent,
  VideoShowSceneState>
  with ClosedBlocGuard<VideoShowSceneEvent, VideoShowSceneState>,
    QEffectEmitter<VideoShowSceneEvent, VideoShowSceneState> {

      VideoShowSceneBloc() : super(VideoShowSceneState.initial()) {
      
            on<VideoShowSceneTriggera7a7e45c43734076OnClickEvent>(_onTriggera7a7e45c43734076OnClick);
                }




                          FutureOr<void> _onTriggera7a7e45c43734076OnClick(
                            VideoShowSceneTriggera7a7e45c43734076OnClickEvent event,
                            Emitter<VideoShowSceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.dismissModal());
 }


                                  }

