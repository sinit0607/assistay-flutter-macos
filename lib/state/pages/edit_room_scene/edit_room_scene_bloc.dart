import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:kuick_studio_export_flutter/state/pages/edit_room_scene/models/edit_room_scene_default_dropdown_state.dart';
import 'package:qlib/qlib.dart';
export 'package:kuick_studio_export_flutter/state/pages/edit_room_scene/models/edit_room_scene_default_dropdown_state.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/rooms_id_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/rooms_id_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/categories_id_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/categories_id_repository_impl.dart';
import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';

part 'edit_room_scene_event.dart';
part 'edit_room_scene_state.dart';

class EditRoomSceneBloc extends Bloc<EditRoomSceneEvent,
  EditRoomSceneState>
  with ClosedBlocGuard<EditRoomSceneEvent, EditRoomSceneState>,
    QEffectEmitter<EditRoomSceneEvent, EditRoomSceneState> {

      EditRoomSceneBloc() : super(EditRoomSceneState.initial()) {
      
          on<EditRoomSceneFormInputDataEvent>(_onFormInputData);
          on<EditRoomSceneFormModelEvent>(_onFormModel);
          on<EditRoomSceneFormMetaDataEvent>(_onFormMetaData);
          on<EditRoomSceneFormHeaderDataEvent>(_onFormHeaderData);
          on<EditRoomSceneFormInputData01A19FF11B5A74F3BBCDBA9A01FCAFD0Event>(_onFormInputData01A19FF11B5A74F3BBCDBA9A01FCAFD0);
          on<EditRoomSceneFormMetaData257a8607f136Event>(_onFormMetaData257a8607f136);
          on<EditRoomSceneFormHeaderData8a0146cf2ab8Event>(_onFormHeaderData8a0146cf2ab8);
          on<EditRoomSceneFormModel10e6fa162e77Event>(_onFormModel10e6fa162e77);
          on<EditRoomSceneFormInputData01A1A0F6BA2A722EBD63C4DB1E14DBCEEvent>(_onFormInputData01A1A0F6BA2A722EBD63C4DB1E14DBCE);
          on<EditRoomSceneFormModel145b7b319af8Event>(_onFormModel145b7b319af8);
          on<EditRoomSceneFormMetaData337d1b2467e7Event>(_onFormMetaData337d1b2467e7);
          on<EditRoomSceneFormHeaderData73c02463aca2Event>(_onFormHeaderData73c02463aca2);
          on<EditRoomSceneFormModelB464e152a7c2Event>(_onFormModelB464e152a7c2);
          on<EditRoomSceneFormHeaderDataEbc9c4c22fa2Event>(_onFormHeaderDataEbc9c4c22fa2);
          on<EditRoomSceneFormMetaData25b1b88cebabEvent>(_onFormMetaData25b1b88cebab);
          on<EditRoomSceneFormInputData01A23BECDC417BAFAB6D2B6F2DD096FBEvent>(_onFormInputData01A23BECDC417BAFAB6D2B6F2DD096FB);
          on<EditRoomSceneFormModel5464f1ef47deEvent>(_onFormModel5464f1ef47de);
          on<EditRoomSceneFormMetaData5cace9f4544dEvent>(_onFormMetaData5cace9f4544d);
          on<EditRoomSceneFormHeaderData8c2f89306157Event>(_onFormHeaderData8c2f89306157);
          on<EditRoomSceneFormInputData01A23C3256067C74ACE2FDC4933C90BAEvent>(_onFormInputData01A23C3256067C74ACE2FDC4933C90BA);
          on<EditRoomSceneFormHeaderData450471ce8172Event>(_onFormHeaderData450471ce8172);
          on<EditRoomSceneFormMetaDataBd16aeadfce5Event>(_onFormMetaDataBd16aeadfce5);
          on<EditRoomSceneFormModel493c355a9dd5Event>(_onFormModel493c355a9dd5);
          on<EditRoomSceneDefaultDropdownStateEvent>(_onDefaultDropdownState);
          on<EditRoomSceneDefaultDropdownState01A1A61194797B92920CA58D345CD139Event>(_onDefaultDropdownState01A1A61194797B92920CA58D345CD139);
          on<EditRoomSceneDefaultDropdownState01A1A6119EA47AD794A373E6F807C6DCEvent>(_onDefaultDropdownState01A1A6119EA47AD794A373E6F807C6DC);
          on<EditRoomSceneDefaultDropdownState01A1A611E82C7440B30A4DADEE1D094DEvent>(_onDefaultDropdownState01A1A611E82C7440B30A4DADEE1D094D);
          on<EditRoomSceneDefaultDropdownState01A1E99B8BD272C3A1BC61A94BAC48C4Event>(_onDefaultDropdownState01A1E99B8BD272C3A1BC61A94BAC48C4);
          on<EditRoomSceneFormInputData01A23BECB70877DBB6AF6C7434D4D514Event>(_onFormInputData01A23BECB70877DBB6AF6C7434D4D514);
          on<EditRoomSceneFormMetaDataC484f78bdafcEvent>(_onFormMetaDataC484f78bdafc);
          on<EditRoomSceneFormHeaderData61bceb28617dEvent>(_onFormHeaderData61bceb28617d);
          on<EditRoomSceneFormModel715aaaf750d1Event>(_onFormModel715aaaf750d1);
            on<EditRoomSceneTrigger350c6aba8b634b9cFormSubmitEvent>(_onTrigger350c6aba8b634b9cFormSubmit);
            on<EditRoomSceneTrigger01A19FF112B9706CBB2C40C0098A539DFormSubmitEvent>(_onTrigger01A19FF112B9706CBB2C40C0098A539DFormSubmit);
            on<EditRoomSceneTrigger01A1A05837EC7ACEA303C69BD33E1A09OnClickEvent>(_onTrigger01A1A05837EC7ACEA303C69BD33E1A09OnClick);
            on<EditRoomSceneTrigger01A1A058F5ED7DDF82F6D6287C81281BOnClickEvent>(_onTrigger01A1A058F5ED7DDF82F6D6287C81281BOnClick);
            on<EditRoomSceneTrigger01A1A0592D867F4B9F407A25BB1708F9OnClickEvent>(_onTrigger01A1A0592D867F4B9F407A25BB1708F9OnClick);
            on<EditRoomSceneTrigger01A1A0C386147053A841DD4EA4B76501OnClickEvent>(_onTrigger01A1A0C386147053A841DD4EA4B76501OnClick);
            on<EditRoomSceneTrigger01A1A13C1190738A89E8E52814BA1A70OnClickEvent>(_onTrigger01A1A13C1190738A89E8E52814BA1A70OnClick);
            on<EditRoomSceneTrigger01A1A13C7D6878E0962C56302738CD50OnClickEvent>(_onTrigger01A1A13C7D6878E0962C56302738CD50OnClick);
            on<EditRoomSceneTrigger01A1A17FBA7072E89F62E41CF78BA0EEOnClickEvent>(_onTrigger01A1A17FBA7072E89F62E41CF78BA0EEOnClick);
            on<EditRoomSceneTrigger01A1A1B2B73572ECB71D01C2DD45C624FormSubmitEvent>(_onTrigger01A1A1B2B73572ECB71D01C2DD45C624FormSubmit);
                }



                      FutureOr<void> _onFormInputData(
                        EditRoomSceneFormInputDataEvent event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData: event.value));
                          }
                      FutureOr<void> _onFormModel(
                        EditRoomSceneFormModelEvent event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel: event.value));
                          }
                      FutureOr<void> _onFormMetaData(
                        EditRoomSceneFormMetaDataEvent event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData: event.value));
                          }
                      FutureOr<void> _onFormHeaderData(
                        EditRoomSceneFormHeaderDataEvent event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData: event.value));
                          }
                      FutureOr<void> _onFormInputData01A19FF11B5A74F3BBCDBA9A01FCAFD0(
                        EditRoomSceneFormInputData01A19FF11B5A74F3BBCDBA9A01FCAFD0Event event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A19FF11B5A74F3BBCDBA9A01FCAFD0: event.value));
                          }
                      FutureOr<void> _onFormMetaData257a8607f136(
                        EditRoomSceneFormMetaData257a8607f136Event event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData257a8607f136: event.value));
                          }
                      FutureOr<void> _onFormHeaderData8a0146cf2ab8(
                        EditRoomSceneFormHeaderData8a0146cf2ab8Event event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData8a0146cf2ab8: event.value));
                          }
                      FutureOr<void> _onFormModel10e6fa162e77(
                        EditRoomSceneFormModel10e6fa162e77Event event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel10e6fa162e77: event.value));
                          }
                      FutureOr<void> _onFormInputData01A1A0F6BA2A722EBD63C4DB1E14DBCE(
                        EditRoomSceneFormInputData01A1A0F6BA2A722EBD63C4DB1E14DBCEEvent event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A1A0F6BA2A722EBD63C4DB1E14DBCE: event.value));
                          }
                      FutureOr<void> _onFormModel145b7b319af8(
                        EditRoomSceneFormModel145b7b319af8Event event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel145b7b319af8: event.value));
                          }
                      FutureOr<void> _onFormMetaData337d1b2467e7(
                        EditRoomSceneFormMetaData337d1b2467e7Event event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData337d1b2467e7: event.value));
                          }
                      FutureOr<void> _onFormHeaderData73c02463aca2(
                        EditRoomSceneFormHeaderData73c02463aca2Event event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData73c02463aca2: event.value));
                          }
                      FutureOr<void> _onFormModelB464e152a7c2(
                        EditRoomSceneFormModelB464e152a7c2Event event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formModelB464e152a7c2: event.value));
                          }
                      FutureOr<void> _onFormHeaderDataEbc9c4c22fa2(
                        EditRoomSceneFormHeaderDataEbc9c4c22fa2Event event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderDataEbc9c4c22fa2: event.value));
                          }
                      FutureOr<void> _onFormMetaData25b1b88cebab(
                        EditRoomSceneFormMetaData25b1b88cebabEvent event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData25b1b88cebab: event.value));
                          }
                      FutureOr<void> _onFormInputData01A23BECDC417BAFAB6D2B6F2DD096FB(
                        EditRoomSceneFormInputData01A23BECDC417BAFAB6D2B6F2DD096FBEvent event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A23BECDC417BAFAB6D2B6F2DD096FB: event.value));
                          }
                      FutureOr<void> _onFormModel5464f1ef47de(
                        EditRoomSceneFormModel5464f1ef47deEvent event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel5464f1ef47de: event.value));
                          }
                      FutureOr<void> _onFormMetaData5cace9f4544d(
                        EditRoomSceneFormMetaData5cace9f4544dEvent event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData5cace9f4544d: event.value));
                          }
                      FutureOr<void> _onFormHeaderData8c2f89306157(
                        EditRoomSceneFormHeaderData8c2f89306157Event event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData8c2f89306157: event.value));
                          }
                      FutureOr<void> _onFormInputData01A23C3256067C74ACE2FDC4933C90BA(
                        EditRoomSceneFormInputData01A23C3256067C74ACE2FDC4933C90BAEvent event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A23C3256067C74ACE2FDC4933C90BA: event.value));
                          }
                      FutureOr<void> _onFormHeaderData450471ce8172(
                        EditRoomSceneFormHeaderData450471ce8172Event event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData450471ce8172: event.value));
                          }
                      FutureOr<void> _onFormMetaDataBd16aeadfce5(
                        EditRoomSceneFormMetaDataBd16aeadfce5Event event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataBd16aeadfce5: event.value));
                          }
                      FutureOr<void> _onFormModel493c355a9dd5(
                        EditRoomSceneFormModel493c355a9dd5Event event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel493c355a9dd5: event.value));
                          }
                      FutureOr<void> _onDefaultDropdownState(
                        EditRoomSceneDefaultDropdownStateEvent event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(defaultDropdownState: event.value));
                          }
                      FutureOr<void> _onDefaultDropdownState01A1A61194797B92920CA58D345CD139(
                        EditRoomSceneDefaultDropdownState01A1A61194797B92920CA58D345CD139Event event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(defaultDropdownState01A1A61194797B92920CA58D345CD139: event.value));
                          }
                      FutureOr<void> _onDefaultDropdownState01A1A6119EA47AD794A373E6F807C6DC(
                        EditRoomSceneDefaultDropdownState01A1A6119EA47AD794A373E6F807C6DCEvent event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(defaultDropdownState01A1A6119EA47AD794A373E6F807C6DC: event.value));
                          }
                      FutureOr<void> _onDefaultDropdownState01A1A611E82C7440B30A4DADEE1D094D(
                        EditRoomSceneDefaultDropdownState01A1A611E82C7440B30A4DADEE1D094DEvent event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(defaultDropdownState01A1A611E82C7440B30A4DADEE1D094D: event.value));
                          }
                      FutureOr<void> _onDefaultDropdownState01A1E99B8BD272C3A1BC61A94BAC48C4(
                        EditRoomSceneDefaultDropdownState01A1E99B8BD272C3A1BC61A94BAC48C4Event event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(defaultDropdownState01A1E99B8BD272C3A1BC61A94BAC48C4: event.value));
                          }
                      FutureOr<void> _onFormInputData01A23BECB70877DBB6AF6C7434D4D514(
                        EditRoomSceneFormInputData01A23BECB70877DBB6AF6C7434D4D514Event event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A23BECB70877DBB6AF6C7434D4D514: event.value));
                          }
                      FutureOr<void> _onFormMetaDataC484f78bdafc(
                        EditRoomSceneFormMetaDataC484f78bdafcEvent event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataC484f78bdafc: event.value));
                          }
                      FutureOr<void> _onFormHeaderData61bceb28617d(
                        EditRoomSceneFormHeaderData61bceb28617dEvent event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData61bceb28617d: event.value));
                          }
                      FutureOr<void> _onFormModel715aaaf750d1(
                        EditRoomSceneFormModel715aaaf750d1Event event,
                        Emitter<EditRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel715aaaf750d1: event.value));
                          }

                          FutureOr<void> _onTrigger350c6aba8b634b9cFormSubmit(
                            EditRoomSceneTrigger350c6aba8b634b9cFormSubmitEvent event,
                            Emitter<EditRoomSceneState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger01A19FF112B9706CBB2C40C0098A539DFormSubmit(
                            EditRoomSceneTrigger01A19FF112B9706CBB2C40C0098A539DFormSubmitEvent event,
                            Emitter<EditRoomSceneState> emit,
                              ) async {
                                      var l_toast = di<AppBloc>().state.toast;
  dynamic roomsIdResult;
        roomsIdResult = await RoomsIdUseCase(repository: RoomsIdRepositoryImpl()).call(
          {
          "name": state.formInputData01A1A0F6BA2A722EBD63C4DB1E14DBCE?['name'],
          "code": state.formInputData01A1A0F6BA2A722EBD63C4DB1E14DBCE?['code'],
          "floor": state.formInputData01A1A0F6BA2A722EBD63C4DB1E14DBCE?['floor'],
          "sort_order": 0,
          "is_active": state.formInputData01A1A0F6BA2A722EBD63C4DB1E14DBCE?['room_status']
        },
          headers: {
              "Content-Type": "application/json",
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/rooms/${di<AppBloc>().state.selectedRoomForEdit?.id}",
        );
      if (((((roomsIdResult?.statusCode ?? qJsonPath((roomsIdResult.dataOrNull as dynamic), const <Object>['statusCode']))) ?? 0) >= 200)) {
      if (((qJsonPath((roomsIdResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_toast = (di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((roomsIdResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((roomsIdResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      di.get<AppRouter>().toNamed('room-list', data: {"allowBackNavigation":true});
      }
      }
      else {
        l_toast = ((di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((roomsIdResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((roomsIdResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        )).copyWith(
          msg: (qJsonPath((roomsIdResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((roomsIdResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      }
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
 }
                          FutureOr<void> _onTrigger01A1A05837EC7ACEA303C69BD33E1A09OnClick(
                            EditRoomSceneTrigger01A1A05837EC7ACEA303C69BD33E1A09OnClickEvent event,
                            Emitter<EditRoomSceneState> emit,
                              ) {
                                    emitEffect(UiEffect.formSubmit(formId: 'c4072195a370485a'));
 }
                          FutureOr<void> _onTrigger01A1A058F5ED7DDF82F6D6287C81281BOnClick(
                            EditRoomSceneTrigger01A1A058F5ED7DDF82F6D6287C81281BOnClickEvent event,
                            Emitter<EditRoomSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger01A1A0592D867F4B9F407A25BB1708F9OnClick(
                            EditRoomSceneTrigger01A1A0592D867F4B9F407A25BB1708F9OnClickEvent event,
                            Emitter<EditRoomSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger01A1A0C386147053A841DD4EA4B76501OnClick(
                            EditRoomSceneTrigger01A1A0C386147053A841DD4EA4B76501OnClickEvent event,
                            Emitter<EditRoomSceneState> emit,
                              ) async {
                                dynamic categoriesIdResult;
        categoriesIdResult = await CategoriesIdUseCase(repository: CategoriesIdRepositoryImpl()).call(
          {},
          headers: {
              "Authorization": "Bearer {{token}}"
            },
          dynamicUrl: null,
        );
      if (categoriesIdResult?.isSuccess == true) {
      } else {
      }
 }
                          FutureOr<void> _onTrigger01A1A13C1190738A89E8E52814BA1A70OnClick(
                            EditRoomSceneTrigger01A1A13C1190738A89E8E52814BA1A70OnClickEvent event,
                            Emitter<EditRoomSceneState> emit,
                              ) {
                                    emitEffect(UiEffect.formSubmit(formId: '350c6aba8b634b9c'));
 }
                          FutureOr<void> _onTrigger01A1A13C7D6878E0962C56302738CD50OnClick(
                            EditRoomSceneTrigger01A1A13C7D6878E0962C56302738CD50OnClickEvent event,
                            Emitter<EditRoomSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger01A1A17FBA7072E89F62E41CF78BA0EEOnClick(
                            EditRoomSceneTrigger01A1A17FBA7072E89F62E41CF78BA0EEOnClickEvent event,
                            Emitter<EditRoomSceneState> emit,
                              ) {
                                    emitEffect(UiEffect.dialog(componentId: '01A1A0D8A40B7F2BB80554F10F0BDEE4', payload: {'deleteId': di<AppBloc>().state.selectedRoomForEdit?.id?.toString() ?? '', 'actionName': "Delete room", 'routeName': "rooms"}));
 }
                          FutureOr<void> _onTrigger01A1A1B2B73572ECB71D01C2DD45C624FormSubmit(
                            EditRoomSceneTrigger01A1A1B2B73572ECB71D01C2DD45C624FormSubmitEvent event,
                            Emitter<EditRoomSceneState> emit,
                              ) {
                               }


                                  }

