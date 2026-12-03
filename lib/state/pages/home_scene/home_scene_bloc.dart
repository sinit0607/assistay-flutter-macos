import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:kuick_studio_export_flutter/state/pages/home_scene/models/home_scene_default_dropdown_state.dart';
import 'package:qlib/qlib.dart';
export 'package:kuick_studio_export_flutter/state/pages/home_scene/models/home_scene_default_dropdown_state.dart';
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
import 'package:kuick_studio_export_flutter/state/pages/log_in/log_in_bloc.dart';

part 'home_scene_event.dart';
part 'home_scene_state.dart';

class HomeSceneBloc extends Bloc<HomeSceneEvent,
  HomeSceneState>
  with ClosedBlocGuard<HomeSceneEvent, HomeSceneState>,
    QEffectEmitter<HomeSceneEvent, HomeSceneState> {
    final LogInBloc pageBloc;

      HomeSceneBloc({
      
      required this.pageBloc,
      }) : super(HomeSceneState.initial()) {
      
          on<HomeSceneFormHeaderDataEvent>(_onFormHeaderData);
          on<HomeSceneFormMetaDataEvent>(_onFormMetaData);
          on<HomeSceneFormInputDataEvent>(_onFormInputData);
          on<HomeSceneFormModelEvent>(_onFormModel);
          on<HomeSceneDefaultDropdownStateEvent>(_onDefaultDropdownState);
          on<HomeSceneFormInputData01A1A0A502B17527A5FDB7F4662468E2Event>(_onFormInputData01A1A0A502B17527A5FDB7F4662468E2);
          on<HomeSceneFormHeaderData66bc660a9eeeEvent>(_onFormHeaderData66bc660a9eee);
          on<HomeSceneFormModel3b4f6934c9f9Event>(_onFormModel3b4f6934c9f9);
          on<HomeSceneFormMetaDataE17dd900dbeaEvent>(_onFormMetaDataE17dd900dbea);
            on<HomeSceneTrigger31cebff3f2054da0OnClickEvent>(_onTrigger31cebff3f2054da0OnClick);
            on<HomeSceneTriggerd5efb4f84fcc4782FormSubmitEvent>(_onTriggerd5efb4f84fcc4782FormSubmit);
                }



                      FutureOr<void> _onFormHeaderData(
                        HomeSceneFormHeaderDataEvent event,
                        Emitter<HomeSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData: event.value));
                          }
                      FutureOr<void> _onFormMetaData(
                        HomeSceneFormMetaDataEvent event,
                        Emitter<HomeSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData: event.value));
                          }
                      FutureOr<void> _onFormInputData(
                        HomeSceneFormInputDataEvent event,
                        Emitter<HomeSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData: event.value));
                          }
                      FutureOr<void> _onFormModel(
                        HomeSceneFormModelEvent event,
                        Emitter<HomeSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel: event.value));
                          }
                      FutureOr<void> _onDefaultDropdownState(
                        HomeSceneDefaultDropdownStateEvent event,
                        Emitter<HomeSceneState> emit,
                          ) {
                          emit(state.copyWith(defaultDropdownState: event.value));
                          }
                      FutureOr<void> _onFormInputData01A1A0A502B17527A5FDB7F4662468E2(
                        HomeSceneFormInputData01A1A0A502B17527A5FDB7F4662468E2Event event,
                        Emitter<HomeSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A1A0A502B17527A5FDB7F4662468E2: event.value));
                          }
                      FutureOr<void> _onFormHeaderData66bc660a9eee(
                        HomeSceneFormHeaderData66bc660a9eeeEvent event,
                        Emitter<HomeSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData66bc660a9eee: event.value));
                          }
                      FutureOr<void> _onFormModel3b4f6934c9f9(
                        HomeSceneFormModel3b4f6934c9f9Event event,
                        Emitter<HomeSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel3b4f6934c9f9: event.value));
                          }
                      FutureOr<void> _onFormMetaDataE17dd900dbea(
                        HomeSceneFormMetaDataE17dd900dbeaEvent event,
                        Emitter<HomeSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataE17dd900dbea: event.value));
                          }

                          FutureOr<void> _onTrigger31cebff3f2054da0OnClick(
                            HomeSceneTrigger31cebff3f2054da0OnClickEvent event,
                            Emitter<HomeSceneState> emit,
                              ) {
                                    emitEffect(UiEffect.formSubmit(formId: 'd5efb4f84fcc4782'));
 }
                          FutureOr<void> _onTriggerd5efb4f84fcc4782FormSubmit(
                            HomeSceneTriggerd5efb4f84fcc4782FormSubmitEvent event,
                            Emitter<HomeSceneState> emit,
                              ) async {
                                  emit(state.copyWith(formInputData: Map<String, dynamic>.from(state.formInputData)..addAll(QFormManager().getFormData('d5efb4f84fcc4782'))));
        var l_isLoadingLogin = pageBloc.state.isLoadingLogin;
        var l_loginData = di<AppBloc>().state.loginData;
        var l_token = di<AppBloc>().state.token;
        var l_toast = di<AppBloc>().state.toast;
  dynamic accountLoginResult;
        l_isLoadingLogin = "true";
        pageBloc.add(LogInIsLoadingLoginEvent(l_isLoadingLogin));
        accountLoginResult = await AccountLoginUseCase(repository: AccountLoginRepositoryImpl()).call(
          {
          "username": state.formInputData?['username'],
          "pin": state.formInputData?['pin'],
          "app": ((state.formInputData?['app']).toString() == ('admin').toString()) ? di<AppBloc>().state.emptyString : state.formInputData?['app']
        },
          headers: {
              "Content-Type": "application/json"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/account/login",
        );
      if ((((accountLoginResult?.statusCode ?? qJsonPath((accountLoginResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((accountLoginResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_loginData = AppLoginData.fromJsonValue((qJsonPath((accountLoginResult.dataOrNull as dynamic), const <Object>['data']) ?? qJsonPath((accountLoginResult.dataOrNull as dynamic), const <Object>['data'])));
        di<AppBloc>().add(AppLoginDataEvent(l_loginData));
        l_token = "Bearer ${l_loginData?.token}";
        di<AppBloc>().add(AppTokenEvent(l_token));
      if (((l_loginData?.user?.role).toString() == ('staff').toString())) {
      di.get<AppRouter>().toNamed('staff-home', data: {"allowBackNavigation":true});
      }
      else {
      di.get<AppRouter>().toNamed('home-main', data: {"allowBackNavigation":true});
      }
      }
      else {
        l_isLoadingLogin = "false";
        pageBloc.add(LogInIsLoadingLoginEvent(l_isLoadingLogin));
      }
      }
      else {
        l_toast = (di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((accountLoginResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((accountLoginResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
        l_isLoadingLogin = "false";
        pageBloc.add(LogInIsLoadingLoginEvent(l_isLoadingLogin));
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
      }
        l_isLoadingLogin = "false";
        pageBloc.add(LogInIsLoadingLoginEvent(l_isLoadingLogin));
 }


                                  }

