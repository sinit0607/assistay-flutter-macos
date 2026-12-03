import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'proof_upload_photo_event.dart';
part 'proof_upload_photo_state.dart';

class ProofUploadPhotoBloc extends Bloc<ProofUploadPhotoEvent,
  ProofUploadPhotoState>
  with ClosedBlocGuard<ProofUploadPhotoEvent, ProofUploadPhotoState> {

      ProofUploadPhotoBloc() : super(ProofUploadPhotoState.initial()) {
      
          on<ProofUploadPhotoCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        ProofUploadPhotoCurrentSceneEvent event,
                        Emitter<ProofUploadPhotoState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

