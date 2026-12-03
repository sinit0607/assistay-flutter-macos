import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'proof_card_scene_event.dart';
part 'proof_card_scene_state.dart';

class ProofCardSceneBloc extends Bloc<ProofCardSceneEvent,
  ProofCardSceneState>
  with ClosedBlocGuard<ProofCardSceneEvent, ProofCardSceneState> {

      ProofCardSceneBloc() : super(ProofCardSceneState.initial()) {
      
                }






                                  }

