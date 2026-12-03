import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:qlib/qlib.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/categories_id_patch_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/categories_id_patch_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/categories_id_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/categories_id_repository_impl.dart';

part 'edit_service_event.dart';
part 'edit_service_state.dart';

class EditServiceBloc extends Bloc<EditServiceEvent,
  EditServiceState>
  with ClosedBlocGuard<EditServiceEvent, EditServiceState>,
    QEffectEmitter<EditServiceEvent, EditServiceState> {

      EditServiceBloc() : super(EditServiceState.initial()) {
      
          on<EditServiceCurrentSceneEvent>(_onCurrentScene);
            on<EditServiceTrigger01A19FF097FE7DC99242E0D283602F5FFormSubmitEvent>(_onTrigger01A19FF097FE7DC99242E0D283602F5FFormSubmit);
            on<EditServiceTrigger01A1A05450B27A30AA344CAA5C24C320OnClickEvent>(_onTrigger01A1A05450B27A30AA344CAA5C24C320OnClick);
            on<EditServiceTrigger01A1A05514B57E5184D575497BC25B50OnClickEvent>(_onTrigger01A1A05514B57E5184D575497BC25B50OnClick);
            on<EditServiceTrigger01A1A0C5CEB67F45B724A71F48ABDA0AOnClickEvent>(_onTrigger01A1A0C5CEB67F45B724A71F48ABDA0AOnClick);
            on<EditServiceTrigger01A1A0ED353E7529ACEB847FB56D82F6OnClickEvent>(_onTrigger01A1A0ED353E7529ACEB847FB56D82F6OnClick);
            on<EditServiceTrigger01A1A183D44C71EC8466B37FCDCEB1C1OnClickEvent>(_onTrigger01A1A183D44C71EC8466B37FCDCEB1C1OnClick);
            on<EditServiceTrigger01A19B5CFF5979E09C392E5067DB464AFormSubmitEvent>(_onTrigger01A19B5CFF5979E09C392E5067DB464AFormSubmit);
                }



                      FutureOr<void> _onCurrentScene(
                        EditServiceCurrentSceneEvent event,
                        Emitter<EditServiceState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }

                          FutureOr<void> _onTrigger01A19FF097FE7DC99242E0D283602F5FFormSubmit(
                            EditServiceTrigger01A19FF097FE7DC99242E0D283602F5FFormSubmitEvent event,
                            Emitter<EditServiceState> emit,
                              ) async {
                                      var l_toast = di<AppBloc>().state.toast;
  dynamic categoriesIdPatchResult;
        categoriesIdPatchResult = await CategoriesIdPatchUseCase(repository: CategoriesIdPatchRepositoryImpl()).call(
          {
          "name": null,
          "icon": null,
          "color": null,
          "sort_order": 0,
          "is_active": null
        },
          headers: {
              "Content-Type": "application/json",
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/categories/${di<AppBloc>().state.selectedServiceForEdit?.id}",
        );
      if (((((categoriesIdPatchResult?.statusCode ?? qJsonPath((categoriesIdPatchResult.dataOrNull as dynamic), const <Object>['statusCode']))) ?? 0) >= 200)) {
      if (((qJsonPath((categoriesIdPatchResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_toast = (di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((categoriesIdPatchResult.dataOrNull as dynamic), const <Object>['msg']))?.toString() ?? '',
          status: (qJsonPath((categoriesIdPatchResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      di.get<AppRouter>().back();
      }
      }
      else {
        l_toast = ((di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((categoriesIdPatchResult.dataOrNull as dynamic), const <Object>['msg']))?.toString() ?? '',
          status: (qJsonPath((categoriesIdPatchResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        )).copyWith(
          msg: (qJsonPath((categoriesIdPatchResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((categoriesIdPatchResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      }
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
 }
                          FutureOr<void> _onTrigger01A1A05450B27A30AA344CAA5C24C320OnClick(
                            EditServiceTrigger01A1A05450B27A30AA344CAA5C24C320OnClickEvent event,
                            Emitter<EditServiceState> emit,
                              ) {
                                    emitEffect(UiEffect.formSubmit(formId: '3b8c7886516a493f'));
      di.get<AppRouter>().toNamed('servives-list', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger01A1A05514B57E5184D575497BC25B50OnClick(
                            EditServiceTrigger01A1A05514B57E5184D575497BC25B50OnClickEvent event,
                            Emitter<EditServiceState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger01A1A0C5CEB67F45B724A71F48ABDA0AOnClick(
                            EditServiceTrigger01A1A0C5CEB67F45B724A71F48ABDA0AOnClickEvent event,
                            Emitter<EditServiceState> emit,
                              ) async {
                                      var l_toast = di<AppBloc>().state.toast;
  dynamic categoriesIdResult;
        categoriesIdResult = await CategoriesIdUseCase(repository: CategoriesIdRepositoryImpl()).call(
          {},
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/categories/${di<AppBloc>().state.selectedServiceForEdit?.id}",
        );
      if ((((categoriesIdResult?.statusCode ?? qJsonPath((categoriesIdResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((categoriesIdResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_toast = (di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((categoriesIdResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((categoriesIdResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      }
      }
      else {
        l_toast = ((di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((categoriesIdResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((categoriesIdResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        )).copyWith(
          msg: (qJsonPath((categoriesIdResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((categoriesIdResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      }
 }
                          FutureOr<void> _onTrigger01A1A0ED353E7529ACEB847FB56D82F6OnClick(
                            EditServiceTrigger01A1A0ED353E7529ACEB847FB56D82F6OnClickEvent event,
                            Emitter<EditServiceState> emit,
                              ) {
                                    emitEffect(UiEffect.dialog(componentId: '01A1A0D8A40B7F2BB80554F10F0BDEE4', payload: {'deleteId': di<AppBloc>().state.selectedServiceForEdit?.id?.toString() ?? '', 'actionName': "Delete categories", 'routeName': "categories"}));
 }
                          FutureOr<void> _onTrigger01A1A183D44C71EC8466B37FCDCEB1C1OnClick(
                            EditServiceTrigger01A1A183D44C71EC8466B37FCDCEB1C1OnClickEvent event,
                            Emitter<EditServiceState> emit,
                              ) {
                                    emitEffect(UiEffect.formSubmit(formId: 'e1012bcf30204cb3'));
 }
                          FutureOr<void> _onTrigger01A19B5CFF5979E09C392E5067DB464AFormSubmit(
                            EditServiceTrigger01A19B5CFF5979E09C392E5067DB464AFormSubmitEvent event,
                            Emitter<EditServiceState> emit,
                              ) {
                               }


                                  }

