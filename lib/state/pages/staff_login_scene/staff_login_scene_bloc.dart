import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/account_login_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/account_login_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';

part 'staff_login_scene_event.dart';
part 'staff_login_scene_state.dart';

class StaffLoginSceneBloc extends Bloc<StaffLoginSceneEvent,
  StaffLoginSceneState>
  with ClosedBlocGuard<StaffLoginSceneEvent, StaffLoginSceneState> {

      StaffLoginSceneBloc() : super(StaffLoginSceneState.initial()) {
      
          on<StaffLoginSceneFormInputDataEvent>(_onFormInputData);
          on<StaffLoginSceneFormMetaData92ea0b2dea5cEvent>(_onFormMetaData92ea0b2dea5c);
          on<StaffLoginSceneFormHeaderData1f8d6633ddf9Event>(_onFormHeaderData1f8d6633ddf9);
          on<StaffLoginSceneFormModel691e4d313a8dEvent>(_onFormModel691e4d313a8d);
            on<StaffLoginSceneTrigger132b654773be41bfOnClickEvent>(_onTrigger132b654773be41bfOnClick);
            on<StaffLoginSceneTriggerfc4e4acbb4264614OnClickEvent>(_onTriggerfc4e4acbb4264614OnClick);
                }



                      FutureOr<void> _onFormInputData(
                        StaffLoginSceneFormInputDataEvent event,
                        Emitter<StaffLoginSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData: event.value));
                          }
                      FutureOr<void> _onFormMetaData92ea0b2dea5c(
                        StaffLoginSceneFormMetaData92ea0b2dea5cEvent event,
                        Emitter<StaffLoginSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData92ea0b2dea5c: event.value));
                          }
                      FutureOr<void> _onFormHeaderData1f8d6633ddf9(
                        StaffLoginSceneFormHeaderData1f8d6633ddf9Event event,
                        Emitter<StaffLoginSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData1f8d6633ddf9: event.value));
                          }
                      FutureOr<void> _onFormModel691e4d313a8d(
                        StaffLoginSceneFormModel691e4d313a8dEvent event,
                        Emitter<StaffLoginSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel691e4d313a8d: event.value));
                          }

                          FutureOr<void> _onTrigger132b654773be41bfOnClick(
                            StaffLoginSceneTrigger132b654773be41bfOnClickEvent event,
                            Emitter<StaffLoginSceneState> emit,
                              ) async {
                                dynamic accountLoginResult;
        accountLoginResult = await AccountLoginUseCase(repository: AccountLoginRepositoryImpl()).call(
          {
          "username": "chef.ramu",
          "pin": "000000",
          "app": "staff"
        },
          headers: {
              "Content-Type": "application/json"
            },
          dynamicUrl: null,
        );
      if (accountLoginResult?.isSuccess == true) {
      } else {
      }
 }
                          FutureOr<void> _onTriggerfc4e4acbb4264614OnClick(
                            StaffLoginSceneTriggerfc4e4acbb4264614OnClickEvent event,
                            Emitter<StaffLoginSceneState> emit,
                              ) {
                                    di.get<AppRouter>().toNamed('staff-home', data: {"allowBackNavigation":true});
 }


                                  }

