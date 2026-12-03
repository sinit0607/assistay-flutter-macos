import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:qlib/qlib.dart';

part 'proof_upload_event.dart';
part 'proof_upload_state.dart';

class ProofUploadBloc extends Bloc<ProofUploadEvent,
  ProofUploadState>
  with ClosedBlocGuard<ProofUploadEvent, ProofUploadState>,
    QEffectEmitter<ProofUploadEvent, ProofUploadState> {

      ProofUploadBloc() : super(ProofUploadState.initial()) {
      
          on<ProofUploadCurrentSceneEvent>(_onCurrentScene);
            on<ProofUploadTrigger01A1AFCF7590775EB1280BA6893062CEOnClickEvent>(_onTrigger01A1AFCF7590775EB1280BA6893062CEOnClick);
            on<ProofUploadTrigger01A1B034F6AA773599F393AD959313B4OnClickEvent>(_onTrigger01A1B034F6AA773599F393AD959313B4OnClick);
                }



                      FutureOr<void> _onCurrentScene(
                        ProofUploadCurrentSceneEvent event,
                        Emitter<ProofUploadState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }

                          FutureOr<void> _onTrigger01A1AFCF7590775EB1280BA6893062CEOnClick(
                            ProofUploadTrigger01A1AFCF7590775EB1280BA6893062CEOnClickEvent event,
                            Emitter<ProofUploadState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger01A1B034F6AA773599F393AD959313B4OnClick(
                            ProofUploadTrigger01A1B034F6AA773599F393AD959313B4OnClickEvent event,
                            Emitter<ProofUploadState> emit,
                              ) {
                                    emitEffect(const UiEffect.dismissModal());
 }


                                  }

