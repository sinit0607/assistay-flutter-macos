import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:qlib/qlib.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/service_requests_post_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/service_requests_post_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_router/app_router.dart';
import 'package:kuick_studio_export_flutter/state/pages/new_request/new_request_bloc.dart';

part 'new_request_scene_event.dart';
part 'new_request_scene_state.dart';

class NewRequestSceneBloc extends Bloc<NewRequestSceneEvent,
  NewRequestSceneState>
  with ClosedBlocGuard<NewRequestSceneEvent, NewRequestSceneState>,
    QEffectEmitter<NewRequestSceneEvent, NewRequestSceneState> {
    final NewRequestBloc pageBloc;

      NewRequestSceneBloc({
      
      required this.pageBloc,
      }) : super(NewRequestSceneState.initial()) {
      
          on<NewRequestSceneFormInputDataEvent>(_onFormInputData);
          on<NewRequestSceneFormModelEvent>(_onFormModel);
          on<NewRequestSceneFormMetaDataEvent>(_onFormMetaData);
          on<NewRequestSceneFormHeaderDataEvent>(_onFormHeaderData);
          on<NewRequestSceneFormInputData01A1811DE2367E9CBBFAE08FEA87ED92Event>(_onFormInputData01A1811DE2367E9CBBFAE08FEA87ED92);
          on<NewRequestSceneFormMetaDataA01afc675f68Event>(_onFormMetaDataA01afc675f68);
          on<NewRequestSceneFormModelBd1e5effeb59Event>(_onFormModelBd1e5effeb59);
          on<NewRequestSceneFormHeaderDataF60020cd5f95Event>(_onFormHeaderDataF60020cd5f95);
          on<NewRequestSceneFormModel7643976b885fEvent>(_onFormModel7643976b885f);
          on<NewRequestSceneFormMetaData80ebf66c71d9Event>(_onFormMetaData80ebf66c71d9);
          on<NewRequestSceneFormHeaderDataF565200a5604Event>(_onFormHeaderDataF565200a5604);
          on<NewRequestSceneFormInputData01A186AB040077FABE3BC733BE9F5A72Event>(_onFormInputData01A186AB040077FABE3BC733BE9F5A72);
          on<NewRequestSceneFormInputData01A186AB82BD7CB18A13E239DE81806EEvent>(_onFormInputData01A186AB82BD7CB18A13E239DE81806E);
          on<NewRequestSceneFormMetaDataB675f2410376Event>(_onFormMetaDataB675f2410376);
          on<NewRequestSceneFormHeaderData3115312c3380Event>(_onFormHeaderData3115312c3380);
          on<NewRequestSceneFormModelE117dad4494dEvent>(_onFormModelE117dad4494d);
          on<NewRequestSceneFormMetaData56dcb4568300Event>(_onFormMetaData56dcb4568300);
          on<NewRequestSceneFormInputData01A186AC0BDD745992A43457AE622761Event>(_onFormInputData01A186AC0BDD745992A43457AE622761);
          on<NewRequestSceneFormModelCa2ec32788d8Event>(_onFormModelCa2ec32788d8);
          on<NewRequestSceneFormHeaderDataCffd7f5022f4Event>(_onFormHeaderDataCffd7f5022f4);
          on<NewRequestSceneFormInputData01A18703B062768FBA73E3AF7B4518CDEvent>(_onFormInputData01A18703B062768FBA73E3AF7B4518CD);
          on<NewRequestSceneFormHeaderDataF9c33376d601Event>(_onFormHeaderDataF9c33376d601);
          on<NewRequestSceneFormModel2fa779d21435Event>(_onFormModel2fa779d21435);
          on<NewRequestSceneFormMetaDataB5a6886fd959Event>(_onFormMetaDataB5a6886fd959);
          on<NewRequestSceneFormHeaderData6746a51ad0b4Event>(_onFormHeaderData6746a51ad0b4);
          on<NewRequestSceneFormModelF8a2c46909c5Event>(_onFormModelF8a2c46909c5);
          on<NewRequestSceneFormMetaData82c099c6df22Event>(_onFormMetaData82c099c6df22);
          on<NewRequestSceneFormInputData01A1E3E8C49E777BA61680ACE15D16BAEvent>(_onFormInputData01A1E3E8C49E777BA61680ACE15D16BA);
            on<NewRequestSceneTrigger1fa4413702a546caOnClickEvent>(_onTrigger1fa4413702a546caOnClick);
            on<NewRequestSceneTrigger5592d6a950204075FormSubmitEvent>(_onTrigger5592d6a950204075FormSubmit);
            on<NewRequestSceneTrigger880235f26bc14da6OnClickEvent>(_onTrigger880235f26bc14da6OnClick);
            on<NewRequestSceneTriggercacb6af615e1433aOnClickEvent>(_onTriggercacb6af615e1433aOnClick);
            on<NewRequestSceneTriggerd40ec07b617c426eOnClickEvent>(_onTriggerd40ec07b617c426eOnClick);
            on<NewRequestSceneTriggereaefd88a59a6485bFormSubmitEvent>(_onTriggereaefd88a59a6485bFormSubmit);
            on<NewRequestSceneTrigger01A187034FFA73A48A6413AC0283EA57OnClickEvent>(_onTrigger01A187034FFA73A48A6413AC0283EA57OnClick);
                }



                      FutureOr<void> _onFormInputData(
                        NewRequestSceneFormInputDataEvent event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData: event.value));
                          }
                      FutureOr<void> _onFormModel(
                        NewRequestSceneFormModelEvent event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel: event.value));
                          }
                      FutureOr<void> _onFormMetaData(
                        NewRequestSceneFormMetaDataEvent event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData: event.value));
                          }
                      FutureOr<void> _onFormHeaderData(
                        NewRequestSceneFormHeaderDataEvent event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData: event.value));
                          }
                      FutureOr<void> _onFormInputData01A1811DE2367E9CBBFAE08FEA87ED92(
                        NewRequestSceneFormInputData01A1811DE2367E9CBBFAE08FEA87ED92Event event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A1811DE2367E9CBBFAE08FEA87ED92: event.value));
                          }
                      FutureOr<void> _onFormMetaDataA01afc675f68(
                        NewRequestSceneFormMetaDataA01afc675f68Event event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataA01afc675f68: event.value));
                          }
                      FutureOr<void> _onFormModelBd1e5effeb59(
                        NewRequestSceneFormModelBd1e5effeb59Event event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formModelBd1e5effeb59: event.value));
                          }
                      FutureOr<void> _onFormHeaderDataF60020cd5f95(
                        NewRequestSceneFormHeaderDataF60020cd5f95Event event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderDataF60020cd5f95: event.value));
                          }
                      FutureOr<void> _onFormModel7643976b885f(
                        NewRequestSceneFormModel7643976b885fEvent event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel7643976b885f: event.value));
                          }
                      FutureOr<void> _onFormMetaData80ebf66c71d9(
                        NewRequestSceneFormMetaData80ebf66c71d9Event event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData80ebf66c71d9: event.value));
                          }
                      FutureOr<void> _onFormHeaderDataF565200a5604(
                        NewRequestSceneFormHeaderDataF565200a5604Event event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderDataF565200a5604: event.value));
                          }
                      FutureOr<void> _onFormInputData01A186AB040077FABE3BC733BE9F5A72(
                        NewRequestSceneFormInputData01A186AB040077FABE3BC733BE9F5A72Event event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A186AB040077FABE3BC733BE9F5A72: event.value));
                          }
                      FutureOr<void> _onFormInputData01A186AB82BD7CB18A13E239DE81806E(
                        NewRequestSceneFormInputData01A186AB82BD7CB18A13E239DE81806EEvent event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A186AB82BD7CB18A13E239DE81806E: event.value));
                          }
                      FutureOr<void> _onFormMetaDataB675f2410376(
                        NewRequestSceneFormMetaDataB675f2410376Event event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataB675f2410376: event.value));
                          }
                      FutureOr<void> _onFormHeaderData3115312c3380(
                        NewRequestSceneFormHeaderData3115312c3380Event event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData3115312c3380: event.value));
                          }
                      FutureOr<void> _onFormModelE117dad4494d(
                        NewRequestSceneFormModelE117dad4494dEvent event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formModelE117dad4494d: event.value));
                          }
                      FutureOr<void> _onFormMetaData56dcb4568300(
                        NewRequestSceneFormMetaData56dcb4568300Event event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData56dcb4568300: event.value));
                          }
                      FutureOr<void> _onFormInputData01A186AC0BDD745992A43457AE622761(
                        NewRequestSceneFormInputData01A186AC0BDD745992A43457AE622761Event event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A186AC0BDD745992A43457AE622761: event.value));
                          }
                      FutureOr<void> _onFormModelCa2ec32788d8(
                        NewRequestSceneFormModelCa2ec32788d8Event event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formModelCa2ec32788d8: event.value));
                          }
                      FutureOr<void> _onFormHeaderDataCffd7f5022f4(
                        NewRequestSceneFormHeaderDataCffd7f5022f4Event event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderDataCffd7f5022f4: event.value));
                          }
                      FutureOr<void> _onFormInputData01A18703B062768FBA73E3AF7B4518CD(
                        NewRequestSceneFormInputData01A18703B062768FBA73E3AF7B4518CDEvent event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A18703B062768FBA73E3AF7B4518CD: event.value));
                          }
                      FutureOr<void> _onFormHeaderDataF9c33376d601(
                        NewRequestSceneFormHeaderDataF9c33376d601Event event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderDataF9c33376d601: event.value));
                          }
                      FutureOr<void> _onFormModel2fa779d21435(
                        NewRequestSceneFormModel2fa779d21435Event event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel2fa779d21435: event.value));
                          }
                      FutureOr<void> _onFormMetaDataB5a6886fd959(
                        NewRequestSceneFormMetaDataB5a6886fd959Event event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataB5a6886fd959: event.value));
                          }
                      FutureOr<void> _onFormHeaderData6746a51ad0b4(
                        NewRequestSceneFormHeaderData6746a51ad0b4Event event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData6746a51ad0b4: event.value));
                          }
                      FutureOr<void> _onFormModelF8a2c46909c5(
                        NewRequestSceneFormModelF8a2c46909c5Event event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formModelF8a2c46909c5: event.value));
                          }
                      FutureOr<void> _onFormMetaData82c099c6df22(
                        NewRequestSceneFormMetaData82c099c6df22Event event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData82c099c6df22: event.value));
                          }
                      FutureOr<void> _onFormInputData01A1E3E8C49E777BA61680ACE15D16BA(
                        NewRequestSceneFormInputData01A1E3E8C49E777BA61680ACE15D16BAEvent event,
                        Emitter<NewRequestSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A1E3E8C49E777BA61680ACE15D16BA: event.value));
                          }

                          FutureOr<void> _onTrigger1fa4413702a546caOnClick(
                            NewRequestSceneTrigger1fa4413702a546caOnClickEvent event,
                            Emitter<NewRequestSceneState> emit,
                              ) {
                                      var l_quickOptions = pageBloc.state.quickOptions;
      if (((event.item?.is_selected).toString() == (true).toString())) {
        l_quickOptions = (() {
        final list = List<NewRequestQuickOptions>.from(l_quickOptions);
        if (list.length > (event.itemIndex ?? 0)) {
          list[(event.itemIndex ?? 0)] = list[(event.itemIndex ?? 0)].copyWith(is_selected: ("false")?.toString() ?? '');
        }
        return list;
      })();
        pageBloc.add(NewRequestQuickOptionsEvent(l_quickOptions));
      }
      else {
        l_quickOptions = (() {
        final list = List<NewRequestQuickOptions>.from((() {
        final list = List<NewRequestQuickOptions>.from(l_quickOptions);
        if (list.length > (event.itemIndex ?? 0)) {
          list[(event.itemIndex ?? 0)] = list[(event.itemIndex ?? 0)].copyWith(is_selected: ("false")?.toString() ?? '');
        }
        return list;
      })());
        if (list.length > (event.itemIndex ?? 0)) {
          list[(event.itemIndex ?? 0)] = list[(event.itemIndex ?? 0)].copyWith(is_selected: ("true")?.toString() ?? '');
        }
        return list;
      })();
        pageBloc.add(NewRequestQuickOptionsEvent(l_quickOptions));
      }
 }
                          FutureOr<void> _onTrigger5592d6a950204075FormSubmit(
                            NewRequestSceneTrigger5592d6a950204075FormSubmitEvent event,
                            Emitter<NewRequestSceneState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger880235f26bc14da6OnClick(
                            NewRequestSceneTrigger880235f26bc14da6OnClickEvent event,
                            Emitter<NewRequestSceneState> emit,
                              ) {
                                    emitEffect(UiEffect.formSubmit(formId: 'eaefd88a59a6485b'));
      di.get<AppRouter>().toNamed('request-sent', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTriggercacb6af615e1433aOnClick(
                            NewRequestSceneTriggercacb6af615e1433aOnClickEvent event,
                            Emitter<NewRequestSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTriggerd40ec07b617c426eOnClick(
                            NewRequestSceneTriggerd40ec07b617c426eOnClickEvent event,
                            Emitter<NewRequestSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTriggereaefd88a59a6485bFormSubmit(
                            NewRequestSceneTriggereaefd88a59a6485bFormSubmitEvent event,
                            Emitter<NewRequestSceneState> emit,
                              ) async {
                                  emit(state.copyWith(formInputData01A186AB040077FABE3BC733BE9F5A72: Map<String, dynamic>.from(state.formInputData01A186AB040077FABE3BC733BE9F5A72)..addAll(QFormManager().getFormData('eaefd88a59a6485b'))));
        var l_newReqId = di<AppBloc>().state.newReqId;
        var l_reqDetailsClickedId = di<AppBloc>().state.reqDetailsClickedId;
        var l_toast = di<AppBloc>().state.toast;
  dynamic serviceRequestsPostResult;
        serviceRequestsPostResult = await ServiceRequestsPostUseCase(repository: ServiceRequestsPostRepositoryImpl()).call(
          {
          "room_id": di<AppBloc>().state.selectedRoom?.id,
          "category_id": di<AppBloc>().state.selectedCategory?.id,
          "note": state.formInputData01A186AB040077FABE3BC733BE9F5A72?['note']
        },
          headers: {
              "Content-Type": "application/json",
              "Authorization": "Bearer ${di<AppBloc>().state.token}",
              "Cache-Control": "no-cache",
              "User-Agent": "KuickStudio/1.0",
              "Accept": "*/*",
              "Accept-Encoding": "gzip, deflate, br",
              "Connection": "keep-alive"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/service/requests",
        );
      if ((((serviceRequestsPostResult?.statusCode ?? qJsonPath((serviceRequestsPostResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString()) || (((serviceRequestsPostResult?.statusCode ?? qJsonPath((serviceRequestsPostResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (201).toString())) {
      if (((qJsonPath((serviceRequestsPostResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_newReqId = (qJsonPath((serviceRequestsPostResult.dataOrNull as dynamic), const <Object>['data', 'data']))?.toString() ?? '';
        di<AppBloc>().add(AppNewReqIdEvent(l_newReqId));
        l_reqDetailsClickedId = (qJsonPath((serviceRequestsPostResult.dataOrNull as dynamic), const <Object>['data', 'data']))?.toString() ?? '';
        di<AppBloc>().add(AppReqDetailsClickedIdEvent(l_reqDetailsClickedId));
      }
      }
        l_toast = (di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((serviceRequestsPostResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((serviceRequestsPostResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
 }
                          FutureOr<void> _onTrigger01A187034FFA73A48A6413AC0283EA57OnClick(
                            NewRequestSceneTrigger01A187034FFA73A48A6413AC0283EA57OnClickEvent event,
                            Emitter<NewRequestSceneState> emit,
                              ) {
                                    emitEffect(UiEffect.formSubmit(formId: 'eaefd88a59a6485b'));
      di.get<AppRouter>().toNamed('request-sent', data: {"allowBackNavigation":true});
 }


                                  }

