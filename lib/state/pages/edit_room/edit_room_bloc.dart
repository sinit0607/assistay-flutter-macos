import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:qlib/qlib.dart';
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

part 'edit_room_event.dart';
part 'edit_room_state.dart';

class EditRoomBloc extends Bloc<EditRoomEvent,
  EditRoomState>
  with ClosedBlocGuard<EditRoomEvent, EditRoomState>,
    QEffectEmitter<EditRoomEvent, EditRoomState> {

      EditRoomBloc() : super(EditRoomState.initial()) {
      
          on<EditRoomCurrentSceneEvent>(_onCurrentScene);
            on<EditRoomTrigger01A19FF112B9706CBB2C40C0098A539DFormSubmitEvent>(_onTrigger01A19FF112B9706CBB2C40C0098A539DFormSubmit);
            on<EditRoomTrigger01A1A05837EC7ACEA303C69BD33E1A09OnClickEvent>(_onTrigger01A1A05837EC7ACEA303C69BD33E1A09OnClick);
            on<EditRoomTrigger01A1A058F5ED7DDF82F6D6287C81281BOnClickEvent>(_onTrigger01A1A058F5ED7DDF82F6D6287C81281BOnClick);
            on<EditRoomTrigger01A1A0592D867F4B9F407A25BB1708F9OnClickEvent>(_onTrigger01A1A0592D867F4B9F407A25BB1708F9OnClick);
            on<EditRoomTrigger01A1A0C386147053A841DD4EA4B76501OnClickEvent>(_onTrigger01A1A0C386147053A841DD4EA4B76501OnClick);
            on<EditRoomTrigger01A1A13C1190738A89E8E52814BA1A70OnClickEvent>(_onTrigger01A1A13C1190738A89E8E52814BA1A70OnClick);
            on<EditRoomTrigger01A1A13C7D6878E0962C56302738CD50OnClickEvent>(_onTrigger01A1A13C7D6878E0962C56302738CD50OnClick);
            on<EditRoomTrigger01A1A17FBA7072E89F62E41CF78BA0EEOnClickEvent>(_onTrigger01A1A17FBA7072E89F62E41CF78BA0EEOnClick);
            on<EditRoomTrigger01A1A1B2B73572ECB71D01C2DD45C624FormSubmitEvent>(_onTrigger01A1A1B2B73572ECB71D01C2DD45C624FormSubmit);
                }



                      FutureOr<void> _onCurrentScene(
                        EditRoomCurrentSceneEvent event,
                        Emitter<EditRoomState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }

                          FutureOr<void> _onTrigger01A19FF112B9706CBB2C40C0098A539DFormSubmit(
                            EditRoomTrigger01A19FF112B9706CBB2C40C0098A539DFormSubmitEvent event,
                            Emitter<EditRoomState> emit,
                              ) async {
                                      var l_toast = di<AppBloc>().state.toast;
  dynamic roomsIdResult;
        roomsIdResult = await RoomsIdUseCase(repository: RoomsIdRepositoryImpl()).call(
          {
          "name": null,
          "code": null,
          "floor": null,
          "sort_order": 0,
          "is_active": null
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
                            EditRoomTrigger01A1A05837EC7ACEA303C69BD33E1A09OnClickEvent event,
                            Emitter<EditRoomState> emit,
                              ) {
                                    emitEffect(UiEffect.formSubmit(formId: 'c4072195a370485a'));
 }
                          FutureOr<void> _onTrigger01A1A058F5ED7DDF82F6D6287C81281BOnClick(
                            EditRoomTrigger01A1A058F5ED7DDF82F6D6287C81281BOnClickEvent event,
                            Emitter<EditRoomState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger01A1A0592D867F4B9F407A25BB1708F9OnClick(
                            EditRoomTrigger01A1A0592D867F4B9F407A25BB1708F9OnClickEvent event,
                            Emitter<EditRoomState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger01A1A0C386147053A841DD4EA4B76501OnClick(
                            EditRoomTrigger01A1A0C386147053A841DD4EA4B76501OnClickEvent event,
                            Emitter<EditRoomState> emit,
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
                            EditRoomTrigger01A1A13C1190738A89E8E52814BA1A70OnClickEvent event,
                            Emitter<EditRoomState> emit,
                              ) {
                                    emitEffect(UiEffect.formSubmit(formId: '350c6aba8b634b9c'));
 }
                          FutureOr<void> _onTrigger01A1A13C7D6878E0962C56302738CD50OnClick(
                            EditRoomTrigger01A1A13C7D6878E0962C56302738CD50OnClickEvent event,
                            Emitter<EditRoomState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger01A1A17FBA7072E89F62E41CF78BA0EEOnClick(
                            EditRoomTrigger01A1A17FBA7072E89F62E41CF78BA0EEOnClickEvent event,
                            Emitter<EditRoomState> emit,
                              ) {
                                    emitEffect(UiEffect.dialog(componentId: '01A1A0D8A40B7F2BB80554F10F0BDEE4', payload: {'deleteId': di<AppBloc>().state.selectedRoomForEdit?.id?.toString() ?? '', 'actionName': "Delete room", 'routeName': "rooms"}));
 }
                          FutureOr<void> _onTrigger01A1A1B2B73572ECB71D01C2DD45C624FormSubmit(
                            EditRoomTrigger01A1A1B2B73572ECB71D01C2DD45C624FormSubmitEvent event,
                            Emitter<EditRoomState> emit,
                              ) {
                               }


                                  }

