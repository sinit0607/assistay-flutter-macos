import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'switcher_scene_event.dart';
part 'switcher_scene_state.dart';

class SwitcherSceneBloc extends Bloc<SwitcherSceneEvent,
  SwitcherSceneState>
  with ClosedBlocGuard<SwitcherSceneEvent, SwitcherSceneState> {

      SwitcherSceneBloc() : super(SwitcherSceneState.initial()) {
      
          on<SwitcherSceneFormHeaderDataEvent>(_onFormHeaderData);
          on<SwitcherSceneFormModelEvent>(_onFormModel);
          on<SwitcherSceneFormMetaDataEvent>(_onFormMetaData);
          on<SwitcherSceneFormInputDataEvent>(_onFormInputData);
            on<SwitcherSceneTrigger9bdd67b5f9a24618FormSubmitEvent>(_onTrigger9bdd67b5f9a24618FormSubmit);
                }



                      FutureOr<void> _onFormHeaderData(
                        SwitcherSceneFormHeaderDataEvent event,
                        Emitter<SwitcherSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData: event.value));
                          }
                      FutureOr<void> _onFormModel(
                        SwitcherSceneFormModelEvent event,
                        Emitter<SwitcherSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel: event.value));
                          }
                      FutureOr<void> _onFormMetaData(
                        SwitcherSceneFormMetaDataEvent event,
                        Emitter<SwitcherSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData: event.value));
                          }
                      FutureOr<void> _onFormInputData(
                        SwitcherSceneFormInputDataEvent event,
                        Emitter<SwitcherSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData: event.value));
                          }

                          FutureOr<void> _onTrigger9bdd67b5f9a24618FormSubmit(
                            SwitcherSceneTrigger9bdd67b5f9a24618FormSubmitEvent event,
                            Emitter<SwitcherSceneState> emit,
                              ) {
                               }


                                  }

