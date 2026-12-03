import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'form_component_scene_event.dart';
part 'form_component_scene_state.dart';

class FormComponentSceneBloc extends Bloc<FormComponentSceneEvent,
  FormComponentSceneState>
  with ClosedBlocGuard<FormComponentSceneEvent, FormComponentSceneState> {

      FormComponentSceneBloc() : super(FormComponentSceneState.initial()) {
      
          on<FormComponentSceneFormHeaderDataEvent>(_onFormHeaderData);
          on<FormComponentSceneFormModelEvent>(_onFormModel);
          on<FormComponentSceneFormMetaDataEvent>(_onFormMetaData);
          on<FormComponentSceneFormInputDataEvent>(_onFormInputData);
          on<FormComponentSceneFormHeaderData4831d5b96b3dEvent>(_onFormHeaderData4831d5b96b3d);
          on<FormComponentSceneFormMetaDataA26acf5fe914Event>(_onFormMetaDataA26acf5fe914);
          on<FormComponentSceneFormModel31e3f28ba33fEvent>(_onFormModel31e3f28ba33f);
            on<FormComponentSceneTrigger01A19BBBEBED7AC790A1751CA67F8D02FormSubmitEvent>(_onTrigger01A19BBBEBED7AC790A1751CA67F8D02FormSubmit);
                }



                      FutureOr<void> _onFormHeaderData(
                        FormComponentSceneFormHeaderDataEvent event,
                        Emitter<FormComponentSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData: event.value));
                          }
                      FutureOr<void> _onFormModel(
                        FormComponentSceneFormModelEvent event,
                        Emitter<FormComponentSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel: event.value));
                          }
                      FutureOr<void> _onFormMetaData(
                        FormComponentSceneFormMetaDataEvent event,
                        Emitter<FormComponentSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData: event.value));
                          }
                      FutureOr<void> _onFormInputData(
                        FormComponentSceneFormInputDataEvent event,
                        Emitter<FormComponentSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData: event.value));
                          }
                      FutureOr<void> _onFormHeaderData4831d5b96b3d(
                        FormComponentSceneFormHeaderData4831d5b96b3dEvent event,
                        Emitter<FormComponentSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData4831d5b96b3d: event.value));
                          }
                      FutureOr<void> _onFormMetaDataA26acf5fe914(
                        FormComponentSceneFormMetaDataA26acf5fe914Event event,
                        Emitter<FormComponentSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataA26acf5fe914: event.value));
                          }
                      FutureOr<void> _onFormModel31e3f28ba33f(
                        FormComponentSceneFormModel31e3f28ba33fEvent event,
                        Emitter<FormComponentSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel31e3f28ba33f: event.value));
                          }

                          FutureOr<void> _onTrigger01A19BBBEBED7AC790A1751CA67F8D02FormSubmit(
                            FormComponentSceneTrigger01A19BBBEBED7AC790A1751CA67F8D02FormSubmitEvent event,
                            Emitter<FormComponentSceneState> emit,
                              ) {
                               }


                                  }

