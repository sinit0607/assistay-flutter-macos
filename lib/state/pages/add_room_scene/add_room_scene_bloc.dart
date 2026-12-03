import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:kuick_studio_export_flutter/state/pages/add_room_scene/models/add_room_scene_default_dropdown_state.dart';
import 'package:qlib/qlib.dart';
export 'package:kuick_studio_export_flutter/state/pages/add_room_scene/models/add_room_scene_default_dropdown_state.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/admin_rooms_post_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/admin_rooms_post_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'add_room_scene_event.dart';
part 'add_room_scene_state.dart';

class AddRoomSceneBloc extends Bloc<AddRoomSceneEvent,
  AddRoomSceneState>
  with ClosedBlocGuard<AddRoomSceneEvent, AddRoomSceneState>,
    QEffectEmitter<AddRoomSceneEvent, AddRoomSceneState> {

      AddRoomSceneBloc() : super(AddRoomSceneState.initial()) {
      
          on<AddRoomSceneFormInputDataEvent>(_onFormInputData);
          on<AddRoomSceneFormMetaDataEvent>(_onFormMetaData);
          on<AddRoomSceneFormHeaderDataEvent>(_onFormHeaderData);
          on<AddRoomSceneFormModelEvent>(_onFormModel);
          on<AddRoomSceneFormHeaderData2386ed51b51dEvent>(_onFormHeaderData2386ed51b51d);
          on<AddRoomSceneFormInputData01A19CC255EC7CFBA7DFB95D5FFE904BEvent>(_onFormInputData01A19CC255EC7CFBA7DFB95D5FFE904B);
          on<AddRoomSceneFormMetaData1d2fb012c07eEvent>(_onFormMetaData1d2fb012c07e);
          on<AddRoomSceneFormHeaderData0f39570b3cd0Event>(_onFormHeaderData0f39570b3cd0);
          on<AddRoomSceneFormModel2425a9e7fed6Event>(_onFormModel2425a9e7fed6);
          on<AddRoomSceneFormHeaderDataDf78181a08daEvent>(_onFormHeaderDataDf78181a08da);
          on<AddRoomSceneFormModel7a1e79015711Event>(_onFormModel7a1e79015711);
          on<AddRoomSceneFormMetaDataA09c8cb37d8bEvent>(_onFormMetaDataA09c8cb37d8b);
          on<AddRoomSceneFormInputData01A19BA4C09579719ECBE1815DDBC225Event>(_onFormInputData01A19BA4C09579719ECBE1815DDBC225);
          on<AddRoomSceneFormInputData01A19C6A789B7234992F052882B5EAACEvent>(_onFormInputData01A19C6A789B7234992F052882B5EAAC);
          on<AddRoomSceneFormModel8d872952c459Event>(_onFormModel8d872952c459);
          on<AddRoomSceneFormHeaderData45c9f80c08edEvent>(_onFormHeaderData45c9f80c08ed);
          on<AddRoomSceneFormMetaData9ebe0fb3fb9eEvent>(_onFormMetaData9ebe0fb3fb9e);
          on<AddRoomSceneFormInputData01A19CC2DC397BED9D94FDFBA9C916DAEvent>(_onFormInputData01A19CC2DC397BED9D94FDFBA9C916DA);
          on<AddRoomSceneFormModel5634d4f76866Event>(_onFormModel5634d4f76866);
          on<AddRoomSceneFormHeaderData8e1b77a5d458Event>(_onFormHeaderData8e1b77a5d458);
          on<AddRoomSceneFormMetaDataD26b66f03cc4Event>(_onFormMetaDataD26b66f03cc4);
          on<AddRoomSceneFormModelD8c506826639Event>(_onFormModelD8c506826639);
          on<AddRoomSceneFormMetaData1d8fe37a92eaEvent>(_onFormMetaData1d8fe37a92ea);
          on<AddRoomSceneFormHeaderData7bac972b9a12Event>(_onFormHeaderData7bac972b9a12);
          on<AddRoomSceneDefaultDropdownStateEvent>(_onDefaultDropdownState);
          on<AddRoomSceneDefaultDropdownState01A1A04C6303723ABDF85C185FEC53A1Event>(_onDefaultDropdownState01A1A04C6303723ABDF85C185FEC53A1);
            on<AddRoomSceneTrigger11de0c85a6da4f80OnClickEvent>(_onTrigger11de0c85a6da4f80OnClick);
            on<AddRoomSceneTrigger371896ca178047a4OnClickEvent>(_onTrigger371896ca178047a4OnClick);
            on<AddRoomSceneTrigger4df94dfb41c04514OnClickEvent>(_onTrigger4df94dfb41c04514OnClick);
            on<AddRoomSceneTrigger834843a9760d456eOnClickEvent>(_onTrigger834843a9760d456eOnClick);
            on<AddRoomSceneTrigger8647741e9efa4deeFormSubmitEvent>(_onTrigger8647741e9efa4deeFormSubmit);
            on<AddRoomSceneTrigger01A19B723535711C98853421FEFE7EFAFormSubmitEvent>(_onTrigger01A19B723535711C98853421FEFE7EFAFormSubmit);
            on<AddRoomSceneTrigger01A19BA070767B6A92FD2F6F2A177DBDOnClickEvent>(_onTrigger01A19BA070767B6A92FD2F6F2A177DBDOnClick);
            on<AddRoomSceneTrigger01A19BA4BE9874DE9FB9DEBBC54B6EB3FormSubmitEvent>(_onTrigger01A19BA4BE9874DE9FB9DEBBC54B6EB3FormSubmit);
            on<AddRoomSceneTrigger01A19C6D3918752A83D0FE3F0A28F7C0FormSubmitEvent>(_onTrigger01A19C6D3918752A83D0FE3F0A28F7C0FormSubmit);
            on<AddRoomSceneTrigger01A1A04A51AC79E8A1AC3C347AE47A15FormSubmitEvent>(_onTrigger01A1A04A51AC79E8A1AC3C347AE47A15FormSubmit);
                }



                      FutureOr<void> _onFormInputData(
                        AddRoomSceneFormInputDataEvent event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData: event.value));
                          }
                      FutureOr<void> _onFormMetaData(
                        AddRoomSceneFormMetaDataEvent event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData: event.value));
                          }
                      FutureOr<void> _onFormHeaderData(
                        AddRoomSceneFormHeaderDataEvent event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData: event.value));
                          }
                      FutureOr<void> _onFormModel(
                        AddRoomSceneFormModelEvent event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel: event.value));
                          }
                      FutureOr<void> _onFormHeaderData2386ed51b51d(
                        AddRoomSceneFormHeaderData2386ed51b51dEvent event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData2386ed51b51d: event.value));
                          }
                      FutureOr<void> _onFormInputData01A19CC255EC7CFBA7DFB95D5FFE904B(
                        AddRoomSceneFormInputData01A19CC255EC7CFBA7DFB95D5FFE904BEvent event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A19CC255EC7CFBA7DFB95D5FFE904B: event.value));
                          }
                      FutureOr<void> _onFormMetaData1d2fb012c07e(
                        AddRoomSceneFormMetaData1d2fb012c07eEvent event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData1d2fb012c07e: event.value));
                          }
                      FutureOr<void> _onFormHeaderData0f39570b3cd0(
                        AddRoomSceneFormHeaderData0f39570b3cd0Event event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData0f39570b3cd0: event.value));
                          }
                      FutureOr<void> _onFormModel2425a9e7fed6(
                        AddRoomSceneFormModel2425a9e7fed6Event event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel2425a9e7fed6: event.value));
                          }
                      FutureOr<void> _onFormHeaderDataDf78181a08da(
                        AddRoomSceneFormHeaderDataDf78181a08daEvent event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderDataDf78181a08da: event.value));
                          }
                      FutureOr<void> _onFormModel7a1e79015711(
                        AddRoomSceneFormModel7a1e79015711Event event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel7a1e79015711: event.value));
                          }
                      FutureOr<void> _onFormMetaDataA09c8cb37d8b(
                        AddRoomSceneFormMetaDataA09c8cb37d8bEvent event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataA09c8cb37d8b: event.value));
                          }
                      FutureOr<void> _onFormInputData01A19BA4C09579719ECBE1815DDBC225(
                        AddRoomSceneFormInputData01A19BA4C09579719ECBE1815DDBC225Event event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A19BA4C09579719ECBE1815DDBC225: event.value));
                          }
                      FutureOr<void> _onFormInputData01A19C6A789B7234992F052882B5EAAC(
                        AddRoomSceneFormInputData01A19C6A789B7234992F052882B5EAACEvent event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A19C6A789B7234992F052882B5EAAC: event.value));
                          }
                      FutureOr<void> _onFormModel8d872952c459(
                        AddRoomSceneFormModel8d872952c459Event event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel8d872952c459: event.value));
                          }
                      FutureOr<void> _onFormHeaderData45c9f80c08ed(
                        AddRoomSceneFormHeaderData45c9f80c08edEvent event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData45c9f80c08ed: event.value));
                          }
                      FutureOr<void> _onFormMetaData9ebe0fb3fb9e(
                        AddRoomSceneFormMetaData9ebe0fb3fb9eEvent event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData9ebe0fb3fb9e: event.value));
                          }
                      FutureOr<void> _onFormInputData01A19CC2DC397BED9D94FDFBA9C916DA(
                        AddRoomSceneFormInputData01A19CC2DC397BED9D94FDFBA9C916DAEvent event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A19CC2DC397BED9D94FDFBA9C916DA: event.value));
                          }
                      FutureOr<void> _onFormModel5634d4f76866(
                        AddRoomSceneFormModel5634d4f76866Event event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel5634d4f76866: event.value));
                          }
                      FutureOr<void> _onFormHeaderData8e1b77a5d458(
                        AddRoomSceneFormHeaderData8e1b77a5d458Event event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData8e1b77a5d458: event.value));
                          }
                      FutureOr<void> _onFormMetaDataD26b66f03cc4(
                        AddRoomSceneFormMetaDataD26b66f03cc4Event event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataD26b66f03cc4: event.value));
                          }
                      FutureOr<void> _onFormModelD8c506826639(
                        AddRoomSceneFormModelD8c506826639Event event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formModelD8c506826639: event.value));
                          }
                      FutureOr<void> _onFormMetaData1d8fe37a92ea(
                        AddRoomSceneFormMetaData1d8fe37a92eaEvent event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData1d8fe37a92ea: event.value));
                          }
                      FutureOr<void> _onFormHeaderData7bac972b9a12(
                        AddRoomSceneFormHeaderData7bac972b9a12Event event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData7bac972b9a12: event.value));
                          }
                      FutureOr<void> _onDefaultDropdownState(
                        AddRoomSceneDefaultDropdownStateEvent event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(defaultDropdownState: event.value));
                          }
                      FutureOr<void> _onDefaultDropdownState01A1A04C6303723ABDF85C185FEC53A1(
                        AddRoomSceneDefaultDropdownState01A1A04C6303723ABDF85C185FEC53A1Event event,
                        Emitter<AddRoomSceneState> emit,
                          ) {
                          emit(state.copyWith(defaultDropdownState01A1A04C6303723ABDF85C185FEC53A1: event.value));
                          }

                          FutureOr<void> _onTrigger11de0c85a6da4f80OnClick(
                            AddRoomSceneTrigger11de0c85a6da4f80OnClickEvent event,
                            Emitter<AddRoomSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger371896ca178047a4OnClick(
                            AddRoomSceneTrigger371896ca178047a4OnClickEvent event,
                            Emitter<AddRoomSceneState> emit,
                              ) {
                                    emitEffect(UiEffect.formSubmit(formId: '8647741e9efa4dee'));
 }
                          FutureOr<void> _onTrigger4df94dfb41c04514OnClick(
                            AddRoomSceneTrigger4df94dfb41c04514OnClickEvent event,
                            Emitter<AddRoomSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger834843a9760d456eOnClick(
                            AddRoomSceneTrigger834843a9760d456eOnClickEvent event,
                            Emitter<AddRoomSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger8647741e9efa4deeFormSubmit(
                            AddRoomSceneTrigger8647741e9efa4deeFormSubmitEvent event,
                            Emitter<AddRoomSceneState> emit,
                              ) async {
                                  emit(state.copyWith(formInputData01A19CC2DC397BED9D94FDFBA9C916DA: Map<String, dynamic>.from(state.formInputData01A19CC2DC397BED9D94FDFBA9C916DA)..addAll(QFormManager().getFormData('8647741e9efa4dee'))));
        var l_toast = di<AppBloc>().state.toast;
  dynamic adminRoomsPostResult;
        adminRoomsPostResult = await AdminRoomsPostUseCase(repository: AdminRoomsPostRepositoryImpl()).call(
          {
          "name": state.formInputData01A19CC2DC397BED9D94FDFBA9C916DA?['Room'],
          "code": state.formInputData01A19CC2DC397BED9D94FDFBA9C916DA?['code'],
          "floor": state.formInputData01A19CC2DC397BED9D94FDFBA9C916DA?['floor'],
          "sort_order": di<AppBloc>().state.emptyValue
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
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/rooms",
        );
      if (((((adminRoomsPostResult?.statusCode ?? qJsonPath((adminRoomsPostResult.dataOrNull as dynamic), const <Object>['statusCode']))) ?? 0) >= 200)) {
      if (((qJsonPath((adminRoomsPostResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_toast = (di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((adminRoomsPostResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((adminRoomsPostResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      di.get<AppRouter>().toNamed('room-list', data: {"allowBackNavigation":true});
      }
      }
      else {
        l_toast = ((di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((adminRoomsPostResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((adminRoomsPostResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        )).copyWith(
          msg: (qJsonPath((adminRoomsPostResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((adminRoomsPostResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      }
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
 }
                          FutureOr<void> _onTrigger01A19B723535711C98853421FEFE7EFAFormSubmit(
                            AddRoomSceneTrigger01A19B723535711C98853421FEFE7EFAFormSubmitEvent event,
                            Emitter<AddRoomSceneState> emit,
                              ) async {
                                dynamic adminRoomsPostResult;
        adminRoomsPostResult = await AdminRoomsPostUseCase(repository: AdminRoomsPostRepositoryImpl()).call(
          {
          "name": "",
          "code": "",
          "floor": "",
          "sort_order": 0
        },
          headers: {
              "Content-Type": "application/json",
              "Authorization": "Bearer {{token}}"
            },
          dynamicUrl: null,
        );
      if (adminRoomsPostResult?.isSuccess == true) {
      } else {
      }
 }
                          FutureOr<void> _onTrigger01A19BA070767B6A92FD2F6F2A177DBDOnClick(
                            AddRoomSceneTrigger01A19BA070767B6A92FD2F6F2A177DBDOnClickEvent event,
                            Emitter<AddRoomSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger01A19BA4BE9874DE9FB9DEBBC54B6EB3FormSubmit(
                            AddRoomSceneTrigger01A19BA4BE9874DE9FB9DEBBC54B6EB3FormSubmitEvent event,
                            Emitter<AddRoomSceneState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger01A19C6D3918752A83D0FE3F0A28F7C0FormSubmit(
                            AddRoomSceneTrigger01A19C6D3918752A83D0FE3F0A28F7C0FormSubmitEvent event,
                            Emitter<AddRoomSceneState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger01A1A04A51AC79E8A1AC3C347AE47A15FormSubmit(
                            AddRoomSceneTrigger01A1A04A51AC79E8A1AC3C347AE47A15FormSubmitEvent event,
                            Emitter<AddRoomSceneState> emit,
                              ) {
                               }


                                  }

