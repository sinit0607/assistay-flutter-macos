import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:qlib/qlib.dart';

part 'image_display_scene_event.dart';
part 'image_display_scene_state.dart';

class ImageDisplaySceneBloc extends Bloc<ImageDisplaySceneEvent,
  ImageDisplaySceneState>
  with ClosedBlocGuard<ImageDisplaySceneEvent, ImageDisplaySceneState>,
    QEffectEmitter<ImageDisplaySceneEvent, ImageDisplaySceneState> {

      ImageDisplaySceneBloc() : super(ImageDisplaySceneState.initial()) {
      
            on<ImageDisplaySceneTriggerb64e24931b9542e4OnClickEvent>(_onTriggerb64e24931b9542e4OnClick);
                }




                          FutureOr<void> _onTriggerb64e24931b9542e4OnClick(
                            ImageDisplaySceneTriggerb64e24931b9542e4OnClickEvent event,
                            Emitter<ImageDisplaySceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.dismissModal());
 }


                                  }

