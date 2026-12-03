import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:kuick_studio_export_flutter/state/pages/edit_service_scene/models/edit_service_scene_default_dropdown_state.dart';
import 'package:qlib/qlib.dart';
export 'package:kuick_studio_export_flutter/state/pages/edit_service_scene/models/edit_service_scene_default_dropdown_state.dart';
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

part 'edit_service_scene_event.dart';
part 'edit_service_scene_state.dart';

class EditServiceSceneBloc extends Bloc<EditServiceSceneEvent,
  EditServiceSceneState>
  with ClosedBlocGuard<EditServiceSceneEvent, EditServiceSceneState>,
    QEffectEmitter<EditServiceSceneEvent, EditServiceSceneState> {

      EditServiceSceneBloc() : super(EditServiceSceneState.initial()) {
      
          on<EditServiceSceneFormMetaDataEvent>(_onFormMetaData);
          on<EditServiceSceneFormModelEvent>(_onFormModel);
          on<EditServiceSceneFormInputDataEvent>(_onFormInputData);
          on<EditServiceSceneFormHeaderDataEvent>(_onFormHeaderData);
          on<EditServiceSceneFormModel8ee81d173a45Event>(_onFormModel8ee81d173a45);
          on<EditServiceSceneFormInputData01A19B23A31A78E0AD77258240778FCAEvent>(_onFormInputData01A19B23A31A78E0AD77258240778FCA);
          on<EditServiceSceneFormHeaderData624552108b98Event>(_onFormHeaderData624552108b98);
          on<EditServiceSceneFormMetaData982d8cab0c57Event>(_onFormMetaData982d8cab0c57);
          on<EditServiceSceneFormInputData01A19B23F8D170D296A52A72D4861F10Event>(_onFormInputData01A19B23F8D170D296A52A72D4861F10);
          on<EditServiceSceneFormHeaderDataAe42fffae81bEvent>(_onFormHeaderDataAe42fffae81b);
          on<EditServiceSceneFormModel08d5a918c5ffEvent>(_onFormModel08d5a918c5ff);
          on<EditServiceSceneFormMetaData2a85bb86e570Event>(_onFormMetaData2a85bb86e570);
          on<EditServiceSceneFormInputData01A19FF097EE7FA4BD6FBB12AA143BDAEvent>(_onFormInputData01A19FF097EE7FA4BD6FBB12AA143BDA);
          on<EditServiceSceneFormModelE80c6a1866b7Event>(_onFormModelE80c6a1866b7);
          on<EditServiceSceneFormMetaData04e5e86bb5a3Event>(_onFormMetaData04e5e86bb5a3);
          on<EditServiceSceneFormHeaderData137b115c0df4Event>(_onFormHeaderData137b115c0df4);
          on<EditServiceSceneFormHeaderData17f8d33245b4Event>(_onFormHeaderData17f8d33245b4);
          on<EditServiceSceneFormInputData01A1A0E240437C918CF3B6C7D5EC6FF4Event>(_onFormInputData01A1A0E240437C918CF3B6C7D5EC6FF4);
          on<EditServiceSceneFormMetaData8e8b19921102Event>(_onFormMetaData8e8b19921102);
          on<EditServiceSceneFormModel2e01b0c26982Event>(_onFormModel2e01b0c26982);
          on<EditServiceSceneFormModel420957439ba1Event>(_onFormModel420957439ba1);
          on<EditServiceSceneFormInputData01A1A0F71E517075B060BDAB5AE43583Event>(_onFormInputData01A1A0F71E517075B060BDAB5AE43583);
          on<EditServiceSceneFormMetaDataE5f6864cc794Event>(_onFormMetaDataE5f6864cc794);
          on<EditServiceSceneFormHeaderDataCb503e7a5712Event>(_onFormHeaderDataCb503e7a5712);
          on<EditServiceSceneFormInputData01A1A0F73CE2703EAB3713FE32A1A47BEvent>(_onFormInputData01A1A0F73CE2703EAB3713FE32A1A47B);
          on<EditServiceSceneFormMetaData28f486d8ffa2Event>(_onFormMetaData28f486d8ffa2);
          on<EditServiceSceneFormModel687499ba1031Event>(_onFormModel687499ba1031);
          on<EditServiceSceneFormHeaderData1c82930f8de1Event>(_onFormHeaderData1c82930f8de1);
          on<EditServiceSceneFormMetaDataAb18edd81ad7Event>(_onFormMetaDataAb18edd81ad7);
          on<EditServiceSceneFormInputData01A1A0F7C7EA753D8D2307C104B84534Event>(_onFormInputData01A1A0F7C7EA753D8D2307C104B84534);
          on<EditServiceSceneFormModelCd167ce51511Event>(_onFormModelCd167ce51511);
          on<EditServiceSceneFormHeaderData58762bc5c294Event>(_onFormHeaderData58762bc5c294);
          on<EditServiceSceneFormInputData01A1A0F7E90A72B791BFFAC73B723DAFEvent>(_onFormInputData01A1A0F7E90A72B791BFFAC73B723DAF);
          on<EditServiceSceneFormMetaDataD1b8355192f8Event>(_onFormMetaDataD1b8355192f8);
          on<EditServiceSceneFormModelC25a031717ffEvent>(_onFormModelC25a031717ff);
          on<EditServiceSceneFormHeaderDataFf2dc5b4cb34Event>(_onFormHeaderDataFf2dc5b4cb34);
          on<EditServiceSceneFormHeaderData7535f43b3a3eEvent>(_onFormHeaderData7535f43b3a3e);
          on<EditServiceSceneFormModelBb76a52c32a0Event>(_onFormModelBb76a52c32a0);
          on<EditServiceSceneFormMetaData3732b737447aEvent>(_onFormMetaData3732b737447a);
          on<EditServiceSceneFormInputData01A1A1892C84774EB8F1BB2853284D99Event>(_onFormInputData01A1A1892C84774EB8F1BB2853284D99);
          on<EditServiceSceneFormInputData01A23BFACF997F6A837F3E39A16BD712Event>(_onFormInputData01A23BFACF997F6A837F3E39A16BD712);
          on<EditServiceSceneFormHeaderData68ad61200769Event>(_onFormHeaderData68ad61200769);
          on<EditServiceSceneFormMetaData17542382dc21Event>(_onFormMetaData17542382dc21);
          on<EditServiceSceneFormModel1b2347ab20c3Event>(_onFormModel1b2347ab20c3);
          on<EditServiceSceneDefaultDropdownStateEvent>(_onDefaultDropdownState);
          on<EditServiceSceneDefaultDropdownState01A23BFD27C17841A26201C3894E107DEvent>(_onDefaultDropdownState01A23BFD27C17841A26201C3894E107D);
            on<EditServiceSceneTriggere1012bcf30204cb3FormSubmitEvent>(_onTriggere1012bcf30204cb3FormSubmit);
            on<EditServiceSceneTrigger01A19FF097FE7DC99242E0D283602F5FFormSubmitEvent>(_onTrigger01A19FF097FE7DC99242E0D283602F5FFormSubmit);
            on<EditServiceSceneTrigger01A1A05450B27A30AA344CAA5C24C320OnClickEvent>(_onTrigger01A1A05450B27A30AA344CAA5C24C320OnClick);
            on<EditServiceSceneTrigger01A1A05514B57E5184D575497BC25B50OnClickEvent>(_onTrigger01A1A05514B57E5184D575497BC25B50OnClick);
            on<EditServiceSceneTrigger01A1A0C5CEB67F45B724A71F48ABDA0AOnClickEvent>(_onTrigger01A1A0C5CEB67F45B724A71F48ABDA0AOnClick);
            on<EditServiceSceneTrigger01A1A0ED353E7529ACEB847FB56D82F6OnClickEvent>(_onTrigger01A1A0ED353E7529ACEB847FB56D82F6OnClick);
            on<EditServiceSceneTrigger01A1A183D44C71EC8466B37FCDCEB1C1OnClickEvent>(_onTrigger01A1A183D44C71EC8466B37FCDCEB1C1OnClick);
            on<EditServiceSceneTrigger01A19B5CFF5979E09C392E5067DB464AFormSubmitEvent>(_onTrigger01A19B5CFF5979E09C392E5067DB464AFormSubmit);
                }



                      FutureOr<void> _onFormMetaData(
                        EditServiceSceneFormMetaDataEvent event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData: event.value));
                          }
                      FutureOr<void> _onFormModel(
                        EditServiceSceneFormModelEvent event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel: event.value));
                          }
                      FutureOr<void> _onFormInputData(
                        EditServiceSceneFormInputDataEvent event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData: event.value));
                          }
                      FutureOr<void> _onFormHeaderData(
                        EditServiceSceneFormHeaderDataEvent event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData: event.value));
                          }
                      FutureOr<void> _onFormModel8ee81d173a45(
                        EditServiceSceneFormModel8ee81d173a45Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel8ee81d173a45: event.value));
                          }
                      FutureOr<void> _onFormInputData01A19B23A31A78E0AD77258240778FCA(
                        EditServiceSceneFormInputData01A19B23A31A78E0AD77258240778FCAEvent event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A19B23A31A78E0AD77258240778FCA: event.value));
                          }
                      FutureOr<void> _onFormHeaderData624552108b98(
                        EditServiceSceneFormHeaderData624552108b98Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData624552108b98: event.value));
                          }
                      FutureOr<void> _onFormMetaData982d8cab0c57(
                        EditServiceSceneFormMetaData982d8cab0c57Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData982d8cab0c57: event.value));
                          }
                      FutureOr<void> _onFormInputData01A19B23F8D170D296A52A72D4861F10(
                        EditServiceSceneFormInputData01A19B23F8D170D296A52A72D4861F10Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A19B23F8D170D296A52A72D4861F10: event.value));
                          }
                      FutureOr<void> _onFormHeaderDataAe42fffae81b(
                        EditServiceSceneFormHeaderDataAe42fffae81bEvent event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderDataAe42fffae81b: event.value));
                          }
                      FutureOr<void> _onFormModel08d5a918c5ff(
                        EditServiceSceneFormModel08d5a918c5ffEvent event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel08d5a918c5ff: event.value));
                          }
                      FutureOr<void> _onFormMetaData2a85bb86e570(
                        EditServiceSceneFormMetaData2a85bb86e570Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData2a85bb86e570: event.value));
                          }
                      FutureOr<void> _onFormInputData01A19FF097EE7FA4BD6FBB12AA143BDA(
                        EditServiceSceneFormInputData01A19FF097EE7FA4BD6FBB12AA143BDAEvent event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A19FF097EE7FA4BD6FBB12AA143BDA: event.value));
                          }
                      FutureOr<void> _onFormModelE80c6a1866b7(
                        EditServiceSceneFormModelE80c6a1866b7Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formModelE80c6a1866b7: event.value));
                          }
                      FutureOr<void> _onFormMetaData04e5e86bb5a3(
                        EditServiceSceneFormMetaData04e5e86bb5a3Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData04e5e86bb5a3: event.value));
                          }
                      FutureOr<void> _onFormHeaderData137b115c0df4(
                        EditServiceSceneFormHeaderData137b115c0df4Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData137b115c0df4: event.value));
                          }
                      FutureOr<void> _onFormHeaderData17f8d33245b4(
                        EditServiceSceneFormHeaderData17f8d33245b4Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData17f8d33245b4: event.value));
                          }
                      FutureOr<void> _onFormInputData01A1A0E240437C918CF3B6C7D5EC6FF4(
                        EditServiceSceneFormInputData01A1A0E240437C918CF3B6C7D5EC6FF4Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A1A0E240437C918CF3B6C7D5EC6FF4: event.value));
                          }
                      FutureOr<void> _onFormMetaData8e8b19921102(
                        EditServiceSceneFormMetaData8e8b19921102Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData8e8b19921102: event.value));
                          }
                      FutureOr<void> _onFormModel2e01b0c26982(
                        EditServiceSceneFormModel2e01b0c26982Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel2e01b0c26982: event.value));
                          }
                      FutureOr<void> _onFormModel420957439ba1(
                        EditServiceSceneFormModel420957439ba1Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel420957439ba1: event.value));
                          }
                      FutureOr<void> _onFormInputData01A1A0F71E517075B060BDAB5AE43583(
                        EditServiceSceneFormInputData01A1A0F71E517075B060BDAB5AE43583Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A1A0F71E517075B060BDAB5AE43583: event.value));
                          }
                      FutureOr<void> _onFormMetaDataE5f6864cc794(
                        EditServiceSceneFormMetaDataE5f6864cc794Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataE5f6864cc794: event.value));
                          }
                      FutureOr<void> _onFormHeaderDataCb503e7a5712(
                        EditServiceSceneFormHeaderDataCb503e7a5712Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderDataCb503e7a5712: event.value));
                          }
                      FutureOr<void> _onFormInputData01A1A0F73CE2703EAB3713FE32A1A47B(
                        EditServiceSceneFormInputData01A1A0F73CE2703EAB3713FE32A1A47BEvent event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A1A0F73CE2703EAB3713FE32A1A47B: event.value));
                          }
                      FutureOr<void> _onFormMetaData28f486d8ffa2(
                        EditServiceSceneFormMetaData28f486d8ffa2Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData28f486d8ffa2: event.value));
                          }
                      FutureOr<void> _onFormModel687499ba1031(
                        EditServiceSceneFormModel687499ba1031Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel687499ba1031: event.value));
                          }
                      FutureOr<void> _onFormHeaderData1c82930f8de1(
                        EditServiceSceneFormHeaderData1c82930f8de1Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData1c82930f8de1: event.value));
                          }
                      FutureOr<void> _onFormMetaDataAb18edd81ad7(
                        EditServiceSceneFormMetaDataAb18edd81ad7Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataAb18edd81ad7: event.value));
                          }
                      FutureOr<void> _onFormInputData01A1A0F7C7EA753D8D2307C104B84534(
                        EditServiceSceneFormInputData01A1A0F7C7EA753D8D2307C104B84534Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A1A0F7C7EA753D8D2307C104B84534: event.value));
                          }
                      FutureOr<void> _onFormModelCd167ce51511(
                        EditServiceSceneFormModelCd167ce51511Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formModelCd167ce51511: event.value));
                          }
                      FutureOr<void> _onFormHeaderData58762bc5c294(
                        EditServiceSceneFormHeaderData58762bc5c294Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData58762bc5c294: event.value));
                          }
                      FutureOr<void> _onFormInputData01A1A0F7E90A72B791BFFAC73B723DAF(
                        EditServiceSceneFormInputData01A1A0F7E90A72B791BFFAC73B723DAFEvent event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A1A0F7E90A72B791BFFAC73B723DAF: event.value));
                          }
                      FutureOr<void> _onFormMetaDataD1b8355192f8(
                        EditServiceSceneFormMetaDataD1b8355192f8Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataD1b8355192f8: event.value));
                          }
                      FutureOr<void> _onFormModelC25a031717ff(
                        EditServiceSceneFormModelC25a031717ffEvent event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formModelC25a031717ff: event.value));
                          }
                      FutureOr<void> _onFormHeaderDataFf2dc5b4cb34(
                        EditServiceSceneFormHeaderDataFf2dc5b4cb34Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderDataFf2dc5b4cb34: event.value));
                          }
                      FutureOr<void> _onFormHeaderData7535f43b3a3e(
                        EditServiceSceneFormHeaderData7535f43b3a3eEvent event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData7535f43b3a3e: event.value));
                          }
                      FutureOr<void> _onFormModelBb76a52c32a0(
                        EditServiceSceneFormModelBb76a52c32a0Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formModelBb76a52c32a0: event.value));
                          }
                      FutureOr<void> _onFormMetaData3732b737447a(
                        EditServiceSceneFormMetaData3732b737447aEvent event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData3732b737447a: event.value));
                          }
                      FutureOr<void> _onFormInputData01A1A1892C84774EB8F1BB2853284D99(
                        EditServiceSceneFormInputData01A1A1892C84774EB8F1BB2853284D99Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A1A1892C84774EB8F1BB2853284D99: event.value));
                          }
                      FutureOr<void> _onFormInputData01A23BFACF997F6A837F3E39A16BD712(
                        EditServiceSceneFormInputData01A23BFACF997F6A837F3E39A16BD712Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A23BFACF997F6A837F3E39A16BD712: event.value));
                          }
                      FutureOr<void> _onFormHeaderData68ad61200769(
                        EditServiceSceneFormHeaderData68ad61200769Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData68ad61200769: event.value));
                          }
                      FutureOr<void> _onFormMetaData17542382dc21(
                        EditServiceSceneFormMetaData17542382dc21Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData17542382dc21: event.value));
                          }
                      FutureOr<void> _onFormModel1b2347ab20c3(
                        EditServiceSceneFormModel1b2347ab20c3Event event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel1b2347ab20c3: event.value));
                          }
                      FutureOr<void> _onDefaultDropdownState(
                        EditServiceSceneDefaultDropdownStateEvent event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(defaultDropdownState: event.value));
                          }
                      FutureOr<void> _onDefaultDropdownState01A23BFD27C17841A26201C3894E107D(
                        EditServiceSceneDefaultDropdownState01A23BFD27C17841A26201C3894E107DEvent event,
                        Emitter<EditServiceSceneState> emit,
                          ) {
                          emit(state.copyWith(defaultDropdownState01A23BFD27C17841A26201C3894E107D: event.value));
                          }

                          FutureOr<void> _onTriggere1012bcf30204cb3FormSubmit(
                            EditServiceSceneTriggere1012bcf30204cb3FormSubmitEvent event,
                            Emitter<EditServiceSceneState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger01A19FF097FE7DC99242E0D283602F5FFormSubmit(
                            EditServiceSceneTrigger01A19FF097FE7DC99242E0D283602F5FFormSubmitEvent event,
                            Emitter<EditServiceSceneState> emit,
                              ) async {
                                      var l_toast = di<AppBloc>().state.toast;
  dynamic categoriesIdPatchResult;
        categoriesIdPatchResult = await CategoriesIdPatchUseCase(repository: CategoriesIdPatchRepositoryImpl()).call(
          {
          "name": state.formInputData01A1A1892C84774EB8F1BB2853284D99?['name'],
          "icon": state.formInputData01A1A1892C84774EB8F1BB2853284D99?['icon'],
          "color": state.formInputData01A1A1892C84774EB8F1BB2853284D99?['color'],
          "sort_order": 0,
          "is_active": state.formInputData01A1A1892C84774EB8F1BB2853284D99?['availability']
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
                            EditServiceSceneTrigger01A1A05450B27A30AA344CAA5C24C320OnClickEvent event,
                            Emitter<EditServiceSceneState> emit,
                              ) {
                                    emitEffect(UiEffect.formSubmit(formId: '3b8c7886516a493f'));
      di.get<AppRouter>().toNamed('servives-list', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger01A1A05514B57E5184D575497BC25B50OnClick(
                            EditServiceSceneTrigger01A1A05514B57E5184D575497BC25B50OnClickEvent event,
                            Emitter<EditServiceSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger01A1A0C5CEB67F45B724A71F48ABDA0AOnClick(
                            EditServiceSceneTrigger01A1A0C5CEB67F45B724A71F48ABDA0AOnClickEvent event,
                            Emitter<EditServiceSceneState> emit,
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
                            EditServiceSceneTrigger01A1A0ED353E7529ACEB847FB56D82F6OnClickEvent event,
                            Emitter<EditServiceSceneState> emit,
                              ) {
                                    emitEffect(UiEffect.dialog(componentId: '01A1A0D8A40B7F2BB80554F10F0BDEE4', payload: {'deleteId': di<AppBloc>().state.selectedServiceForEdit?.id?.toString() ?? '', 'actionName': "Delete categories", 'routeName': "categories"}));
 }
                          FutureOr<void> _onTrigger01A1A183D44C71EC8466B37FCDCEB1C1OnClick(
                            EditServiceSceneTrigger01A1A183D44C71EC8466B37FCDCEB1C1OnClickEvent event,
                            Emitter<EditServiceSceneState> emit,
                              ) {
                                    emitEffect(UiEffect.formSubmit(formId: 'e1012bcf30204cb3'));
 }
                          FutureOr<void> _onTrigger01A19B5CFF5979E09C392E5067DB464AFormSubmit(
                            EditServiceSceneTrigger01A19B5CFF5979E09C392E5067DB464AFormSubmitEvent event,
                            Emitter<EditServiceSceneState> emit,
                              ) {
                               }


                                  }

