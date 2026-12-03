import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:qlib/qlib.dart';

part 'delete_modal_scene_event.dart';
part 'delete_modal_scene_state.dart';

class DeleteModalSceneBloc extends Bloc<DeleteModalSceneEvent,
  DeleteModalSceneState>
  with ClosedBlocGuard<DeleteModalSceneEvent, DeleteModalSceneState>,
    QEffectEmitter<DeleteModalSceneEvent, DeleteModalSceneState> {

      DeleteModalSceneBloc() : super(DeleteModalSceneState.initial()) {
      
            on<DeleteModalSceneTrigger65b67cb399a94a46OnClickEvent>(_onTrigger65b67cb399a94a46OnClick);
                }




                          FutureOr<void> _onTrigger65b67cb399a94a46OnClick(
                            DeleteModalSceneTrigger65b67cb399a94a46OnClickEvent event,
                            Emitter<DeleteModalSceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.dismissModal());
 }


                                  }

