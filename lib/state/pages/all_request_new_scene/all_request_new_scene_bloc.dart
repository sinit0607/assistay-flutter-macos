import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'all_request_new_scene_event.dart';
part 'all_request_new_scene_state.dart';

class AllRequestNewSceneBloc extends Bloc<AllRequestNewSceneEvent,
  AllRequestNewSceneState>
  with ClosedBlocGuard<AllRequestNewSceneEvent, AllRequestNewSceneState> {

      AllRequestNewSceneBloc() : super(AllRequestNewSceneState.initial()) {
      
          on<AllRequestNewSceneAllRequestEvent>(_onAllRequest);
          on<AllRequestNewSceneFormInputDataEvent>(_onFormInputData);
          on<AllRequestNewSceneFormModelEvent>(_onFormModel);
          on<AllRequestNewSceneFormMetaDataEvent>(_onFormMetaData);
          on<AllRequestNewSceneFormHeaderDataEvent>(_onFormHeaderData);
          on<AllRequestNewSceneFormInputData01A1E903DBCF7195B68264A8E5BD12F5Event>(_onFormInputData01A1E903DBCF7195B68264A8E5BD12F5);
          on<AllRequestNewSceneFormMetaData1c15bd9a4442Event>(_onFormMetaData1c15bd9a4442);
          on<AllRequestNewSceneFormModel460632e0ab2cEvent>(_onFormModel460632e0ab2c);
          on<AllRequestNewSceneFormHeaderDataD937419d7c3aEvent>(_onFormHeaderDataD937419d7c3a);
            on<AllRequestNewSceneTrigger21ae96efe1f041f5FormSubmitEvent>(_onTrigger21ae96efe1f041f5FormSubmit);
            on<AllRequestNewSceneTrigger01A1E901456577C7AD689E5D9AA86C14FormSubmitEvent>(_onTrigger01A1E901456577C7AD689E5D9AA86C14FormSubmit);
                }



                      FutureOr<void> _onAllRequest(
                        AllRequestNewSceneAllRequestEvent event,
                        Emitter<AllRequestNewSceneState> emit,
                          ) {
                          emit(state.copyWith(allRequest: event.value));
                          }
                      FutureOr<void> _onFormInputData(
                        AllRequestNewSceneFormInputDataEvent event,
                        Emitter<AllRequestNewSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData: event.value));
                          }
                      FutureOr<void> _onFormModel(
                        AllRequestNewSceneFormModelEvent event,
                        Emitter<AllRequestNewSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel: event.value));
                          }
                      FutureOr<void> _onFormMetaData(
                        AllRequestNewSceneFormMetaDataEvent event,
                        Emitter<AllRequestNewSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData: event.value));
                          }
                      FutureOr<void> _onFormHeaderData(
                        AllRequestNewSceneFormHeaderDataEvent event,
                        Emitter<AllRequestNewSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData: event.value));
                          }
                      FutureOr<void> _onFormInputData01A1E903DBCF7195B68264A8E5BD12F5(
                        AllRequestNewSceneFormInputData01A1E903DBCF7195B68264A8E5BD12F5Event event,
                        Emitter<AllRequestNewSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A1E903DBCF7195B68264A8E5BD12F5: event.value));
                          }
                      FutureOr<void> _onFormMetaData1c15bd9a4442(
                        AllRequestNewSceneFormMetaData1c15bd9a4442Event event,
                        Emitter<AllRequestNewSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData1c15bd9a4442: event.value));
                          }
                      FutureOr<void> _onFormModel460632e0ab2c(
                        AllRequestNewSceneFormModel460632e0ab2cEvent event,
                        Emitter<AllRequestNewSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel460632e0ab2c: event.value));
                          }
                      FutureOr<void> _onFormHeaderDataD937419d7c3a(
                        AllRequestNewSceneFormHeaderDataD937419d7c3aEvent event,
                        Emitter<AllRequestNewSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderDataD937419d7c3a: event.value));
                          }

                          FutureOr<void> _onTrigger21ae96efe1f041f5FormSubmit(
                            AllRequestNewSceneTrigger21ae96efe1f041f5FormSubmitEvent event,
                            Emitter<AllRequestNewSceneState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger01A1E901456577C7AD689E5D9AA86C14FormSubmit(
                            AllRequestNewSceneTrigger01A1E901456577C7AD689E5D9AA86C14FormSubmitEvent event,
                            Emitter<AllRequestNewSceneState> emit,
                              ) {
                               }


                                  }

