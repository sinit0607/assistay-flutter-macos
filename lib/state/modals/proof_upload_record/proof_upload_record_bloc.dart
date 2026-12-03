import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'proof_upload_record_event.dart';
part 'proof_upload_record_state.dart';

class ProofUploadRecordBloc extends Bloc<ProofUploadRecordEvent,
  ProofUploadRecordState>
  with ClosedBlocGuard<ProofUploadRecordEvent, ProofUploadRecordState> {

      ProofUploadRecordBloc() : super(ProofUploadRecordState.initial()) {
      
          on<ProofUploadRecordCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        ProofUploadRecordCurrentSceneEvent event,
                        Emitter<ProofUploadRecordState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

