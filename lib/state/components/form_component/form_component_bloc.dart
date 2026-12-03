import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'form_component_event.dart';
part 'form_component_state.dart';

class FormComponentBloc extends Bloc<FormComponentEvent,
  FormComponentState>
  with ClosedBlocGuard<FormComponentEvent, FormComponentState> {

      FormComponentBloc() : super(FormComponentState.initial()) {
      
          on<FormComponentCurrentSceneEvent>(_onCurrentScene);
            on<FormComponentTrigger01A19BBBEBED7AC790A1751CA67F8D02FormSubmitEvent>(_onTrigger01A19BBBEBED7AC790A1751CA67F8D02FormSubmit);
                }



                      FutureOr<void> _onCurrentScene(
                        FormComponentCurrentSceneEvent event,
                        Emitter<FormComponentState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }

                          FutureOr<void> _onTrigger01A19BBBEBED7AC790A1751CA67F8D02FormSubmit(
                            FormComponentTrigger01A19BBBEBED7AC790A1751CA67F8D02FormSubmitEvent event,
                            Emitter<FormComponentState> emit,
                              ) {
                               }


                                  }

