import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:qlib/qlib.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/admin_staff_get_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/admin_staff_get_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:app_router/app_router.dart';

part 'staff_list_scene_event.dart';
part 'staff_list_scene_state.dart';

class StaffListSceneBloc extends Bloc<StaffListSceneEvent,
  StaffListSceneState>
  with ClosedBlocGuard<StaffListSceneEvent, StaffListSceneState>,
    QEffectEmitter<StaffListSceneEvent, StaffListSceneState> {

      StaffListSceneBloc() : super(StaffListSceneState.initial()) {
      
          on<StaffListSceneFormInputDataEvent>(_onFormInputData);
          on<StaffListSceneFormHeaderDataEvent>(_onFormHeaderData);
          on<StaffListSceneFormMetaDataEvent>(_onFormMetaData);
          on<StaffListSceneFormModelEvent>(_onFormModel);
          on<StaffListSceneFormInputData01A18C868D7270B7AD49E5A618DAA8BAEvent>(_onFormInputData01A18C868D7270B7AD49E5A618DAA8BA);
          on<StaffListSceneFormModelDce82ce0e82aEvent>(_onFormModelDce82ce0e82a);
          on<StaffListSceneFormHeaderDataE1a20ba0a108Event>(_onFormHeaderDataE1a20ba0a108);
          on<StaffListSceneFormMetaData69205c36516cEvent>(_onFormMetaData69205c36516c);
            on<StaffListSceneTrigger38f1de5ed3e34be4OnChangeEvent>(_onTrigger38f1de5ed3e34be4OnChange);
            on<StaffListSceneTrigger4bf7e65579844919OnClickEvent>(_onTrigger4bf7e65579844919OnClick);
            on<StaffListSceneTrigger656f3429926c4982OnLoadEvent>(_onTrigger656f3429926c4982OnLoad);
            on<StaffListSceneTrigger8264b92be9fe410bOnClickEvent>(_onTrigger8264b92be9fe410bOnClick);
            on<StaffListSceneTriggera1d94a2575d54589FormSubmitEvent>(_onTriggera1d94a2575d54589FormSubmit);
            on<StaffListSceneTriggerd87fe668df764042OnClickEvent>(_onTriggerd87fe668df764042OnClick);
            on<StaffListSceneTrigger01A1885352C470F9B887709C41884B14OnClickEvent>(_onTrigger01A1885352C470F9B887709C41884B14OnClick);
            on<StaffListSceneTrigger01A18C809CD679BFB9F0B6037B639138OnHoverEvent>(_onTrigger01A18C809CD679BFB9F0B6037B639138OnHover);
            on<StaffListSceneTrigger01A1C4C116B678EFA90D9BF5A09AECB1OnClickEvent>(_onTrigger01A1C4C116B678EFA90D9BF5A09AECB1OnClick);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(StaffListSceneTrigger656f3429926c4982OnLoadEvent());
                }



                      FutureOr<void> _onFormInputData(
                        StaffListSceneFormInputDataEvent event,
                        Emitter<StaffListSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData: event.value));
                          }
                      FutureOr<void> _onFormHeaderData(
                        StaffListSceneFormHeaderDataEvent event,
                        Emitter<StaffListSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData: event.value));
                          }
                      FutureOr<void> _onFormMetaData(
                        StaffListSceneFormMetaDataEvent event,
                        Emitter<StaffListSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData: event.value));
                          }
                      FutureOr<void> _onFormModel(
                        StaffListSceneFormModelEvent event,
                        Emitter<StaffListSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel: event.value));
                          }
                      FutureOr<void> _onFormInputData01A18C868D7270B7AD49E5A618DAA8BA(
                        StaffListSceneFormInputData01A18C868D7270B7AD49E5A618DAA8BAEvent event,
                        Emitter<StaffListSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A18C868D7270B7AD49E5A618DAA8BA: event.value));
                          }
                      FutureOr<void> _onFormModelDce82ce0e82a(
                        StaffListSceneFormModelDce82ce0e82aEvent event,
                        Emitter<StaffListSceneState> emit,
                          ) {
                          emit(state.copyWith(formModelDce82ce0e82a: event.value));
                          }
                      FutureOr<void> _onFormHeaderDataE1a20ba0a108(
                        StaffListSceneFormHeaderDataE1a20ba0a108Event event,
                        Emitter<StaffListSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderDataE1a20ba0a108: event.value));
                          }
                      FutureOr<void> _onFormMetaData69205c36516c(
                        StaffListSceneFormMetaData69205c36516cEvent event,
                        Emitter<StaffListSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData69205c36516c: event.value));
                          }

                          FutureOr<void> _onTrigger38f1de5ed3e34be4OnChange(
                            StaffListSceneTrigger38f1de5ed3e34be4OnChangeEvent event,
                            Emitter<StaffListSceneState> emit,
                              ) async {
                                      var l_staffListData = di<AppBloc>().state.staffListData;
  dynamic adminStaffGetResult;
        adminStaffGetResult = await AdminStaffGetUseCase(repository: AdminStaffGetRepositoryImpl()).call(
          {
          "q": toLowerCase(state.formInputData01A18C868D7270B7AD49E5A618DAA8BA?['staff_dearch']),
          "page": 1,
          "per_page": 20
        },
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}",
              "Cache-Control": "no-cache",
              "User-Agent": "KuickStudio/1.0",
              "Accept": "*/*",
              "Accept-Encoding": "gzip, deflate, br",
              "Connection": "keep-alive"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/staff",
        );
      if ((((adminStaffGetResult?.statusCode ?? qJsonPath((adminStaffGetResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString()) || (((adminStaffGetResult?.statusCode ?? qJsonPath((adminStaffGetResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (304).toString())) {
      if (((qJsonPath((adminStaffGetResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_staffListData = AppStaffListData.listFromJsonValue(qJsonPath((adminStaffGetResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppStaffListDataEvent(l_staffListData));
      }
      }
 }
                          FutureOr<void> _onTrigger4bf7e65579844919OnClick(
                            StaffListSceneTrigger4bf7e65579844919OnClickEvent event,
                            Emitter<StaffListSceneState> emit,
                              ) {
                                      var l_selectedStaffForEdit = di<AppBloc>().state.selectedStaffForEdit;
      if (((di<AppBloc>().state.loginData?.user?.role).toString() == ('admin').toString())) {
        l_selectedStaffForEdit = AppSelectedStaffForEdit.fromJsonValue(event.item);
        di<AppBloc>().add(AppSelectedStaffForEditEvent(l_selectedStaffForEdit));
      di.get<AppRouter>().toNamed('edit-staff', data: {"allowBackNavigation":true});
      }
 }
                          FutureOr<void> _onTrigger656f3429926c4982OnLoad(
                            StaffListSceneTrigger656f3429926c4982OnLoadEvent event,
                            Emitter<StaffListSceneState> emit,
                              ) async {
                                      var l_staffListData = di<AppBloc>().state.staffListData;
        var l_toast = di<AppBloc>().state.toast;
  dynamic adminStaffGetResult;
        adminStaffGetResult = await AdminStaffGetUseCase(repository: AdminStaffGetRepositoryImpl()).call(
          {
          "q": "",
          "page": 1,
          "per_page": 20
        },
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}",
              "Cache-Control": "no-cache",
              "User-Agent": "KuickStudio/1.0",
              "Accept": "*/*",
              "Accept-Encoding": "gzip, deflate, br",
              "Connection": "keep-alive"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/staff",
        );
      if ((((adminStaffGetResult?.statusCode ?? qJsonPath((adminStaffGetResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((adminStaffGetResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_staffListData = AppStaffListData.listFromJsonValue(qJsonPath((adminStaffGetResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppStaffListDataEvent(l_staffListData));
      }
      }
      else {
        l_toast = (di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((adminStaffGetResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((adminStaffGetResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
      }
 }
                          FutureOr<void> _onTrigger8264b92be9fe410bOnClick(
                            StaffListSceneTrigger8264b92be9fe410bOnClickEvent event,
                            Emitter<StaffListSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTriggera1d94a2575d54589FormSubmit(
                            StaffListSceneTriggera1d94a2575d54589FormSubmitEvent event,
                            Emitter<StaffListSceneState> emit,
                              ) {
                               }
                          FutureOr<void> _onTriggerd87fe668df764042OnClick(
                            StaffListSceneTriggerd87fe668df764042OnClickEvent event,
                            Emitter<StaffListSceneState> emit,
                              ) {
                                    di.get<AppRouter>().toNamed('add-staff', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger01A1885352C470F9B887709C41884B14OnClick(
                            StaffListSceneTrigger01A1885352C470F9B887709C41884B14OnClickEvent event,
                            Emitter<StaffListSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger01A18C809CD679BFB9F0B6037B639138OnHover(
                            StaffListSceneTrigger01A18C809CD679BFB9F0B6037B639138OnHoverEvent event,
                            Emitter<StaffListSceneState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger01A1C4C116B678EFA90D9BF5A09AECB1OnClick(
                            StaffListSceneTrigger01A1C4C116B678EFA90D9BF5A09AECB1OnClickEvent event,
                            Emitter<StaffListSceneState> emit,
                              ) {
                                    di.get<AppRouter>().toNamed('add-staff', data: {"allowBackNavigation":true});
 }


                                  }

