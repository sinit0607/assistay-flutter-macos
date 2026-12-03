import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/admin_categories_post_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/admin_categories_post_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:qlib/qlib.dart';

part 'add_service_event.dart';
part 'add_service_state.dart';

class AddServiceBloc extends Bloc<AddServiceEvent,
  AddServiceState>
  with ClosedBlocGuard<AddServiceEvent, AddServiceState> {

      AddServiceBloc() : super(AddServiceState.initial()) {
      
          on<AddServiceCurrentSceneEvent>(_onCurrentScene);
            on<AddServiceTrigger01A19B7214D67EF888834CB2F56CB329FormSubmitEvent>(_onTrigger01A19B7214D67EF888834CB2F56CB329FormSubmit);
            on<AddServiceTrigger01A19C6DAB097EA58B64592D44D76FDBFormSubmitEvent>(_onTrigger01A19C6DAB097EA58B64592D44D76FDBFormSubmit);
                }



                      FutureOr<void> _onCurrentScene(
                        AddServiceCurrentSceneEvent event,
                        Emitter<AddServiceState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }

                          FutureOr<void> _onTrigger01A19B7214D67EF888834CB2F56CB329FormSubmit(
                            AddServiceTrigger01A19B7214D67EF888834CB2F56CB329FormSubmitEvent event,
                            Emitter<AddServiceState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger01A19C6DAB097EA58B64592D44D76FDBFormSubmit(
                            AddServiceTrigger01A19C6DAB097EA58B64592D44D76FDBFormSubmitEvent event,
                            Emitter<AddServiceState> emit,
                              ) {
                               }


                                  }

