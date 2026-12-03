import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/admin_categories_get_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/admin_categories_get_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'servives_list_event.dart';
part 'servives_list_state.dart';

class ServivesListBloc extends Bloc<ServivesListEvent,
  ServivesListState>
  with ClosedBlocGuard<ServivesListEvent, ServivesListState> {

      ServivesListBloc() : super(ServivesListState.initial()) {
      
          on<ServivesListCurrentSceneEvent>(_onCurrentScene);
            on<ServivesListTrigger01A18C6E27F775769957C59E2F1C2CC5OnChangeEvent>(_onTrigger01A18C6E27F775769957C59E2F1C2CC5OnChange);
                }



                      FutureOr<void> _onCurrentScene(
                        ServivesListCurrentSceneEvent event,
                        Emitter<ServivesListState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }

                          FutureOr<void> _onTrigger01A18C6E27F775769957C59E2F1C2CC5OnChange(
                            ServivesListTrigger01A18C6E27F775769957C59E2F1C2CC5OnChangeEvent event,
                            Emitter<ServivesListState> emit,
                              ) {
                               }


                                  }

